import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/database_service.dart';
import 'package:share_plus/share_plus.dart';

class GroupSettingsScreen extends StatefulWidget {
  final String groupCode;
  final String groupName;

  GroupSettingsScreen({required this.groupCode, required this.groupName});

  @override
  _GroupSettingsScreenState createState() => _GroupSettingsScreenState();
}

class _GroupSettingsScreenState extends State<GroupSettingsScreen> {
  final DatabaseService _dbService = DatabaseService();
  bool _allowEdits = false;

  @override
  void initState() {
    super.initState();
    _fetchSettings();
  }

  void _fetchSettings() async {
    var doc = await FirebaseFirestore.instance.collection('groups').doc(widget.groupCode).get();
    if (doc.exists) {
      setState(() {
        _allowEdits = doc.data()?['allowStudentEdits'] ?? false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text("⚙️ Sınıf Ayarları"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.share),
            tooltip: "Davet Linki Paylaş",
            onPressed: () {
              // Share Plus ile telefonu açan paylaşım menüsünü tetikler
              String shareText = "Sınıfıma davetlisin! 🚀\n\nUygulamayı indirdikten sonra bu linke tıkla:\nstudycard://join/${widget.groupCode}\n\nVeya kodu manuel gir: ${widget.groupCode}";
              Share.share(shareText);
            },
          )
        ],
      ),
      body: Column(
        children: [
          // YETKİ ŞALTERİ
          Container(
            color: Colors.deepPurple.withOpacity(0.1),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SwitchListTile(
              title: Text("Öğrenciler ders/kart ekleyebilir mi?", style: TextStyle(fontWeight: FontWeight.bold)),
              value: _allowEdits,
              activeColor: Colors.deepPurple,
              onChanged: (val) async {
                setState(() => _allowEdits = val);
                await _dbService.updateGroupSettings(widget.groupCode, val);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Sınıf ayarları güncellendi.")));
              },
            ),
          ),
          Divider(height: 1, thickness: 2),

          // ÜYELER LİSTESİ
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("Sınıf Üyeleri", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('groups').doc(widget.groupCode).collection('members').orderBy('joinedAt').snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

                var members = snapshot.data!.docs;
                if (members.isEmpty) return Center(child: Text("Henüz üye yok."));

                return ListView.builder(
                  itemCount: members.length,
                  itemBuilder: (context, index) {
                    var data = members[index].data() as Map<String, dynamic>;
                    String uid = members[index].id;
                    String email = data['email'] ?? 'Bilinmiyor';
                    String role = data['role'] ?? 'student';

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: role == 'admin' ? Colors.deepPurple : Colors.grey,
                        child: Icon(role == 'admin' ? Icons.security : Icons.person, color: Colors.white),
                      ),
                      title: Text(email, style: TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(role == 'admin' ? "Yönetici (Admin)" : "Öğrenci"),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) async {
                          if (value == 'make_admin') {
                            await _dbService.updateMemberRole(widget.groupCode, uid, 'admin');
                          } else if (value == 'make_student') {
                            await _dbService.updateMemberRole(widget.groupCode, uid, 'student');
                          } else if (value == 'kick') {
                            await _dbService.removeMember(widget.groupCode, uid);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$email sınıftan atıldı!")));
                          }
                        },
                        itemBuilder: (context) => [
                          if (role == 'student') PopupMenuItem(value: 'make_admin', child: Text("Yönetici Yap")),
                          if (role == 'admin') PopupMenuItem(value: 'make_student', child: Text("Öğrenci Yap")),
                          PopupMenuItem(value: 'kick', child: Text("Sınıftan At", style: TextStyle(color: Colors.red))),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}