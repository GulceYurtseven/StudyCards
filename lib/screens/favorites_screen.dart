import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import '../services/database_service.dart';
import '../utils/theme_helper.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final DatabaseService _dbService = DatabaseService();
  List<Map<String, String>> _favCards = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    List<String> rawData = await _dbService.getFavoriteCards();
    List<Map<String, String>> parsedList = [];

    for (var item in rawData) {
      var parts = item.split('|');
      if (parts.length >= 4) {
        parsedList.add({
          'id': parts[0],
          'question': parts[1],
          'answer': parts[2],
          'lesson': parts[3],
        });
      }
    }
    setState(() {
      _favCards = parsedList;
    });
  }

  // Favoriden çıkarma işlemi
  void _removeFromFav(String id, String q, String a, String l) async {
    await _dbService.toggleFavorite(id, q, a, l);
    _loadData(); // Listeyi yenile
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text("❤️ Favorilerim", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(
            color: Theme.of(context).appBarTheme.foregroundColor
        ),
      ),
      body: _favCards.isEmpty
          ? Center(
          child: Text(
            "Henüz favori kartın yok.\nDers çalışırken beğendiğin soruları ekle!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
          )
      )
          : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _favCards.length,
        itemBuilder: (context, index) {
          var card = _favCards[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: SizedBox(
              height: 280,
              child: FlipCard(
                direction: FlipDirection.VERTICAL,
                front: _buildSide(
                    text: card['question']!,
                    badge: card['lesson']!,
                    color: Colors.red.shade100,
                    isFront: true,
                    cardData: card
                ),
                back: _buildSide(
                    text: card['answer']!,
                    badge: "CEVAP",
                    color: Colors.green.shade100,
                    isFront: false,
                    cardData: card
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSide({
    required String text,
    required String badge,
    required Color color,
    required bool isFront,
    required Map<String, String> cardData
  }) {

    List<Widget> contentWidgets = [];

    // Metni satırlara böl
    List<String> lines = text.split('\n');

    for (String line in lines) {
      if (line.trim().isEmpty) continue;

      // ":" karakterine göre başlık ve içeriği ayır
      List<String> parts = line.split(':');
      String header = "";
      String body = line;

      if (parts.length > 1) {
        header = parts[0].trim();
        body = parts.sublist(1).join(':').trim();
      }

      // Ön yüz (Soru) ise büyük tek parça, Arka yüz ise kutucuklu
      if (isFront && header.isEmpty) {
        contentWidgets.add(
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
            )
        );
      } else {
        // Kutucuklu Yapı
        contentWidgets.add(
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 8),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5), // Hafif saydam
                borderRadius: BorderRadius.circular(12),
              ),
              child: header.isNotEmpty
                  ? RichText(
                text: TextSpan(
                    style: TextStyle(color: Colors.black87, fontSize: 16),
                    children: [
                      TextSpan(text: "$header: ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                      TextSpan(text: body),
                    ]
                ),
              )
                  : Text(line, style: TextStyle(fontSize: 16, color: Colors.black87)),
            )
        );
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 3))],
      ),
      child: Stack(
        children: [
          // ORTA KISIM (Kaydırılabilir İçerik)
          Center(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 50, 20, 20), // Üstten boşluk (Etiket için)
              child: SingleChildScrollView( // <-- TAŞMA SORUNUNU ÇÖZEN KAHRAMAN
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: contentWidgets,
                ),
              ),
            ),
          ),

          // Etiket (Ders Adı / Cevap)
          Positioned(
            top: 15, left: 15,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: Colors.white54, borderRadius: BorderRadius.circular(10)),
              child: Text(badge, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black87)),
            ),
          ),

          // Silme Butonu (Sadece ön yüzde)
          if (isFront)
            Positioned(
              top: 10, right: 10,
              child: IconButton(
                icon: Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => _removeFromFav(cardData['id']!, cardData['question']!, cardData['answer']!, cardData['lesson']!),
              ),
            )
        ],
      ),
    );
  }
}