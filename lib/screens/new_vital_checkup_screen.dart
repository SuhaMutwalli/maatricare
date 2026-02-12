import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:maatricare/models/maternal_checkup.dart';
import 'package:maatricare/models/mother_profile.dart';
import 'package:maatricare/l10n/app_localizations.dart';

class NewVitalCheckupScreen extends StatefulWidget {
  final MotherProfile mother;

  const NewVitalCheckupScreen({super.key, required this.mother});

  @override
  State<NewVitalCheckupScreen> createState() =>
      _NewVitalCheckupScreenState();
}

class _NewVitalCheckupScreenState
    extends State<NewVitalCheckupScreen> {

  final _formKey = GlobalKey<FormState>();

  final ageCtrl = TextEditingController();
  final gestWeeksCtrl = TextEditingController();
  final heightCtrl = TextEditingController();
  final weightCtrl = TextEditingController();
  final hbCtrl = TextEditingController();
  final sysCtrl = TextEditingController();
  final diaCtrl = TextEditingController();
  final parityCtrl = TextEditingController();
  final gravidaCtrl = TextEditingController();
  final abortionCtrl = TextEditingController();

  String trimester = "";
  String proteinuria = "";
  String diabetes = "";
  String conception = "";
  String fetus = "";
  String illness = "";
  String ongoingMed = "";
  String habits = "";

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  double _calculateBMI(double heightCm, double weightKg) {
    double heightMeter = heightCm / 100;
    return weightKg / (heightMeter * heightMeter);
  }

  Future<void> _saveCheckup() async {
    if (!_formKey.currentState!.validate()) return;

    final loc = AppLocalizations.of(context)!;

    try {
      double height = double.parse(heightCtrl.text.trim());
      double weight = double.parse(weightCtrl.text.trim());
      double bmi = _calculateBMI(height, weight);

      MaternalCheckup checkup = MaternalCheckup(
        maatriId: widget.mother.maatriId,
        checkupDate: DateTime.now(),
        age: int.parse(ageCtrl.text.trim()),
        gestationalWeeks:
            int.parse(gestWeeksCtrl.text.trim()),
        trimester: trimester,
        bmi: bmi.toStringAsFixed(2),
        hb: double.parse(hbCtrl.text.trim()),
        systolic: int.parse(sysCtrl.text.trim()),
        diastolic: int.parse(diaCtrl.text.trim()),
        proteinuria: proteinuria,
        diabetes: diabetes == loc.yes,
        parity: int.parse(parityCtrl.text.trim()),
        gravida: int.parse(gravidaCtrl.text.trim()),
        abortion: int.parse(abortionCtrl.text.trim()),
        conceptionMethod: conception,
        fetusType: fetus,
        illness: illness,
        ongoingMedicine: ongoingMed == loc.yes,
        habits: habits,
      );

      /// 🔹 SAVE OFFLINE (Hive)
      final box =
          Hive.box<MaternalCheckup>('checkupsBox');
      await box.add(checkup);

      /// 🔹 SAVE ONLINE (Firestore safely)
      try {
        await _firestore
            .collection('mothers')
            .doc(widget.mother.maatriId)
            .collection('checkups')
            .add({
          "maatriId": checkup.maatriId,
          "date": FieldValue.serverTimestamp(),
          "age": checkup.age,
          "gestWeeks": checkup.gestationalWeeks,
          "trimester": checkup.trimester,
          "height": height,
          "weight": weight,
          "bmi": bmi,
          "hb": checkup.hb,
          "systolic": checkup.systolic,
          "diastolic": checkup.diastolic,
          "proteinuria": checkup.proteinuria,
          "diabetes": checkup.diabetes,
          "parity": checkup.parity,
          "gravida": checkup.gravida,
          "abortion": checkup.abortion,
          "conception": checkup.conceptionMethod,
          "fetus": checkup.fetusType,
          "illness": checkup.illness,
          "ongoingMedicine": checkup.ongoingMedicine,
          "habits": checkup.habits,
        });
      } catch (e) {
        debugPrint("Firestore error: $e");
      }

      if (!mounted) return;

      /// 🔥 ALWAYS NAVIGATE
      Navigator.pushReplacementNamed(
        context,
        '/risk-result',
        arguments: {
          'mother': widget.mother,
          'checkup': checkup,
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid input values")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.startCheckup),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              /// MAATRI ID DISPLAY
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius:
                      BorderRadius.circular(10),
                ),
                child: Text(
                  "${loc.maatriId}: ${widget.mother.maatriId}",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 20),

              _numField(loc.age, ageCtrl),
              _numField(loc.gestationalWeeks, gestWeeksCtrl),

              _dropdownField(
                loc.trimesterLabel,
                [
                  loc.trimesterFirst,
                  loc.trimesterSecond,
                  loc.trimesterThird
                ],
                trimester,
                (val) => setState(() => trimester = val!),
              ),

              _numField(loc.heightCm, heightCtrl),
              _numField(loc.weightKg, weightCtrl),
              _numField(loc.hb, hbCtrl),
              _numField(loc.systolicBP, sysCtrl),
              _numField(loc.diastolicBP, diaCtrl),
              _numField(loc.parity, parityCtrl),
              _numField(loc.gravida, gravidaCtrl),
              _numField(loc.abortion, abortionCtrl),

              _dropdownField(
                loc.proteinuriaLabel,
                [
                  loc.proteinNegative,
                  loc.proteinTrace,
                  loc.proteinPlus1,
                  loc.proteinPlus2,
                  loc.proteinPlus3
                ],
                proteinuria,
                (val) => setState(() => proteinuria = val!),
              ),

              _dropdownField(
                loc.diabetesLabel,
                [loc.yes, loc.no],
                diabetes,
                (val) => setState(() => diabetes = val!),
              ),

              _dropdownField(
                loc.conceptionLabel,
                [loc.spontaneous, loc.ivf],
                conception,
                (val) => setState(() => conception = val!),
              ),

              _dropdownField(
                loc.fetusLabel,
                [loc.singleton, loc.twins],
                fetus,
                (val) => setState(() => fetus = val!),
              ),

              _dropdownField(
                loc.illnessLabel,
                [
                  loc.none,
                  loc.hypertension,
                  loc.thyroid,
                  loc.other
                ],
                illness,
                (val) => setState(() => illness = val!),
              ),

              _dropdownField(
                loc.ongoingMedicineLabel,
                [loc.yes, loc.no],
                ongoingMed,
                (val) => setState(() => ongoingMed = val!),
              ),

              _dropdownField(
                loc.habitsLabel,
                [
                  loc.none,
                  loc.smoking,
                  loc.tobacco,
                  loc.alcohol
                ],
                habits,
                (val) => setState(() => habits = val!),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: _saveCheckup,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.teal.shade700,
                  minimumSize:
                      const Size(double.infinity, 55),
                ),
                child: Text(
                  loc.predictRisk,
                  style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _numField(String label, TextEditingController ctrl) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: ctrl,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.teal.shade50,
          border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(12)),
        ),
        validator: (v) =>
            v == null || v.isEmpty ? "Required" : null,
      ),
    );
  }

  Widget _dropdownField(
      String label,
      List<String> items,
      String value,
      Function(String?) onChanged) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(vertical: 10),
      child: DropdownButtonFormField<String>(
        value: value.isEmpty ? null : value,
        items: items
            .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ))
            .toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.teal.shade50,
          border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(12)),
        ),
        validator: (v) =>
            v == null ? "Required" : null,
      ),
    );
  }
}
