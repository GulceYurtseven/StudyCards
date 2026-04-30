import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService = AuthService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLogin = true; // true: Giriş Yap, false: Kayıt Ol
  bool _isLoading = false;
  String _errorMessage = "";

  void _submit() async {
    setState(() {
      _isLoading = true;
      _errorMessage = "";
    });

    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = "Lütfen tüm alanları doldurun.";
        _isLoading = false;
      });
      return;
    }

    dynamic result;
    if (_isLogin) {
      result = await _authService.loginWithEmail(email, password);
    } else {
      result = await _authService.registerWithEmail(email, password);
    }

    if (result == null) {
      setState(() {
        _errorMessage = "İşlem başarısız! Bilgilerinizi kontrol edin veya şifrenizin en az 6 haneli olduğundan emin olun.";
        _isLoading = false;
      });
    }
    // Başarılı olursa main.dart'taki StreamBuilder otomatik algılayıp ana sayfaya atacak.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.school, size: 80, color: Colors.deepPurple),
              SizedBox(height: 20),
              Text(
                _isLogin ? "Hoş Geldin! 👋" : "Hesap Oluştur 🚀",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.deepPurple.shade800),
              ),
              SizedBox(height: 30),

              // E-posta Alanı
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "E-posta",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 15),

              // Şifre Alanı
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Şifre",
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 10),

              // Hata Mesajı
              if (_errorMessage.isNotEmpty)
                Text(_errorMessage, style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold), textAlign: TextAlign.center),

              SizedBox(height: 20),

              // Giriş / Kayıt Butonu
              _isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: _submit,
                child: Text(_isLogin ? "GİRİŞ YAP" : "KAYIT OL", style: TextStyle(fontSize: 18, color: Colors.white)),
              ),

              SizedBox(height: 15),

              // Mod Değiştirme Butonu
              TextButton(
                onPressed: () {
                  setState(() {
                    _isLogin = !_isLogin;
                    _errorMessage = "";
                  });
                },
                child: Text(
                  _isLogin ? "Hesabın yok mu? Kayıt Ol" : "Zaten hesabın var mı? Giriş Yap",
                  style: TextStyle(color: Colors.deepPurple.shade700, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}