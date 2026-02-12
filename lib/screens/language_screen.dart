import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:maatricare/services/hive_service.dart';
import 'package:maatricare/main.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class LanguageScreen extends StatefulWidget {
  final bool fromDashboard;

  const LanguageScreen({super.key, this.fromDashboard = false});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String? selectedLanguage;

  final List<Map<String, String>> languages = [
    {"name": "English", "code": "en"},
    {"name": "हिंदी", "code": "hi"},
    {"name": "मराठी", "code": "mr"},
    {"name": "ಕನ್ನಡ", "code": "kn"},
  ];

  @override
  void initState() {
    super.initState();
    final box = Hive.box(HiveService.appBox);
    selectedLanguage = box.get('selectedLanguage');
  }

  void _selectLanguage(String code) {
    setState(() {
      selectedLanguage = code;
    });
  }

  Future<void> _goNext() async {
    if (selectedLanguage == null) return;

    final box = Hive.box(HiveService.appBox);

    await box.put('languageSelected', true);
    await box.put('selectedLanguage', selectedLanguage);

    if (!mounted) return;

    // 🔥 Instantly change app language
    MaatricareApp.setLocale(
      context,
      Locale(selectedLanguage!),
    );

    Navigator.pushReplacementNamed(context, '/login');
  }

  Widget _buildLanguageButton(String name, String code) {
    bool isSelected = selectedLanguage == code;

    return GestureDetector(
      onTap: () => _selectLanguage(code),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? Colors.teal.withOpacity(0.6)
                  : Colors.grey.withOpacity(0.3),
              blurRadius: isSelected ? 15 : 5,
              spreadRadius: isSelected ? 2 : 1,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: isSelected ? Colors.teal : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            name,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 70),

            const Icon(
              Icons.language,
              size: 80,
              color: Colors.teal,
            ),

            const SizedBox(height: 20),

            Text(
              loc.chooseLanguage,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ...languages.map((lang) =>
                _buildLanguageButton(
                    lang["name"]!, lang["code"]!)),

            const Spacer(),

            // 🔥 Center Arrow Button
            Center(
              child: GestureDetector(
                onTap:
                    selectedLanguage == null ? null : _goNext,
                child: AnimatedContainer(
                  duration:
                      const Duration(milliseconds: 200),
                  height: 65,
                  width: 65,
                  decoration: BoxDecoration(
                    color: selectedLanguage == null
                        ? Colors.grey
                        : Colors.teal,
                    shape: BoxShape.circle,
                    boxShadow:
                        selectedLanguage == null
                            ? []
                            : [
                                BoxShadow(
                                  color: Colors.teal
                                      .withOpacity(0.5),
                                  blurRadius: 15,
                                  spreadRadius: 3,
                                )
                              ],
                  ),
                  child: const Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
