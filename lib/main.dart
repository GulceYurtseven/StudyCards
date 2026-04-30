import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:study_card/screens/login_screen.dart';
import 'package:window_manager/window_manager.dart';
import 'dart:io'; // Platform kontrolü için gerekli (Windows mu Android mi?)
import 'firebase_config.dart';
import 'screens/home_screen.dart';
import 'utils/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --- WINDOWS PENCERE BOYUTU AYARI
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    await windowManager.ensureInitialized();
    WindowOptions windowOptions = const WindowOptions(
      size: Size(1000, 1000), // Uygulamanın ilk açılış boyutu
      minimumSize: Size(400, 400), // En fazla ne kadar küçültülebileceği
      center: true, // Ekranda ortala
      title: "StudyCards",
    );
    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  }
  // --- FIREBASE BAŞLATMA AYARI ---
  if (Platform.isWindows) {
    await Firebase.initializeApp(
      options: WindowsFirebaseOptions.currentPlatform,
    );
  } else {
    await Firebase.initializeApp();
  }

  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StudyCards',
      scrollBehavior: MyCustomScrollBehavior(),
      themeMode: themeProvider.themeMode,
      theme: MyThemes.lightTheme,
      darkTheme: MyThemes.darkTheme,
        home: StreamBuilder<User?>(
            stream: FirebaseAuth.instance.authStateChanges(),
            builder: (context, snapshot) {
              // Eğer giriş yapmış bir kullanıcı varsa Sınıflarım ekranını göster
              if (snapshot.hasData) {
                return HomeScreen();
              }
              // Giriş yapmamışsa Giriş/Kayıt ekranını göster
              return LoginScreen();
            },
        ),
    );
  }
}
class MyCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices =>
      {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse, // Fare ile sürüklemeyi açar
      };
}