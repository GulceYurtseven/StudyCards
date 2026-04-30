import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Kullanıcı durumunu dinle (Giriş yapmış mı, yapmamış mı?)
  Stream<User?> get user => _auth.authStateChanges();

  // Mevcut Kullanıcının Kimliğini (UID) al
  String? get currentUserId => _auth.currentUser?.uid;

  // E-posta ve Şifre ile Kayıt Ol
  Future<User?> registerWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return result.user;
    } catch (e) {
      print("Kayıt Hatası: ${e.toString()}");
      return null;
    }
  }

  // E-posta ve Şifre ile Giriş Yap
  Future<User?> loginWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return result.user;
    } catch (e) {
      print("Giriş Hatası: ${e.toString()}");
      return null;
    }
  }

  // Çıkış Yap
  Future<void> signOut() async {
    await _auth.signOut();
  }
}