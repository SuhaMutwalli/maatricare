import 'package:flutter/material.dart';
import 'package:maatricare/models/mother_profile.dart';
import 'package:maatricare/models/maternal_checkup.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class RiskPredictionScreen extends StatelessWidget {
  final MotherProfile mother;
  final MaternalCheckup checkup;

  const RiskPredictionScreen({
    super.key,
    required this.mother,
    required this.checkup,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    /// 🔥 SIMPLE TEMP RISK LOGIC (Replace with ML later)
    bool isHighRisk = false;

    if (checkup.systolic >= 140 ||
        checkup.diastolic >= 90 ||
        checkup.hb < 10 ||
        checkup.diabetes == true) {
      isHighRisk = true;
    }

    final Color riskColor =
        isHighRisk ? Colors.red : Colors.green;

    final String riskText =
        isHighRisk ? loc.highRisk : loc.lowRisk;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.riskResult),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// 🔷 Mother Info Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.teal.shade200),
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    "${loc.maatriId}: ${mother.maatriId}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text("${loc.fullName}: ${mother.name}"),
                  const SizedBox(height: 6),

                  Text("${loc.age}: ${checkup.age}"),
                  const SizedBox(height: 6),

                  Text("${loc.hb}: ${checkup.hb}"),
                  const SizedBox(height: 6),

                  Text(
                      "${loc.systolicBP}/${loc.diastolicBP}: ${checkup.systolic}/${checkup.diastolic}"),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// 🔷 Risk Result Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: riskColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(
                    isHighRisk
                        ? Icons.warning_rounded
                        : Icons.check_circle,
                    size: 60,
                    color: riskColor,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    riskText,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: riskColor,
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// 🔷 Back Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(
                    context,
                    ModalRoute.withName('/dashboard'),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.teal.shade700,
                  minimumSize:
                      const Size(double.infinity, 55),
                ),
                child: Text(
                  loc.backToDashboard,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
