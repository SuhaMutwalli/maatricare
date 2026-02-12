import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:maatricare/services/auth_service.dart';
import 'package:maatricare/services/hive_service.dart';
import 'package:maatricare/models/user_model.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  bool _loading = false;

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    String email = emailCtrl.text.trim();
    String password = passwordCtrl.text.trim();

    AppUser? user;

    // 🔐 Try Firebase Login
    try {
      user = await AuthService.loginFirebase(email, password);

      if (user != null) {
        final box = Hive.box(HiveService.appBox);
        await box.put('isLoggedIn', true);

        if (!mounted) return;

        Navigator.pushNamedAndRemoveUntil(
          context,
          '/dashboard',
          (route) => false,
        );
        return;
      }
    } catch (_) {}

    // 📦 Try Offline Login
    try {
      user = AuthService.loginOffline(email, password);

      if (user != null) {
        final box = Hive.box(HiveService.appBox);
        await box.put('isLoggedIn', true);

        if (!mounted) return;

        Navigator.pushNamedAndRemoveUntil(
          context,
          '/dashboard',
          (route) => false,
        );
        return;
      }
    } catch (_) {}

    // ❌ If both fail
    if (mounted) {
      _showMessage("Invalid email or password.");
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        // 🔙 Back to Language Screen
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/language');
          },
        ),
        title: Text(loc.login),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 30),

              // 📧 Email Field
              TextFormField(
                controller: emailCtrl,
                decoration: InputDecoration(
                  labelText: loc.email,
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.teal.shade50,
                ),
                validator: (value) =>
                    (value == null || value.isEmpty)
                        ? loc.email
                        : null,
              ),

              const SizedBox(height: 20),

              // 🔐 Password Field
              TextFormField(
                controller: passwordCtrl,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: loc.password,
                  border: const OutlineInputBorder(),
                  filled: true,
                  fillColor: Colors.teal.shade50,
                ),
                validator: (value) =>
                    (value == null || value.isEmpty)
                        ? loc.password
                        : null,
              ),

              const SizedBox(height: 40),

              // 🔘 Login Button
              _loading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      child: Text(
                        loc.login,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),

              const SizedBox(height: 20),

              // 🆕 Signup Button
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/signup');
                },
                child: Text(loc.signup),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
