import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:maatricare/services/auth_service.dart';
import 'package:maatricare/services/hive_service.dart';
import 'package:maatricare/models/user_model.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController mobileCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  final TextEditingController confirmCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController workerIdCtrl = TextEditingController();
  final TextEditingController districtCtrl = TextEditingController();
  final TextEditingController phcLocalityCtrl = TextEditingController();
  final TextEditingController phcAreaCtrl = TextEditingController();

  String? _selectedRole;
  final List<String> _roles = [
    'ASHA Worker',
    'ANM Nurse',
    'Supervisor',
    'Other'
  ];

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    if (passwordCtrl.text != confirmCtrl.text) {
      _showMessage("Passwords do not match");
      return;
    }

    if (_selectedRole == null) {
      _showMessage("Please select your role");
      return;
    }

    setState(() => _isLoading = true);

    AppUser user = AppUser(
      name: nameCtrl.text.trim(),
      mobile: mobileCtrl.text.trim(),
      password: passwordCtrl.text.trim(),
      email: emailCtrl.text.trim(),
      workerId: workerIdCtrl.text.trim(),
      role: _selectedRole!,
      district: districtCtrl.text.trim(),
      phcLocality: phcLocalityCtrl.text.trim(),
      phcArea: phcAreaCtrl.text.trim(),
    );

    String result = await AuthService.registerUser(user);

    if (result == "success") {
      final box = Hive.box(HiveService.appBox);
      await box.put('isLoggedIn', false);

      if (!mounted) return;

      Navigator.pushReplacementNamed(context, '/login');
    } else {
      _showMessage(result);
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.createAccount),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildField(loc.fullName, nameCtrl),
              _buildField(loc.mobileNumber, mobileCtrl,
                  type: TextInputType.phone),
              _buildField(loc.email, emailCtrl,
                  type: TextInputType.emailAddress),

              const SizedBox(height: 16),

              _buildRoleDropdown(loc),

              _buildField(loc.workerId, workerIdCtrl),
              _buildField(loc.district, districtCtrl),
              _buildField(loc.phcLocality, phcLocalityCtrl),
              _buildField(loc.phcArea, phcAreaCtrl),

              const SizedBox(height: 20),

              _buildField(loc.password, passwordCtrl,
                  isPassword: true),
              _buildField(loc.confirmPassword, confirmCtrl,
                  isPassword: true),

              const SizedBox(height: 30),

              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _register,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        minimumSize:
                            const Size(double.infinity, 50),
                      ),
                      child: Text(
                        loc.signup,
                        style:
                            const TextStyle(fontSize: 18),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController ctrl,
      {bool isPassword = false,
      TextInputType type = TextInputType.text}) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: ctrl,
        obscureText: isPassword,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.teal.shade50,
        ),
        validator: (value) =>
            (value == null || value.isEmpty)
                ? label
                : null,
      ),
    );
  }

  Widget _buildRoleDropdown(AppLocalizations loc) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        value: _selectedRole,
        decoration: InputDecoration(
          labelText: loc.role,
          border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.teal.shade50,
        ),
        items: _roles
            .map((role) => DropdownMenuItem(
                value: role,
                child: Text(role)))
            .toList(),
        onChanged: (value) =>
            setState(() => _selectedRole = value),
        validator: (value) =>
            value == null ? loc.role : null,
      ),
    );
  }
}
