import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart'; // EKLENDİ
import '../services/database_service.dart';
import '../utils/theme_provider.dart';
import 'class_detail_screen.dart';
import '../utils/theme_helper.dart';
import '../utils/cute_route.dart';
import 'group_settings_screen.dart';
import 'package:app_links/app_links.dart';
import 'dart:async';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DatabaseService _dbService = DatabaseService();
  List<Map<String, dynamic>> _myGroups = [];
  late AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;

  // Giriş yapan kullanıcının bilgilerini alıyoruz
  final User? currentUser = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    _loadGroups();
    _initDeepLinks(); // Link dinleyici
  }

  void _initDeepLinks() {
    _appLinks = AppLinks();
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) async {
      // Gelen link: studycard://join/A1B2C3
      if (uri.scheme == 'studycard' && uri.host == 'join') {
        String code = uri.pathSegments.first; // A1B2C3 kodunu alır

        bool success = await _dbService.joinGroup(code);
        if (success) {
          _loadGroups();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Davet linkiyle sınıfa katıldın!")));
        }
      }
    });
  }

  @override
  void dispose() {
    _linkSubscription?.cancel();
    super.dispose();
  }

  void _loadGroups() async {
    var groups = await _dbService.getMyGroups();
    setState(() {
      _myGroups = groups;
    });
  }

  // ÇIKIŞ YAPMA FONKSİYONU
  void _logout() async {
    await FirebaseAuth.instance.signOut();
    // main.dart'taki StreamBuilder otomatik olarak LoginScreen'e yönlendirecektir.
  }

  void _showJoinDialog() {
    TextEditingController _controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Sınıfa Katıl"),
        content: TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: "6 Haneli Sınıf Kodu",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("İptal")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
            onPressed: () async {
              if (_controller.text.isNotEmpty) {
                bool success = await _dbService.joinGroup(_controller.text.trim());
                Navigator.pop(context);
                if (success) {
                  _loadGroups();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Sınıfa başarıyla katıldın!")));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("HATA: Sınıf bulunamadı!")));
                }
              }
            },
            child: const Text("KATIL", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }

  void _showCreateGroupDialog() {
    TextEditingController _controller = TextEditingController();
    bool _allowEdits = false;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              title: const Text("Yeni Sınıf Oluştur"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Sınıf Adı (Örn: YDS Kampı)",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text("Öğrenciler kart/not ekleyip silebilir mi?", style: TextStyle(fontSize: 14)),
                    value: _allowEdits,
                    activeColor: Colors.deepPurple,
                    onChanged: (bool value) {
                      setState(() {
                        _allowEdits = value;
                      });
                    },
                  )
                ],
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text("İptal")),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                  onPressed: () async {
                    if (_controller.text.isNotEmpty) {
                      String code = await _dbService.createGroup(_controller.text.trim(), _allowEdits);
                      _loadGroups();
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Sınıf açıldı! Sınıf Kodu: $code")));
                    }
                  },
                  child: const Text("OLUŞTUR", style: TextStyle(color: Colors.white)),
                )
              ],
            );
          }
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    // Kullanıcının adını e-postasından veya varsa displayName'den alıyoruz
    String userName = currentUser?.displayName ?? currentUser?.email?.split('@')[0] ?? "Kullanıcı";
    userName = userName[0].toUpperCase() + userName.substring(1); // İlk harfi büyük yap

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("Sınıflarım", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          Switch(
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              themeProvider.toggleTheme(value);
            },
            activeColor: Colors.deepPurple,
            activeTrackColor: Colors.deepPurple.shade200,
            inactiveThumbColor: Colors.orange,
            inactiveTrackColor: Colors.orange.shade200,
          ),
          IconButton(
            icon: const Icon(Icons.add_circle, color: Colors.deepPurple, size: 30),
            tooltip: "Sınıfa Katıl",
            onPressed: _showJoinDialog,
          ),
          // ÇIKIŞ BUTONU EKLENDİ
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            tooltip: "Çıkış Yap",
            onPressed: _logout,
          ),
          const SizedBox(width: 10),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateGroupDialog,
        backgroundColor: Colors.deepPurple,
        icon: const Icon(Icons.add_business, color: Colors.white),
        label: const Text("Sınıf Kur", style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HOŞGELDİN MESAJI EKLENDİ
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Text(
              "Hoş geldin $userName 👋",
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge?.color
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text("Hangi sınıfta çalışmak istersin?", style: TextStyle(color: Colors.grey)),
          ),
          const SizedBox(height: 10),

          Expanded(
            child: _myGroups.isEmpty
                ? Center(
                child: Text(
                  "Henüz bir sınıfta değilsin.\nSağ üstten ekleyebilir veya alttan kurabilirsin!",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
                )
            )
                : Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.0,
                ),
                itemCount: _myGroups.length,
                itemBuilder: (context, index) {
                  var group = _myGroups[index];
                  Color boxColor = ThemeHelper.getColor(index);

                  return InkWell(
                    onTap: () {
                      Navigator.push(context, CuteRoute(
                          page: ClassDetailScreen(groupCode: group['code'], groupName: group['name'])
                      ));
                    },
                    onLongPress: () async {
                      // Admin mi kontrolü
                      String? uid = FirebaseAuth.instance.currentUser?.uid;
                      var memberDoc = await FirebaseFirestore.instance.collection('groups').doc(group['code']).collection('members').doc(uid).get();
                      bool isAdmin = memberDoc.exists && memberDoc.data()?['role'] == 'admin';

                      showModalBottomSheet(
                        context: context,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                        builder: (context) => SafeArea(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Text("${group['name']} İşlemleri", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              ),
                              const Divider(),
                              if (isAdmin)
                                ListTile(
                                  leading: const Icon(Icons.settings, color: Colors.blue),
                                  title: const Text("Sınıf Ayarları ve Üyeler"),
                                  onTap: () {
                                    Navigator.pop(context); // Menüyü kapat

                                    // Sınıf ayarları ekranına sınıf kodu ve adını göndererek git
                                    Navigator.push(
                                      context,
                                      CuteRoute(
                                        page: GroupSettingsScreen(
                                          groupCode: group['code'],
                                          groupName: group['name'],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ListTile(
                                leading: const Icon(Icons.exit_to_app, color: Colors.red),
                                title: const Text("Sınıftan Ayrıl"),
                                onTap: () async {
                                  Navigator.pop(context);
                                  await _dbService.leaveGroup(group['code']);
                                  _loadGroups();
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: boxColor,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [BoxShadow(color: boxColor.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 5))]
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.school, size: 40, color: Colors.white),
                          const SizedBox(height: 10),
                          Text(
                            group['name'],
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                            child: Text(
                              group['code'],
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}