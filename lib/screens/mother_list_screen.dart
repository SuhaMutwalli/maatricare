import 'package:flutter/material.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class MotherListScreen extends StatelessWidget {
  const MotherListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.mothersList),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Text(
            "This screen serves as the digital registry of all pregnant mothers assigned to the ASHA worker. It displays each mother's profile summary, including Maatri ID, latest check-up date, and most recent risk prediction (High or Low). It allows the health worker to quickly review prediction history, monitor ongoing cases, identify high-risk mothers at a glance, and continue follow-up checkups efficiently. The screen acts as a real-time tracking dashboard for maternal monitoring within the assigned service area.",
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
