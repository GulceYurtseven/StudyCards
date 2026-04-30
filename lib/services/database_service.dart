import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:math';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Yeni Sınıf Oluşturma
  Future<String> createGroup(String groupName, bool allowStudentEdits) async {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random rnd = Random();
    String code = String.fromCharCodes(Iterable.generate(6, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));

    String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
    String? email = FirebaseAuth.instance.currentUser?.email ?? 'Bilinmeyen Kullanıcı';

    await _db.collection('groups').doc(code).set({
      'groupName': groupName,
      'ownerId': currentUserId,
      'allowStudentEdits': allowStudentEdits,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Kurucuyu 'admin' rolüyle üyelere ekle
    await _db.collection('groups').doc(code).collection('members').doc(currentUserId).set({
      'email': email,
      'role': 'admin',
      'joinedAt': FieldValue.serverTimestamp(),
    });

    await joinGroupLocally(code);
    return code;
  }

  // Sınıfa Üye Ol (Artık veritabanına da kaydediyor)
  Future<bool> joinGroup(String groupCode) async {
    var groupDoc = await _db.collection('groups').doc(groupCode).get();
    if (!groupDoc.exists) return false;

    String? uid = FirebaseAuth.instance.currentUser?.uid;
    String? email = FirebaseAuth.instance.currentUser?.email ?? 'Bilinmeyen Kullanıcı';

    if (uid != null) {
      var memberDoc = await _db.collection('groups').doc(groupCode).collection('members').doc(uid).get();
      // Eğer üye değilse 'student' (öğrenci) olarak kaydet
      if (!memberDoc.exists) {
        await _db.collection('groups').doc(groupCode).collection('members').doc(uid).set({
          'email': email,
          'role': 'student',
          'joinedAt': FieldValue.serverTimestamp(),
        });
      }
    }
    await joinGroupLocally(groupCode);
    return true;
  }

  Future<void> joinGroupLocally(String groupCode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> joinedGroups = prefs.getStringList('joined_groups') ?? [];
    if (!joinedGroups.contains(groupCode)) {
      joinedGroups.add(groupCode);
      await prefs.setStringList('joined_groups', joinedGroups);
    }
  }

  // Sınıfları Getir (Atılmışsa otomatik siler!)
  Future<List<Map<String, dynamic>>> getMyGroups() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> joinedGroups = prefs.getStringList('joined_groups') ?? [];
    String? uid = FirebaseAuth.instance.currentUser?.uid;

    List<Map<String, dynamic>> groupsData = [];
    List<String> validGroups = [];

    for (String code in joinedGroups) {
      var doc = await _db.collection('groups').doc(code).get();
      if (doc.exists && uid != null) {
        var memberDoc = await _db.collection('groups').doc(code).collection('members').doc(uid).get();
        if (memberDoc.exists) { // Sınıftan atılmamışsa listele
          validGroups.add(code);
          groupsData.add({'code': code, 'name': doc.data()?['groupName'] ?? 'İsimsiz'});
        }
      }
    }
    await prefs.setStringList('joined_groups', validGroups); // Atılan sınıfları lokalden temizle
    return groupsData;
  }

  Future<void> leaveGroup(String groupCode) async {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      await _db.collection('groups').doc(groupCode).collection('members').doc(uid).delete();
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> joinedGroups = prefs.getStringList('joined_groups') ?? [];
    joinedGroups.remove(groupCode);
    await prefs.setStringList('joined_groups', joinedGroups);
  }
  // ders silme
  Future<void> deleteLesson(String groupCode, String lessonId) async {
    var lessonRef = _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId);

    // 1. Dersin içindeki kartları sil
    var cards = await lessonRef.collection('cards').get();
    for (var doc in cards.docs) {
      await doc.reference.delete();
    }

    // 2. Dersin içindeki notları sil
    var notes = await lessonRef.collection('notes').get();
    for (var doc in notes.docs) {
      await doc.reference.delete();
    }

    // 3. Dersin kendisini sil
    await lessonRef.delete();
  }

  // --- ADMİN AYARLARI İÇİN YENİ FONKSİYONLAR ---
  Future<void> updateGroupSettings(String groupCode, bool allowEdits) async {
    await _db.collection('groups').doc(groupCode).update({'allowStudentEdits': allowEdits});
  }

  Future<void> updateMemberRole(String groupCode, String uid, String newRole) async {
    await _db.collection('groups').doc(groupCode).collection('members').doc(uid).update({'role': newRole});
  }

  Future<void> removeMember(String groupCode, String uid) async {
    await _db.collection('groups').doc(groupCode).collection('members').doc(uid).delete();
  }

  // --- KART VE NOT İŞLEMLERİ---
  Future<void> addCard(String groupCode, String lessonId, String question, String answer) async {
    await _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('cards').add({'question': question, 'answer': answer, 'createdAt': FieldValue.serverTimestamp()});
  }
  Future<void> deleteCard(String groupCode, String lessonId, String cardId) async {
    await _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('cards').doc(cardId).delete();
  }
  Future<void> updateCard(String groupCode, String lessonId, String cardId, String question, String answer) async {
    await _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('cards').doc(cardId).update({'question': question, 'answer': answer});
  }
  Future<void> bulkAddCards(String groupCode, String lessonId, List<Map<String, String>> cards) async {
    var batch = _db.batch();
    var collectionRef = _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('cards');
    for (var card in cards) {
      var docRef = collectionRef.doc();
      batch.set(docRef, {'question': card['question'], 'answer': card['answer'], 'createdAt': FieldValue.serverTimestamp()});
    }
    await batch.commit();
  }
  Future<bool> toggleFavorite(String groupCode, String cardId, String question, String answer, String lessonName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String key = 'favorites_data_$groupCode';
    List<String> favorites = prefs.getStringList(key) ?? [];
    int index = favorites.indexWhere((element) => element.contains(cardId));
    bool isFav = false;
    if (index != -1) { favorites.removeAt(index); } else { favorites.add("$cardId|$question|$answer|$lessonName"); isFav = true; }
    await prefs.setStringList(key, favorites);
    return isFav;
  }
  Future<List<String>> getFavoriteCards(String groupCode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance(); return prefs.getStringList('favorites_data_$groupCode') ?? [];
  }
  Future<List<String>> getFavoriteIds(String groupCode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> rawData = prefs.getStringList('favorites_data_$groupCode') ?? [];
    return rawData.map((e) => e.split('|')[0]).toList();
  }
  Future<void> addNote(String groupCode, String lessonId, String title, String rule, String tip, String example) async {
    await _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('notes').add({'title': title, 'rule': rule, 'tip': tip, 'example': example, 'createdAt': FieldValue.serverTimestamp()});
  }
  Future<void> updateNote(String groupCode, String lessonId, String noteId, String title, String rule, String tip, String example) async {
    await _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('notes').doc(noteId).update({'title': title, 'rule': rule, 'tip': tip, 'example': example});
  }
  Future<void> deleteNote(String groupCode, String lessonId, String noteId) async {
    await _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('notes').doc(noteId).delete();
  }
  Future<void> bulkAddNotes(String groupCode, String lessonId, List<Map<String, String>> notes) async {
    var batch = _db.batch();
    var collectionRef = _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('notes');
    DateTime now = DateTime.now();
    for (int i = 0; i < notes.length; i++) {
      var note = notes[i];
      var docRef = collectionRef.doc();
      batch.set(docRef, {'title': note['title'] ?? '', 'rule': note['rule'] ?? '', 'tip': note['tip'] ?? '', 'example': note['example'] ?? '', 'createdAt': Timestamp.fromDate(now.add(Duration(milliseconds: i * 10)))});
    }
    await batch.commit();
  }
  // --- OYUN VE LİDERLİK TABLOSU ---

  // Skoru Kaydet
  Future<void> saveGameScore(String groupCode, String lessonId, int score, int timeInSeconds, int mistakes) async {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    String? email = FirebaseAuth.instance.currentUser?.email;
    if (uid == null) return;

    // Kullanıcının ismini e-postasından alalım (Örn: gulce@gmail.com -> Gulce)
    String userName = email != null ? email.split('@')[0] : "Anonim";
    userName = userName[0].toUpperCase() + userName.substring(1);

    var scoreRef = _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('leaderboard').doc(uid);

    var doc = await scoreRef.get();
    // Eğer daha önce oynamamışsa veya yeni skoru eskisinden yüksekse kaydet!
    if (!doc.exists || (doc.data()?['score'] ?? 0) < score) {
      await scoreRef.set({
        'uid': uid,
        'userName': userName,
        'score': score,
        'time': timeInSeconds,
        'mistakes': mistakes,
        'playedAt': FieldValue.serverTimestamp(),
      });
    }
  }

  // Liderlik Tablosunu Getir (Puanlara göre azalan sırada)
  Stream<QuerySnapshot> getLeaderboard(String groupCode, String lessonId) {
    return _db.collection('groups').doc(groupCode)
        .collection('lessons').doc(lessonId)
        .collection('leaderboard')
        .orderBy('score', descending: true)
        .limit(10) // Sadece ilk 10'u getirir
        .snapshots();
  }
}