import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/database_service.dart';
import '../utils/theme_provider.dart';
import 'class_detail_screen.dart';
import '../utils/theme_helper.dart'; // Renkleri çektik
import '../utils/cute_route.dart';
import 'favorites_screen.dart';   // Animasyonu çektik

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DatabaseService _dbService = DatabaseService();
  List<Map<String, dynamic>> _myGroups = [];

  @override
  void initState() {
    super.initState();
    _loadGroups();
  }

  void _loadGroups() async {
    var groups = await _dbService.getMyGroups();
    setState(() {
      _myGroups = groups;
    });
  }

  void _showJoinDialog() {
    TextEditingController _controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), // Yuvarlak köşe
        title: Text("Sınıfa Katıl"), // Text rengini kaldırdım, temadan alacak
        content: TextField(
          controller: _controller,
          decoration: InputDecoration(
            hintText: "Sınıf Kodu (Örn: A1B2C3)",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              bool success = await _dbService.joinGroupLocally(_controller.text.trim());
              if (success) {
                _loadGroups();
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Kod bulunamadı!")));
              }
            },
            child: Text("KATIL", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Provider'a erişim
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      // Arka plan rengini "Theme"den al diyoruz (Otomatik değişecek)
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: Text("Sınıflarım", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        // AppBar rengi de otomatize edildi
        actions: [
          // KARANLIK MOD
          Switch(
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              themeProvider.toggleTheme(value);
            },
            activeColor: Colors.deepPurple,
            activeTrackColor: Colors.deepPurple.shade200,
            inactiveThumbColor: Colors.orange, // Güneşi temsilen
            inactiveTrackColor: Colors.orange.shade200,
          ),

          // FAVORİLER BUTONU ❤
          IconButton(
              icon: Icon(Icons.favorite, color: Colors.redAccent, size: 30),
              onPressed: () {
                Navigator.push(context, CuteRoute(page: FavoritesScreen()));
              }
          ),

          // (GERİ GELEN) SINIF EKLE BUTONU
          IconButton(
            icon: Icon(Icons.add_circle, color: Colors.deepPurple, size: 30),
            tooltip: "Sınıfa Katıl",
            onPressed: _showJoinDialog,
          ),

          SizedBox(width: 10),
        ],
      ),
      body: _myGroups.isEmpty
          ? Center(
          child: Text(
            "Henüz bir sınıfta değilsin.\nSağ üstten ekleyebilirsin!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
          )
      )
          : Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Yan yana 2 kutu
            crossAxisSpacing: 15, // Yatay boşluk
            mainAxisSpacing: 15, // Dikey boşluk
            childAspectRatio: 1.0, // Tam kare
          ),
          itemCount: _myGroups.length,
          itemBuilder: (context, index) {
            var group = _myGroups[index];
            Color boxColor = ThemeHelper.getColor(index); // Rastgele renk seç

            return InkWell(
              onTap: () {
                Navigator.push(context, CuteRoute(
                    page: ClassDetailScreen(groupCode: group['code'], groupName: group['name'])
                ));
              },
              onLongPress: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text("Sınıftan Ayrıl"),
                    content: Text("${group['name']} listenden kaldırılsın mı?"),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: Text("İptal")),
                      TextButton(
                        onPressed: () async {
                          await _dbService.leaveGroup(group['code']);
                          _loadGroups(); // Listeyi yenile
                          Navigator.pop(context);
                        },
                        child: Text("AYRIL", style: TextStyle(color: Colors.red)),
                      )
                    ],
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                    color: boxColor,
                    borderRadius: BorderRadius.circular(25), // Yuvarlatılmış köşeler
                    boxShadow: [
                      BoxShadow(color: boxColor.withOpacity(0.4), blurRadius: 10, offset: Offset(0, 5))
                    ]
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.school, size: 40, color: Colors.white),
                    SizedBox(height: 10),
                    Text(
                      group['name'],
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 5),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                      child: Text(
                        group['code'],
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}