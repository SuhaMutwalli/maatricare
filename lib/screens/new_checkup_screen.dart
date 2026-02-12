import 'package:flutter/material.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class NewCheckupScreen extends StatelessWidget {
  const NewCheckupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.startCheckup),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 40),

            // 🔹 REGISTER NEW MOTHER
            _buildOptionCard(
              context,
              icon: Icons.person_add_alt_1,
              title: loc.registerNewMother,
              subtitle: loc.registerNewMotherSubtitle,
              onTap: () {
                Navigator.pushNamed(context, '/register-mother');
              },
            ),

            const SizedBox(height: 30),

            // 🔹 SELECT EXISTING MOTHER
            _buildOptionCard(
              context,
              icon: Icons.folder_open,
              title: loc.selectExistingMother,
              subtitle: loc.selectExistingMotherSubtitle,
              onTap: () {
                Navigator.pushNamed(context, '/select-mother');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.teal.shade50,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.teal.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.teal.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 6),
            )
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 60, color: Colors.teal.shade700),
            const SizedBox(height: 15),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.teal.shade800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 14,
                color: Colors.teal.shade600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
