import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Yeni Sınıf Oluşturma
  Future<String> createGroup(String groupName) async {
    // 6 haneli rastgele bir kod üretelim
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random rnd = Random();
    String code = String.fromCharCodes(Iterable.generate(
        6, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));

    await _db.collection('groups').doc(code).set({
      'groupName': groupName,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Oluşturan kişiyi otomatik üye yap (Local Storage'a ekle)
    await joinGroupLocally(code);
    return code;
  }

  // Sınıfa Üye Ol
  Future<bool> joinGroupLocally(String groupCode) async {
    // Önce sınıf var mı diye Firebase'den kontrol et
    var groupDoc = await _db.collection('groups').doc(groupCode).get();
    if (!groupDoc.exists) return false;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> joinedGroups = prefs.getStringList('joined_groups') ?? [];

    if (!joinedGroups.contains(groupCode)) {
      joinedGroups.add(groupCode);
      await prefs.setStringList('joined_groups', joinedGroups);
    }
    return true;
  }

  // Kullanıcının Üye Olduğu Sınıfları Getir
  Future<List<Map<String, dynamic>>> getMyGroups() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> joinedGroups = prefs.getStringList('joined_groups') ?? [];

    List<Map<String, dynamic>> groupsData = [];

    for (String code in joinedGroups) {
      var doc = await _db.collection('groups').doc(code).get();
      if (doc.exists) {
        groupsData.add({
          'code': code,
          'name': doc.data()?['groupName'] ?? 'İsimsiz',
        });
      }
    }
    return groupsData;
  }

  // Derse Kart Ekleme
  Future<void> addCard(String groupCode, String lessonId, String question, String answer) async {
    await _db
        .collection('groups')
        .doc(groupCode)
        .collection('lessons')
        .doc(lessonId)
        .collection('cards')
        .add({
      'question': question,
      'answer': answer,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
  // Dersten Ayrılma
  Future<void> leaveGroup(String groupCode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> joinedGroups = prefs.getStringList('joined_groups') ?? [];

    if (joinedGroups.contains(groupCode)) {
      joinedGroups.remove(groupCode);
      await prefs.setStringList('joined_groups', joinedGroups);
    }
  }

  // Kart Silme
  Future<void> deleteCard(String groupCode, String lessonId, String cardId) async {
    await _db
        .collection('groups')
        .doc(groupCode)
        .collection('lessons')
        .doc(lessonId)
        .collection('cards')
        .doc(cardId)
        .delete();
  }

  // Kart Güncelleme
  Future<void> updateCard(String groupCode, String lessonId, String cardId, String question, String answer) async {
    await _db
        .collection('groups')
        .doc(groupCode)
        .collection('lessons')
        .doc(lessonId)
        .collection('cards')
        .doc(cardId)
        .update({
      'question': question,
      'answer': answer,
    });
  }
  // FAVORİ İŞLEMLERİ
  Future<bool> toggleFavorite(String groupCode, String cardId, String question, String answer, String lessonName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String key = 'favorites_data_$groupCode'; // <-- Sınıf kodunu anahtara ekledik
    List<String> favorites = prefs.getStringList(key) ?? [];

    int index = -1;
    for (int i = 0; i < favorites.length; i++) {
      if (favorites[i].contains(cardId)) {
        index = i;
        break;
      }
    }

    bool isFav = false;
    if (index != -1) {
      favorites.removeAt(index);
      isFav = false;
    } else {
      String data = "$cardId|$question|$answer|$lessonName";
      favorites.add(data);
      isFav = true;
    }

    await prefs.setStringList(key, favorites);
    return isFav;
  }

  // Favori kartların listesini getir
  Future<List<String>> getFavoriteCards(String groupCode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('favorites_data_$groupCode') ?? [];
  }

  // Sadece ID'leri getir
  Future<List<String>> getFavoriteIds(String groupCode) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> rawData = prefs.getStringList('favorites_data_$groupCode') ?? [];
    return rawData.map((e) => e.split('|')[0]).toList();
  }
  
  // TOPLU KART EKLEME (Batch Write)
  // Bu işlem çok hızlıdır ve yüzlerce kartı aynı anda ekler
  Future<void> bulkAddCards(String groupCode, String lessonId, List<Map<String, String>> cards) async {
    var batch = _db.batch();
    var collectionRef = _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('cards');

    for (var card in cards) {
      var docRef = collectionRef.doc(); // Yeni ID üret
      batch.set(docRef, {
        'question': card['question'],
        'answer': card['answer'],
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    await batch.commit(); // Hepsini tek seferde gönder
  }
  // --- HAP BİLGİ (NOT) İŞLEMLERİ ---
  Future<void> addNote(String groupCode, String lessonId, String title, String rule, String tip, String example) async {
    await _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('notes').add({
      'title': title,
      'rule': rule,
      'tip': tip,
      'example': example,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateNote(String groupCode, String lessonId, String noteId, String title, String rule, String tip, String example) async {
    await _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('notes').doc(noteId).update({
      'title': title,
      'rule': rule,
      'tip': tip,
      'example': example,
    });
  }

  Future<void> deleteNote(String groupCode, String lessonId, String noteId) async {
    await _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('notes').doc(noteId).delete();
  }

  // TOPLU NOT EKLEME (DataSeeder'dan çekmek için)
  Future<void> bulkAddNotes(String groupCode, String lessonId, List<Map<String, String>> notes) async {
    var batch = _db.batch();
    var collectionRef = _db.collection('groups').doc(groupCode).collection('lessons').doc(lessonId).collection('notes');

    DateTime now = DateTime.now(); // O anki zamanı alıyoruz

    for (int i = 0; i < notes.length; i++) {
      var note = notes[i];
      var docRef = collectionRef.doc();
      batch.set(docRef, {
        'title': note['title'] ?? '',
        'rule': note['rule'] ?? '',
        'tip': note['tip'] ?? '',
        'example': note['example'] ?? '',
        'createdAt': Timestamp.fromDate(now.add(Duration(milliseconds: i * 10))),
      });
    }
    await batch.commit();
  }
}