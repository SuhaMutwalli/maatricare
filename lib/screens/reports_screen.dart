import 'package:flutter/material.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.reports),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Text(
            "This screen provides area-level maternal risk analytics generated from AI-based predictions. It presents the overall distribution of High and Low risk pregnancies within the ASHA worker’s assigned population. The dashboard includes summary statistics, trend insights, and aggregated risk counts to support data-driven decision-making. Additionally, it allows searching and viewing individual patient visual reports, enabling detailed analysis of past predictions and maternal health trends over time.",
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
