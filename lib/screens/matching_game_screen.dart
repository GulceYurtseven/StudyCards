import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:math';

class MatchingGameScreen extends StatefulWidget {
  final String? groupCode;
  final String? lessonId;
  final String lessonName;
  final Color themeColor;
  final List<Map<String, dynamic>>? preloadedCards; // FAVORİLER İÇİN EKLENDİ

  MatchingGameScreen({
    this.groupCode,
    this.lessonId,
    required this.lessonName,
    required this.themeColor,
    this.preloadedCards,
  });

  @override
  _MatchingGameScreenState createState() => _MatchingGameScreenState();
}

class _MatchingItem {
  final String id;
  final String text;
  final bool isQuestion;
  bool isVisible;
  bool isSelected;

  _MatchingItem({
    required this.id,
    required this.text,
    required this.isQuestion,
    this.isVisible = true,
    this.isSelected = false,
  });
}

class _MatchingGameScreenState extends State<MatchingGameScreen> {
  List<Map<String, dynamic>> _allCards = []; // Tipini değiştirdik (Hem firestore hem favorilere uysun diye)
  List<_MatchingItem> _gameItems = [];
  _MatchingItem? _firstSelectedItem;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _fetchCards();
  }

  void _fetchCards() async {
    // 1. EĞER FAVORİLER SAYFASINDAN GELDİYSEK (Hazır kartlar varsa):
    if (widget.preloadedCards != null) {
      setState(() {
        _allCards = widget.preloadedCards!;
        _startNewLevel();
      });
      return;
    }

    // 2. EĞER NORMAL DERS SAYFASINDAN GELDİYSEK (Veritabanından çek):
    if (widget.groupCode != null && widget.lessonId != null) {
      var snapshot = await FirebaseFirestore.instance
          .collection('groups')
          .doc(widget.groupCode)
          .collection('lessons')
          .doc(widget.lessonId)
          .collection('cards')
          .get();

      setState(() {
        // Firestore dökümanlarını Map'e çevirip içine ID'lerini gömüyoruz
        _allCards = snapshot.docs.map((doc) {
          var data = doc.data() as Map<String, dynamic>;
          data['id'] = doc.id; // Eşleştirme kontrolü için ID'yi sakla
          return data;
        }).toList();
        _startNewLevel();
      });
    }
  }

  void _startNewLevel() {
    if (_allCards.isEmpty) return;

    var random = Random();
    List<Map<String, dynamic>> selectionPool = List.from(_allCards)..shuffle(random);
    int count = min(selectionPool.length, 5); // 5 soru seç
    var selectedDocs = selectionPool.take(count).toList();

    List<_MatchingItem> tempItems = [];

    for (var data in selectedDocs) {
      String id = data['id'];

      // SORU KISMI
      tempItems.add(_MatchingItem(
          id: id,
          text: data['question'],
          isQuestion: true
      ));

      // CEVAP KISMI
      String fullAnswer = data['answer'];
      String shortAnswer = fullAnswer.split('\n')[0]; // Sadece ilk satırı al

      tempItems.add(_MatchingItem(
          id: id,
          text: shortAnswer,
          isQuestion: false
      ));
    }

    tempItems.shuffle(random);

    setState(() {
      _gameItems = tempItems;
      _firstSelectedItem = null;
      _isProcessing = false;
    });
  }

  void _onItemTap(int index) async {
    if (_isProcessing) return;
    if (!_gameItems[index].isVisible) return;
    if (_gameItems[index] == _firstSelectedItem) {
      setState(() {
        _gameItems[index].isSelected = false;
        _firstSelectedItem = null;
      });
      return;
    }

    setState(() {
      _gameItems[index].isSelected = true;
    });

    if (_firstSelectedItem == null) {
      _firstSelectedItem = _gameItems[index];
    } else {
      _isProcessing = true;
      bool isMatch = _firstSelectedItem!.id == _gameItems[index].id;

      if (isMatch) {
        await Future.delayed(Duration(milliseconds: 200));
        setState(() {
          _firstSelectedItem!.isVisible = false;
          _gameItems[index].isVisible = false;
          _firstSelectedItem = null;
          _isProcessing = false;
        });
        _checkLevelComplete();
      } else {
        await Future.delayed(Duration(milliseconds: 500));
        setState(() {
          _firstSelectedItem!.isSelected = false;
          _gameItems[index].isSelected = false;
          _firstSelectedItem = null;
          _isProcessing = false;
        });
      }
    }
  }

  void _checkLevelComplete() {
    bool allGone = _gameItems.every((item) => !item.isVisible);
    if (allGone) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Tebrikler! 🎉"), duration: Duration(milliseconds: 1000), backgroundColor: Colors.green)
      );
      Future.delayed(Duration(milliseconds: 1000), () {
        _startNewLevel();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text("🧩 ${widget.lessonName} - Oyun"), // Başlık dinamik oldu
        backgroundColor: widget.themeColor,
        elevation: 0,
      ),
      body: _allCards.length < 2
          ? Center(child: Text("Yetersiz kart sayısı (En az 2 olmalı)."))
          : Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: List.generate(5, (rowIndex) {
                  return Expanded(
                    child: Row(
                      children: List.generate(2, (colIndex) {
                        int index = rowIndex * 2 + colIndex;
                        if (index >= _gameItems.length) return SizedBox();
                        var item = _gameItems[index];

                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: !item.isVisible
                                ? SizedBox() // Eşleşen kart kaybolur
                                : GestureDetector(
                              onTap: () => _onItemTap(index),
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 300),
                                decoration: BoxDecoration(
                                    color: item.isSelected
                                        ? Colors.orangeAccent
                                        : (item.isQuestion ? widget.themeColor : widget.themeColor.withOpacity(0.65)),
                                    borderRadius: BorderRadius.circular(15),
                                    border: item.isSelected ? Border.all(color: Colors.white, width: 3) : null,
                                    boxShadow: [
                                      BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                                    ]
                                ),
                                padding: EdgeInsets.all(8),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      item.text,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}