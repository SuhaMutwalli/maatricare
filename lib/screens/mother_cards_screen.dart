import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:maatricare/models/mother_profile.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class MotherCardsScreen extends StatelessWidget {
  final MotherProfile mother;

  const MotherCardsScreen({super.key, required this.mother});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.motherDetails),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// 🔷 Main Mother Profile Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.teal.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// 🆔 MAATRI ID (Now clearly visible at top)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 8, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "${loc.maatriId}: ${mother.maatriId}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.teal.shade900,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  _row(loc.fullName, mother.name),
                  const SizedBox(height: 10),

                  _row(loc.age, mother.age.toString()),
                  const SizedBox(height: 10),

                  _row(loc.phoneNumber, mother.phone),
                  const SizedBox(height: 10),

                  _row(loc.guardianName, mother.guardianName),
                  const SizedBox(height: 10),

                  _row(
                    loc.selectDate,
                    DateFormat('dd MMM yyyy')
                        .format(mother.lmpDate),
                  ),
                  const SizedBox(height: 10),

                  _row(loc.gravida,
                      mother.gravida.toString()),
                  const SizedBox(height: 10),

                  _row(loc.parity,
                      mother.parity.toString()),
                  const SizedBox(height: 10),

                  _row(loc.address, mother.address),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// 🔷 Edit Button
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  SnackBar(
                      content:
                          Text(loc.editComingSoon)),
                );
              },
              icon: const Icon(Icons.edit),
              label: Text(loc.editProfile),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.orange.shade600,
                foregroundColor: Colors.white,
                minimumSize:
                    const Size(double.infinity, 50),
              ),
            ),

            const SizedBox(height: 15),

            /// 🔷 Start Checkup Button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/checkup-14',
                  arguments: mother, // 🔥 important
                );
              },
              icon: const Icon(Icons.analytics),
              label: Text(loc.startCheckup),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.teal.shade700,
                foregroundColor: Colors.white,
                minimumSize:
                    const Size(double.infinity, 55),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            "$label:",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
        Expanded(
          flex: 6,
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 15,
            ),
          ),
        ),
      ],
    );
  }
}
