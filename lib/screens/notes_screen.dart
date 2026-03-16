import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/database_service.dart';
import '../utils/data_seeder.dart';

class NotesScreen extends StatefulWidget {
  final String groupCode;
  final String lessonId;
  final String lessonName;
  final Color themeColor;

  NotesScreen({
    required this.groupCode,
    required this.lessonId,
    required this.lessonName,
    required this.themeColor,
  });

  @override
  _NotesScreenState createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final DatabaseService _dbService = DatabaseService();
  bool _isSearching = false;
  TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  // NOT EKLEME / DÜZENLEME DİYALOĞU
  void _showNoteDialog(BuildContext context, {String? noteId, Map<String, dynamic>? currentData}) {
    TextEditingController titleCtrl = TextEditingController(text: currentData?['title']);
    TextEditingController ruleCtrl = TextEditingController(text: currentData?['rule']);
    TextEditingController tipCtrl = TextEditingController(text: currentData?['tip']);
    TextEditingController exampleCtrl = TextEditingController(text: currentData?['example']);
    bool isEditing = noteId != null;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(isEditing ? "Notu Düzenle" : "Yeni Hap Bilgi Ekle"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleCtrl, decoration: InputDecoration(labelText: "Başlık (Örn: Taktik 1)", border: OutlineInputBorder())),
              SizedBox(height: 10),
              TextField(controller: ruleCtrl, maxLines: 3, decoration: InputDecoration(labelText: "Kural", border: OutlineInputBorder())),
              SizedBox(height: 10),
              TextField(controller: tipCtrl, maxLines: 2, decoration: InputDecoration(labelText: "Altın İpucu (İsteğe Bağlı)", border: OutlineInputBorder())),
              SizedBox(height: 10),
              TextField(controller: exampleCtrl, maxLines: 2, decoration: InputDecoration(labelText: "Örnek (İsteğe Bağlı)", border: OutlineInputBorder())),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("İptal")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: widget.themeColor),
            onPressed: () async {
              if (titleCtrl.text.isNotEmpty && ruleCtrl.text.isNotEmpty) {
                if (isEditing) {
                  await _dbService.updateNote(widget.groupCode, widget.lessonId, noteId, titleCtrl.text, ruleCtrl.text, tipCtrl.text, exampleCtrl.text);
                } else {
                  await _dbService.addNote(widget.groupCode, widget.lessonId, titleCtrl.text, ruleCtrl.text, tipCtrl.text, exampleCtrl.text);
                }
                Navigator.pop(context);
              }
            },
            child: Text(isEditing ? "Güncelle" : "Ekle", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, String noteId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Notu Sil"),
        content: Text("Bu not kalıcı olarak silinecek?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Vazgeç")),
          TextButton(
            onPressed: () async {
              await _dbService.deleteNote(widget.groupCode, widget.lessonId, noteId);
              Navigator.pop(context);
            },
            child: Text("SİL", style: TextStyle(color: Colors.red)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: _isSearching
            ? TextField(
          controller: _searchController,
          autofocus: true,
          onChanged: (val) => setState(() => _searchQuery = val.toLowerCase()),
          style: TextStyle(color: Colors.white, fontSize: 18),
          decoration: InputDecoration(hintText: "Kural ara...", hintStyle: TextStyle(color: Colors.white70), border: InputBorder.none),
        )
            : Text("📖 Hap Bilgiler", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: widget.themeColor,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search, color: Colors.white),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                  _searchQuery = "";
                }
              });
            },
          ),
          // --- ADMİN: TOPLU NOT YÜKLEME BUTONU ---
          /*
          IconButton(
            icon: Icon(Icons.download),
            tooltip: "Hazır Not Yükle",
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) => SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: Icon(Icons.text_snippet, color: Colors.blue),
                        title: Text("Genel Gramer Taktikleri Yükle"),
                        onTap: () async {
                          // 1. Context ölmeden önce messenger'ı güvenli bir değişkene alıyoruz
                          final messenger = ScaffoldMessenger.of(context);

                          // 2. Alt menüyü kapatıyoruz
                          Navigator.pop(context);

                          // 3. Yükleme işlemini yapıyoruz
                          await _dbService.bulkAddNotes(widget.groupCode, widget.lessonId, DataSeeder.gramerNotlari);

                          // 4. Kaydettiğimiz güvenli değişkenle mesajı gösteriyoruz
                          messenger.showSnackBar(SnackBar(content: Text("Gramer Notları Yüklendi!")));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.link, color: Colors.orange),
                        title: Text("Bağlaçlar Notları Yükle"),
                        onTap: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          Navigator.pop(context);
                          await _dbService.bulkAddNotes(widget.groupCode, widget.lessonId, DataSeeder.baglacNotlari);
                          messenger.showSnackBar(SnackBar(content: Text("Bağlaç Notları Yüklendi!")));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.location_on, color: Colors.red),
                        title: Text("Preposition Notları Yükle"),
                        onTap: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          Navigator.pop(context);
                          await _dbService.bulkAddNotes(widget.groupCode, widget.lessonId, DataSeeder.prepositionNotlari);
                          messenger.showSnackBar(SnackBar(content: Text("Preposition Taktikleri Yüklendi!")));
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.lightbulb_outline, color: Colors.amber),
                        title: Text("Soru Çözüm Taktikleri Yükle"),
                        onTap: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          Navigator.pop(context);
                          await _dbService.bulkAddNotes(widget.groupCode, widget.lessonId, DataSeeder.soruCozumNotlari);
                          messenger.showSnackBar(SnackBar(content: Text("Soru Çözüm Taktikleri Yüklendi! 🚀")));
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),//--------------*/
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showNoteDialog(context),
        backgroundColor: widget.themeColor,
        icon: Icon(Icons.add, color: Colors.white),
        label: Text("Not Ekle", style: TextStyle(color: Colors.white)),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('groups').doc(widget.groupCode)
            .collection('lessons').doc(widget.lessonId)
            .collection('notes')
            .orderBy('createdAt', descending: false)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator(color: widget.themeColor));

          var docs = snapshot.data!.docs;
          if (_searchQuery.isNotEmpty) {
            docs = docs.where((doc) {
              var d = doc.data() as Map<String, dynamic>;
              return (d['title']?.toLowerCase().contains(_searchQuery) ?? false) ||
                  (d['rule']?.toLowerCase().contains(_searchQuery) ?? false);
            }).toList();
          }

          if (docs.isEmpty) return Center(child: Text("Böyle bir kural bulunamadı 🧐", style: TextStyle(fontSize: 18)));

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              var data = docs[index].data() as Map<String, dynamic>;
              return GestureDetector(
                onLongPress: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => SafeArea(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(leading: Icon(Icons.edit, color: Colors.blue), title: Text("Düzenle"), onTap: () { Navigator.pop(context); _showNoteDialog(context, noteId: docs[index].id, currentData: data); }),
                          ListTile(leading: Icon(Icons.delete, color: Colors.red), title: Text("Sil"), onTap: () { Navigator.pop(context); _confirmDelete(context, docs[index].id); }),
                        ],
                      ),
                    ),
                  );
                },
                child: _buildNoteCard(data, context),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildNoteCard(Map<String, dynamic> note, BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))],
          border: Border.all(color: widget.themeColor.withOpacity(0.3), width: 1.5)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: widget.themeColor.withOpacity(0.15), borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
            child: Text(note['title'] ?? '', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: widget.themeColor)),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(note['rule'] ?? '', style: TextStyle(fontSize: 16, height: 1.4, color: Theme.of(context).textTheme.bodyLarge?.color)),
                SizedBox(height: 16),
                if (note['tip'] != null && note['tip'].toString().isNotEmpty)
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.amber.withOpacity(0.2), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.amber, width: 1)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.lightbulb, color: Colors.amber.shade700),
                        SizedBox(width: 10),
                        Expanded(child: Text(note['tip'], style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.amber.shade900))),
                      ],
                    ),
                  ),
                SizedBox(height: 16),
                if (note['example'] != null && note['example'].toString().isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.grey.withOpacity(0.1), borderRadius: BorderRadius.circular(10), border: Border(left: BorderSide(color: Colors.grey, width: 4))),
                    child: Text("📝 Örnek: ${note['example']}", style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: Colors.grey.shade700)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}