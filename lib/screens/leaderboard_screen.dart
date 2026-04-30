import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/database_service.dart';

class LeaderboardScreen extends StatelessWidget {
  final String groupCode;
  final String lessonId;
  final String lessonName;
  final DatabaseService _dbService = DatabaseService();

  LeaderboardScreen({required this.groupCode, required this.lessonId, required this.lessonName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      appBar: AppBar(
        title: Text("🏆 Liderlik Tablosu", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Column(
              children: [
                Icon(Icons.emoji_events, size: 80, color: Colors.amber),
                SizedBox(height: 10),
                Text(lessonName, style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold)),
                Text("En İyiler Top 10", style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _dbService.getLeaderboard(groupCode, lessonId),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
                var docs = snapshot.data!.docs;

                if (docs.isEmpty) return Center(child: Text("Henüz kimse oynamadı. İlk sen ol!", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)));

                return ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    var data = docs[index].data() as Map<String, dynamic>;

                    // İlk 3 kişiye madalya rengi verelim
                    Color rankColor = Colors.grey.shade300;
                    if (index == 0) rankColor = Colors.amber; // Altın
                    if (index == 1) rankColor = Colors.blueGrey.shade300; // Gümüş
                    if (index == 2) rankColor = Colors.brown.shade400; // Bronz

                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      margin: EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: rankColor,
                          child: Text("#${index + 1}", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                        title: Text(data['userName'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        subtitle: Text("⏱️ ${data['time']} sn | ❌ ${data['mistakes']} hata"),
                        trailing: Text("${data['score']} Puan", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}