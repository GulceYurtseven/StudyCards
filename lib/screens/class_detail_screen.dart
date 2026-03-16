import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'matching_game_screen.dart';
import 'study_screen.dart';
import '../services/database_service.dart';
import '../utils/theme_helper.dart'; // Renkler
import '../utils/cute_route.dart';   // Animasyon
import 'search_screen.dart';
import 'notes_screen.dart';
import 'favorites_screen.dart';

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

  // --- ALT MENÜ BUTON TASARIMI (YENİ VE HİZALI) ---
  Widget _buildMenuOption({
    required BuildContext context,
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 28),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Theme.of(context).textTheme.bodyLarge?.color)),
                  SizedBox(height: 4),
                  Text(subtitle, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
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
            icon: Icon(Icons.favorite, color: Colors.redAccent, size: 28),
            tooltip: "Sınıf Favorileri",
            onPressed: () {
              Navigator.push(context, CuteRoute(
                  page: FavoritesScreen(groupCode: groupCode) // Sınıf kodunu gönderdik
              ));
            },
          ),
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
                    // Tıklayınca alttan menü aç
                    showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent, // Köşeleri yuvarlatmak için
                        builder: (context) {
                          return Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor,
                              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                            ),
                            padding: EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min, // İçerik kadar yer kapla
                              children: [
                                Container(
                                  width: 50, height: 5,
                                  decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                                ),
                                SizedBox(height: 20),
                                Text(data['lessonName'] ?? 'Ders Seçimi',
                                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)
                                ),
                                SizedBox(height: 20),

                                // SEÇENEK 1: KARTLARLA ÇALIŞ
                                _buildMenuOption(
                                    context: context,
                                    icon: Icons.style,
                                    color: Colors.blue,
                                    title: "Bilgi Kartları",
                                    subtitle: "Kartları kaydırarak çalış",
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.push(context, CuteRoute(
                                          page: StudyScreen(
                                            groupCode: groupCode,
                                            lessonId: lessonId,
                                            lessonName: data['lessonName'],
                                            themeColor: boxColor,
                                          )
                                      ));
                                    }
                                ),

                                SizedBox(height: 10),

                                // SEÇENEK 2: EŞLEŞTİRME OYUNU
                                _buildMenuOption(
                                    context: context,
                                    icon: Icons.extension,
                                    color: Colors.orange,
                                    title: "Eşleştirme Oyunu",
                                    subtitle: "Soruları ve cevapları eşleştir",
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.push(context, CuteRoute(
                                          page: MatchingGameScreen(
                                            groupCode: groupCode,
                                            lessonId: lessonId,
                                            lessonName: data['lessonName'],
                                            themeColor: boxColor,
                                          )
                                      ));
                                    }
                                ),

                                SizedBox(height: 10),

                                // SEÇENEK 3: KARTLARDA ARA
                                _buildMenuOption(
                                    context: context,
                                    icon: Icons.search,
                                    color: Colors.green,
                                    title: "Kartlarda Ara",
                                    subtitle: "Kelime ara, tekrar edenleri bul",
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.push(context, CuteRoute(
                                          page: SearchScreen(
                                            groupCode: groupCode,
                                            lessonId: lessonId,
                                            lessonName: data['lessonName'],
                                            themeColor: boxColor,
                                          )
                                      ));
                                    }
                                ),
                                SizedBox(height: 10),
                                // SEÇENEK 4: DERS NOTLARI (HAP BİLGİLER)
                                _buildMenuOption(
                                    context: context,
                                    icon: Icons.menu_book_outlined,
                                    color: Colors.purple,
                                    title: "Hap Bilgiler",
                                    subtitle: "Taktikler, kurallar ve ders notları",
                                    onTap: () {
                                      Navigator.pop(context);
                                      Navigator.push(context, CuteRoute(
                                          page: NotesScreen(
                                            groupCode: groupCode,
                                            lessonId: lessonId,
                                            lessonName: data['lessonName'],
                                            themeColor: boxColor,
                                          )
                                      ));
                                    }
                                ),
                                SizedBox(height: 20),
                              ],
                            ),
                          );
                        }
                    );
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