import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:maatricare/models/mother_profile.dart';
import 'package:maatricare/services/hive_service.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class SelectMotherScreen extends StatefulWidget {
  const SelectMotherScreen({super.key});

  @override
  State<SelectMotherScreen> createState() =>
      _SelectMotherScreenState();
}

class _SelectMotherScreenState
    extends State<SelectMotherScreen> {

  final TextEditingController searchCtrl =
      TextEditingController();

  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    searchCtrl.addListener(() {
      setState(() {
        searchQuery =
            searchCtrl.text.toLowerCase();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.selectExistingMother),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 🔍 SEARCH BAR (Name OR Maatri ID)
            TextField(
              controller: searchCtrl,
              decoration: InputDecoration(
                hintText: loc.searchMotherHint,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.teal.shade50,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔥 AUTO-UPDATING LIST FROM HIVE
            Expanded(
              child: ValueListenableBuilder(
                valueListenable:
                    Hive.box<MotherProfile>(
                            HiveService.mothersBox)
                        .listenable(),
                builder: (context,
                    Box<MotherProfile> box, _) {

                  final mothers =
                      box.values.toList();

                  /// 🔥 FILTER ONLY BY NAME OR MAATRI ID
                  final filtered =
                      mothers.where((mother) {
                    return mother.name
                            .toLowerCase()
                            .contains(searchQuery) ||
                        mother.maatriId
                            .toLowerCase()
                            .contains(searchQuery);
                  }).toList();

                  if (filtered.isEmpty) {
                    return Center(
                      child: Text(
                        loc.noMotherFound,
                        style: TextStyle(
                          fontSize: 16,
                          color:
                              Colors.grey.shade600,
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final mother =
                          filtered[index];

                      return _buildMotherCard(
                          context, mother);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMotherCard(
      BuildContext context,
      MotherProfile mother) {

    final loc = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/mother-cards',
          arguments: mother,
        );
      },
      child: Container(
        margin:
            const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.teal.shade50,
          borderRadius:
              BorderRadius.circular(18),
          border: Border.all(
              color: Colors.teal.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.teal
                  .withOpacity(0.15),
              blurRadius: 8,
              offset:
                  const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            /// 👩 Mother Name
            Text(
              mother.name,
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
                color:
                    Colors.teal.shade800,
              ),
            ),

            const SizedBox(height: 6),

            /// 🆔 Maatri ID (Shown Clearly)
            Text(
              "${loc.maatriId}: ${mother.maatriId}",
              style: TextStyle(
                fontSize: 14,
                color: Colors.teal.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
