import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'study_screen.dart';
import '../services/database_service.dart';
import '../utils/theme_helper.dart'; // Renkler
import '../utils/cute_route.dart';   // Animasyon

class ClassDetailScreen extends StatelessWidget {
  final String groupCode;
  final String groupName;
  final DatabaseService _dbService = DatabaseService();

  ClassDetailScreen({required this.groupCode, required this.groupName});

  void _showAddLessonDialog(BuildContext context) {
    TextEditingController _controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text("Yeni Ders Ekle"),
        content: TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: "Ders Adı (Örn: Tarih)",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (_controller.text.isNotEmpty) {
                FirebaseFirestore.instance
                    .collection('groups')
                    .doc(groupCode)
                    .collection('lessons')
                    .add({
                  'lessonName': _controller.text.trim(),
                  'createdAt': FieldValue.serverTimestamp(),
                });
                Navigator.pop(context);
              }
            },
            child: Text("EKLE", style: TextStyle(fontWeight: FontWeight.bold)),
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
        title: Text(groupName, style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add_circle_outline, color: Colors.deepPurple, size: 28),
            onPressed: () => _showAddLessonDialog(context),
          )
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('groups')
            .doc(groupCode)
            .collection('lessons')
            .orderBy('createdAt', descending: false)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

          var docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return Center(
                child: Text(
                    "Bu sınıfta henüz hiç ders yok.\nYukarıdan ekleyebilirsiniz.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color) // Yazı rengi dinamik
                )
            );
          }

          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.0,
              ),
              itemCount: docs.length,
              itemBuilder: (context, index) {
                var data = docs[index].data() as Map<String, dynamic>;
                String lessonId = docs[index].id;
                Color boxColor = ThemeHelper.getColor((index + 3) * 2);

                return InkWell(
                  onTap: () {
                    // DÜZELTME: CuteRoute kullanıldı
                    Navigator.push(context, CuteRoute(
                        page: StudyScreen(
                          groupCode: groupCode,
                          lessonId: lessonId,
                          lessonName: data['lessonName'],
                          themeColor: boxColor,
                        )
                    ));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: boxColor,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(color: boxColor.withOpacity(0.4), blurRadius: 8, offset: Offset(0, 4))
                        ]
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.menu_book_rounded, size: 40, color: Colors.white),
                        SizedBox(height: 15),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            data['lessonName'] ?? 'İsimsiz Ders',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}