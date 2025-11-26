import 'package:firebase_crudnote/auth_service.dart';
import 'package:firebase_crudnote/home_page.dart';
import 'package:firebase_crudnote/register.dart';
import 'package:flutter/material.dart';
import 'package:firebase_crudnote/reset_password_page.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final AuthService auth = AuthService();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Damondamon")),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // --- Email Login ---
              TextField(
                controller: emailCtrl,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder()
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: passwordCtrl,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder()
                ),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                child: loading
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text("Login with Email"),
                onPressed: () async {
                  if (!mounted) return;

                  setState(() => loading = true);

                  final user = await auth.signInWithEmail(
                    emailCtrl.text, passwordCtrl.text);

                  if (!mounted) return;
                  setState(() => loading = false);

                  if (user != null) {
                    if (!mounted) return;
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }
                },

              ),
              SizedBox(height: 12),
              TextButton(
                child: Text("Forgot Password?"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ResetPasswordPage()),
                  );
                },
              ),
              SizedBox(height: 12),

              TextButton(
                child: Text("Don't have an account? Register."),
                onPressed: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (_) => RegisterPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}