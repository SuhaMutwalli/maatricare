import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:maatricare/l10n/app_localizations.dart';
import 'package:maatricare/services/hive_service.dart';
import 'package:maatricare/models/mother_profile.dart';

class RegisterMotherScreen extends StatefulWidget {
  const RegisterMotherScreen({super.key});

  @override
  State<RegisterMotherScreen> createState() =>
      _RegisterMotherScreenState();
}

class _RegisterMotherScreenState
    extends State<RegisterMotherScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final ageCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final guardianCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final gravidaCtrl = TextEditingController();
  final parityCtrl = TextEditingController();

  DateTime? selectedLmpDate;
  bool isSaving = false;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  /// 🔥 Better ID generator (Stable + Scalable)
  String _generateMaatriId() {
    final box =
        Hive.box<MotherProfile>(HiveService.mothersBox);
    int count = box.length + 1001;
    return "MTR-$count";
  }

  Future<void> _registerMother() async {
    if (!_formKey.currentState!.validate()) return;

    if (selectedLmpDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text(AppLocalizations.of(context)!.selectDate),
        ),
      );
      return;
    }

    setState(() => isSaving = true);

    final box =
        Hive.box<MotherProfile>(HiveService.mothersBox);

    String maatriId = _generateMaatriId();

    /// 🔥 Check duplicate using maatriId (not phone)
    if (box.containsKey(maatriId)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!
              .motherAlreadyRegistered),
        ),
      );
      setState(() => isSaving = false);
      return;
    }

    MotherProfile mother = MotherProfile(
      maatriId: maatriId,
      name: nameCtrl.text.trim(),
      age: int.tryParse(ageCtrl.text.trim()) ?? 0,
      phone: phoneCtrl.text.trim(),
      guardianName: guardianCtrl.text.trim(),
      address: addressCtrl.text.trim(),
      lmpDate: selectedLmpDate!,
      gravida: int.tryParse(gravidaCtrl.text.trim()) ?? 0,
      parity: int.tryParse(parityCtrl.text.trim()) ?? 0,
      registeredDate: DateTime.now(),
    );

    /// 🔹 1️⃣ Save Offline using maatriId as KEY
    await box.put(maatriId, mother);

    /// 🔹 2️⃣ Save Online (Firestore using maatriId as doc ID)
    try {
      await _firestore
          .collection("mothers")
          .doc(maatriId)
          .set({
        "maatriId": maatriId,
        "name": mother.name,
        "age": mother.age,
        "phone": mother.phone,
        "guardianName": mother.guardianName,
        "address": mother.address,
        "lmpDate": mother.lmpDate,
        "gravida": mother.gravida,
        "parity": mother.parity,
        "registeredAt": FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint("Firestore Save Error: $e");
    }

    if (!mounted) return;

    setState(() => isSaving = false);

    /// 🔥 Show generated ID to ASHA worker
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("ID Generated: $maatriId"),
      ),
    );

    /// 🔹 3️⃣ Navigate to Mother Cards Screen
    Navigator.pushReplacementNamed(
      context,
      '/mother-cards',
      arguments: mother,
    );
  }

  Future<void> _pickLmpDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2015),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => selectedLmpDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.registerMother),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                _buildField(loc.motherName, nameCtrl),
                _buildField(loc.age, ageCtrl,
                    type: TextInputType.number),
                _buildField(loc.phoneNumber, phoneCtrl,
                    type: TextInputType.phone),
                _buildField(loc.guardianName, guardianCtrl),
                _buildField(loc.address, addressCtrl),
                _buildField(loc.gravida, gravidaCtrl,
                    type: TextInputType.number),
                _buildField(loc.parity, parityCtrl,
                    type: TextInputType.number),

                const SizedBox(height: 15),

                ListTile(
                  tileColor: Colors.teal.shade50,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                  title: Text(
                    selectedLmpDate == null
                        ? loc.selectDate
                        : DateFormat('dd MMM yyyy')
                            .format(selectedLmpDate!),
                  ),
                  trailing:
                      const Icon(Icons.calendar_today),
                  onTap: _pickLmpDate,
                ),

                const SizedBox(height: 30),

                isSaving
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: _registerMother,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.teal.shade700,
                          minimumSize:
                              const Size(double.infinity, 55),
                        ),
                        child: Text(
                          loc.registerNewMother,
                          style: const TextStyle(
                              fontSize: 18,
                              color: Colors.white),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label,
      TextEditingController ctrl,
      {TextInputType type =
          TextInputType.text}) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: ctrl,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.teal.shade50,
          border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(12)),
        ),
        validator: (value) =>
            (value == null || value.isEmpty)
                ? "$label required"
                : null,
      ),
    );
  }
}
