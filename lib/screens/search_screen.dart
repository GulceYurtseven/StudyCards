import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flip_card/flip_card.dart';
import '../services/database_service.dart';

class SearchScreen extends StatefulWidget {
  final String groupCode;
  final String lessonId;
  final String lessonName;
  final Color themeColor;

  SearchScreen({
    required this.groupCode,
    required this.lessonId,
    required this.lessonName,
    required this.themeColor,
  });

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final DatabaseService _dbService = DatabaseService();
  List<DocumentSnapshot> _allCards = [];
  List<DocumentSnapshot> _filteredCards = [];
  TextEditingController _searchController = TextEditingController();

  List<String> _favoriteIds = [];

  @override
  void initState() {
    super.initState();
    _fetchCards();
    _loadFavorites();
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

  void _fetchCards() async {
    var snapshot = await FirebaseFirestore.instance
        .collection('groups')
        .doc(widget.groupCode)
        .collection('lessons')
        .doc(widget.lessonId)
        .collection('cards')
        .orderBy('createdAt', descending: true) // En yeniler üstte olsun
        .get();

    setState(() {
      _allCards = snapshot.docs;
      _filteredCards = _allCards;
    });
  }

  // ARAMA FONKSİYONU
  void _filterCards(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredCards = _allCards;
      });
      return;
    }

    String lowerQuery = query.toLowerCase();
    setState(() {
      _filteredCards = _allCards.where((doc) {
        var data = doc.data() as Map<String, dynamic>;
        String q = (data['question'] ?? '').toLowerCase();
        String a = (data['answer'] ?? '').toLowerCase();
        // Hem soruda hem cevapta kelimeyi ara
        return q.contains(lowerQuery) || a.contains(lowerQuery);
      }).toList();
    });
  }

  // SİLME ONAYI (Tekrar eden kartları silmek için)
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
              _fetchCards(); // Listeyi yenile
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Kart silindi.")));
            },
            child: Text("SİL", style: TextStyle(color: Colors.red)),
          )
        ],
      ),
    );
  }

  // KART SEÇENEKLERİ MENÜSÜ
  void _showOptions(BuildContext context, String cardId) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.delete, color: Colors.red),
              title: Text("Kartı Sil"),
              subtitle: Text("Tekrar eden veya gereksiz kartı sil"),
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
        backgroundColor: widget.themeColor,
        elevation: 0,
        title: TextField(
          controller: _searchController,
          autofocus: true,
          onChanged: _filterCards,
          style: TextStyle(color: Colors.white, fontSize: 18),
          decoration: InputDecoration(
            hintText: "Kelime veya anlam ara...",
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
            suffixIcon: IconButton(
              icon: Icon(Icons.clear, color: Colors.white),
              onPressed: () {
                _searchController.clear();
                _filterCards('');
              },
            ),
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: _filteredCards.isEmpty
          ? Center(child: Text("Sonuç bulunamadı.", style: TextStyle(fontSize: 18)))
          : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _filteredCards.length,
        itemBuilder: (context, index) {
          var doc = _filteredCards[index];
          var data = doc.data() as Map<String, dynamic>;
          String cardId = doc.id;
          bool isFav = _favoriteIds.contains(cardId);

          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: GestureDetector(
              onLongPress: () => _showOptions(context, cardId), // Basılı tutunca silme seçeneği
              child: SizedBox(
                height: 280,
                child: FlipCard(
                  direction: FlipDirection.VERTICAL,
                  front: _buildCardSide(data['question'], widget.themeColor, "🤔 SORU", isFav, cardId, data['answer'], false),
                  back: _buildCardSide(data['answer'], widget.themeColor.withOpacity(0.6), "💡 CEVAP", isFav, cardId, data['question'], true),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCardSide(String text, Color color, String label, bool isFav, String cardId, String otherSideText, bool isBack) {
    List<Widget> contentWidgets = [];

    if (isBack) {
      List<String> lines = text.split('\n');
      for (String line in lines) {
        if (line.trim().isEmpty) continue;
        List<String> parts = line.split(':');
        String header = "";
        String body = line;

        if (parts.length > 1) {
          header = parts[0].trim();
          body = parts.sublist(1).join(':').trim();
        }

        contentWidgets.add(
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 8),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.4), width: 1)
              ),
              child: header.isNotEmpty
                  ? RichText(
                text: TextSpan(
                    style: TextStyle(color: Colors.white, fontSize: 16),
                    children: [
                      TextSpan(text: "$header: ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.yellowAccent)),
                      TextSpan(text: body, style: TextStyle(fontWeight: FontWeight.w500)),
                    ]
                ),
              )
                  : Text(line, style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w500), textAlign: TextAlign.center),
            )
        );
      }
    } else {
      contentWidgets.add(
          Text(text, textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white))
      );
    }

    return Container(
      decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 3))]
      ),
      child: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: contentWidgets,
                ),
              ),
            ),
          ),
          Positioned(
            top: 15, left: 15,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
              child: Text(label, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          Positioned(
            top: 10, right: 10,
            child: IconButton(
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.white),
              onPressed: () {
                String q = label.contains("SORU") ? text : otherSideText;
                String a = label.contains("SORU") ? otherSideText : text;
                _toggleFav(cardId, q, a);
              },
            ),
          ),
        ],
      ),
    );
  }
}