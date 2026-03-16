import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flip_card/flip_card.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/services.dart';
import '../services/database_service.dart';
import '../utils/data_seeder.dart';

class StudyScreen extends StatefulWidget {
  final String groupCode;
  final String lessonId;
  final String lessonName;
  final Color themeColor;

  StudyScreen({
    required this.groupCode,
    required this.lessonId,
    required this.lessonName,
    required this.themeColor
  });

  @override
  _StudyScreenState createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  final DatabaseService _dbService = DatabaseService();

  // KLAVYE KONTROLLERİ
  final SwiperController _swiperController = SwiperController();
  List<GlobalKey<FlipCardState>> _cardKeys = [];
  int _currentIndex = 0;
  FocusNode _focusNode = FocusNode();

  List<String> _favoriteIds = [];
  List<DocumentSnapshot> _cachedCards = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  @override
  void dispose() {
    _swiperController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _loadFavorites() async {
    var ids = await _dbService.getFavoriteIds(widget.groupCode); // groupCode eklendi
    setState(() {
      _favoriteIds = ids;
    });
  }

  void _toggleFav(String cardId, String q, String a) async {
    await _dbService.toggleFavorite(widget.groupCode, cardId, q, a, widget.lessonName); // groupCode eklendi
    _loadFavorites();
  }

  void _handleKeyEvent(RawKeyEvent event) {
    if (event is RawKeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
        _swiperController.next();
      } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
        _swiperController.previous();
      } else if (event.logicalKey == LogicalKeyboardKey.space) {
        if (_cardKeys.isNotEmpty && _currentIndex < _cardKeys.length) {
          _cardKeys[_currentIndex].currentState?.toggleCard();
        }
      }
    }
  }

  void _showCardDialog(BuildContext context, {String? cardId, String? currentQ, String? currentA}) {
    TextEditingController qCtrl = TextEditingController(text: currentQ);
    TextEditingController aCtrl = TextEditingController(text: currentA);
    bool isEditing = cardId != null;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(isEditing ? "Kartı Düzenle" : "Yeni Kart Ekle"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: qCtrl,
                decoration: InputDecoration(
                    labelText: "Soru (Örn: Apple)",
                    border: OutlineInputBorder(),
                    hintText: "Sorunu buraya yaz..."
                ),
                maxLines: 3, // Soru da uzun olabilir
                minLines: 1,
              ),
              SizedBox(height: 15),
              TextField(
                controller: aCtrl,
                decoration: InputDecoration(
                  labelText: "Cevap / Detaylar",
                  border: OutlineInputBorder(),
                  hintText: "Örnek Format:\nAnlam: Elma\nÖrnek: I ate an apple.\nEş Anlam: Fruit",
                ),
                maxLines: 6, // CEVAP KISMI ARTIK GENİŞ
                minLines: 2,
                keyboardType: TextInputType.multiline,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("İptal")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: widget.themeColor),
            onPressed: () async {
              if (qCtrl.text.isNotEmpty && aCtrl.text.isNotEmpty) {
                if (isEditing) {
                  await _dbService.updateCard(widget.groupCode, widget.lessonId, cardId!, qCtrl.text.trim(), aCtrl.text.trim());
                } else {
                  await _dbService.addCard(widget.groupCode, widget.lessonId, qCtrl.text.trim(), aCtrl.text.trim());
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

  void _confirmDelete(BuildContext context, String cardId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Kartı Sil"),
        content: Text("Bu kart kalıcı olarak silinecek?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Vazgeç")),
          TextButton(
            onPressed: () async {
              await _dbService.deleteCard(widget.groupCode, widget.lessonId, cardId);
              Navigator.pop(context);
            },
            child: Text("SİL", style: TextStyle(color: Colors.red)),
          )
        ],
      ),
    );
  }

  void _showOptions(BuildContext context, String cardId, String q, String a) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.edit, color: Colors.blue),
              title: Text("Düzenle"),
              onTap: () {
                Navigator.pop(context);
                _showCardDialog(context, cardId: cardId, currentQ: q, currentA: a);
              },
            ),
            ListTile(
              leading: Icon(Icons.delete, color: Colors.red),
              title: Text("Sil"),
              onTap: () {
                Navigator.pop(context);
                _confirmDelete(context, cardId);
              },
            ),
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
        title: Text("🎯 ${widget.lessonName}", style: TextStyle(color: Theme.of(context).appBarTheme.foregroundColor)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: widget.themeColor),

        // --- ADMİN PANELİ
/*
        actions: [
          IconButton(
            icon: Icon(Icons.playlist_add_check_circle, size: 30),
            tooltip: "Hazır Paket Yükle",
            onPressed: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Theme.of(context).cardColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                builder: (context) {
                  return SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text("📚 Hangi Paketi Yükleyeceksin?", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                        Divider(),
                        ListTile(
                          leading: Icon(Icons.wordpress, color: Colors.blue),
                          title: Text("Genel Kelimeler Paketi"),
                          onTap: () async {
                            final messenger = ScaffoldMessenger.of(context);
                            Navigator.pop(context);
                            await _dbService.bulkAddCards(widget.groupCode, widget.lessonId, DataSeeder.kelimelerPaketi);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Kelimeler yüklendi! 🚀")));
                          },
                        ),
                        ListTile(
                          leading: Icon(Icons.link, color: Colors.orange),
                          title: Text("Bağlaçlar Paketi"),
                          onTap: () async {
                            final messenger = ScaffoldMessenger.of(context);
                            Navigator.pop(context);
                            await _dbService.bulkAddCards(widget.groupCode, widget.lessonId, DataSeeder.baglaclarPaketi);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Bağlaçlar yüklendi! 🚀")));
                          },
                        ),
                        ListTile(
                          leading: Icon(Icons.arrow_circle_right, color: Colors.green),
                          title: Text("Preposition Paketi"),
                          onTap: () async {
                            final messenger = ScaffoldMessenger.of(context);
                            Navigator.pop(context);
                            await _dbService.bulkAddCards(widget.groupCode, widget.lessonId, DataSeeder.prepositionPaketi);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Preposition kelimeleri yüklendi! 🚀")));
                          },
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          )
        ], //-------------*/
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCardDialog(context),
        backgroundColor: widget.themeColor,
        icon: Icon(Icons.add_circle, color: Colors.white),
        label: Text("Soru Ekle", style: TextStyle(color: Colors.white)),
      ),

      body: RawKeyboardListener(
        focusNode: _focusNode,
        autofocus: true,
        onKey: _handleKeyEvent,
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('groups')
              .doc(widget.groupCode)
              .collection('lessons')
              .doc(widget.lessonId)
              .collection('cards')
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return Center(child: CircularProgressIndicator(color: widget.themeColor));

            var currentDocs = snapshot.data!.docs;
            if (currentDocs.isEmpty) return Center(child: Text("📭 Henüz kart yok!", style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)));

            if (_cachedCards.isEmpty || _cachedCards.length != currentDocs.length) {
              _cachedCards = currentDocs.toList()..shuffle();
              _cardKeys = List.generate(_cachedCards.length, (_) => GlobalKey<FlipCardState>());
            }

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                ),
                Expanded(
                  child: Swiper(
                    controller: _swiperController,
                    itemCount: _cachedCards.length,
                    viewportFraction: 0.85,
                    scale: 0.9,
                    loop: false,
                    onIndexChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (BuildContext context, int index) {
                      var doc = _cachedCards[index];
                      var data = doc.data() as Map<String, dynamic>;
                      String cardId = doc.id;
                      bool isFav = _favoriteIds.contains(cardId);

                      return GestureDetector(
                        onLongPress: () => _showOptions(context, cardId, data['question'], data['answer']),
                        child: FlipCard(
                          key: _cardKeys[index],
                          direction: FlipDirection.HORIZONTAL,
                          // --- ÖN YÜZ (SORU) ---
                          front: _buildCardSide(
                              text: data['question'],
                              color: widget.themeColor,
                              label: "🤔 SORU",
                              isFav: isFav,
                              cardId: cardId,
                              otherSideText: data['answer'],
                              isBack: false
                          ),
                          back: _buildCardSide(
                              text: data['answer'],
                              color: widget.themeColor.withOpacity(0.6),
                              label: "💡 CEVAP",
                              isFav: isFav,
                              cardId: cardId,
                              otherSideText: data['question'],
                              isBack: true
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 80),
              ],
            );
          },
        ),
      ),
    );
  }

  // KUTUCUKLU TASARIM
  Widget _buildCardSide({
    required String text,
    required Color color,
    required String label,
    required bool isFav,
    required String cardId,
    required String otherSideText,
    required bool isBack // Kartın arkası mı kontrolü
  }) {

    // Eğer arka yüzdeysek, metni satırlara böl
    List<Widget> contentWidgets = [];

    if (isBack) {
      // Metni 'Enter' (\n) karakterine göre bölüyoruz
      List<String> lines = text.split('\n');

      for (String line in lines) {
        if (line.trim().isEmpty) continue; // Boş satırları atla

        // ":" karakterine göre başlık ve içeriği ayır (Örn: "Anlam: Elma")
        List<String> parts = line.split(':');
        String header = "";
        String body = line;

        if (parts.length > 1) {
          header = parts[0].trim(); // "Anlam"
          body = parts.sublist(1).join(':').trim(); // "Elma" (Geri kalanı birleştir)
        }

        contentWidgets.add(
            Container(
              width: double.infinity, // Kutuyu tam genişlik yap
              margin: EdgeInsets.only(bottom: 10), // Kutular arası boşluk
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25), // Hafif saydam beyaz
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.white.withOpacity(0.4), width: 1)
              ),
              child: header.isNotEmpty
                  ? RichText(
                text: TextSpan(
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    children: [
                      TextSpan(text: "$header: ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.yellowAccent)), // Başlık Sarı
                      TextSpan(text: body, style: TextStyle(fontWeight: FontWeight.w500)), // İçerik Beyaz
                    ]
                ),
              )
                  : Text(
                line, // Eğer başlık yoksa düz yaz
                style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            )
        );
      }
    } else {
      // Ön yüz (Soru) ise tek parça büyük yazı
      contentWidgets.add(
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
          )
      );
    }

    return Container(
      decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))]
      ),
      child: Stack(
        children: [
          // ORTA KISIM (İçerik Listesi)
          Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 60, 20, 50), // Üstten ve alttan boşluk bıraktık (Label ve buton için)
              child: SingleChildScrollView( // İçerik taşarsa kaydırılsın
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: contentWidgets,
                ),
              ),
            ),
          ),

          // Etiket (Soru/Cevap)
          Positioned(
            top: 20, left: 0, right: 0,
            child: Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
                child: Text(label, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
              ),
            ),
          ),

          // Favori Kalbi
          Positioned(
            top: 15, right: 15,
            child: IconButton(
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.white, size: 30),
              onPressed: () {
                String q = label.contains("SORU") ? text : otherSideText;
                String a = label.contains("SORU") ? otherSideText : text;
                _toggleFav(cardId, q, a);
              },
            ),
          ),

          // Alt Bilgi İkonu
          Positioned(
            bottom: 20, left: 0, right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label.contains("SORU") ? "Cevabı gör" : "Sıradaki",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                SizedBox(width: 5),
                Icon(label.contains("SORU") ? Icons.touch_app : Icons.arrow_forward, color: Colors.white70, size: 16)
              ],
            ),
          )
        ],
      ),
    );
  }
}