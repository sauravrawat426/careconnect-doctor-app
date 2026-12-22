
import 'package:flutter/material.dart';

const Color notesPrimary = Color(0xFF087F8C);
const Color notesBackground = Color(0xFFF4F8FA);

class ClinicalNotesPage extends StatefulWidget {
  const ClinicalNotesPage({super.key});

  @override
  State<ClinicalNotesPage> createState() => _ClinicalNotesPageState();
}

class _ClinicalNotesPageState extends State<ClinicalNotesPage> {
  final TextEditingController patientController = TextEditingController();
  final TextEditingController complaintController = TextEditingController();
  final TextEditingController symptomsController = TextEditingController();
  final TextEditingController examinationController = TextEditingController();
  final TextEditingController diagnosisController = TextEditingController();
  final TextEditingController treatmentController = TextEditingController();
  final TextEditingController adviceController = TextEditingController();

  final List<Map<String, String>> notes = [];

  void saveNote() {
    if (patientController.text.trim().isEmpty ||
        complaintController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Patient name and chief complaint are required.'),
        ),
      );
      return;
    }

    setState(() {
      notes.insert(0, {
        'patient': patientController.text.trim(),
        'complaint': complaintController.text.trim(),
        'symptoms': symptomsController.text.trim(),
        'examination': examinationController.text.trim(),
        'diagnosis': diagnosisController.text.trim(),
        'treatment': treatmentController.text.trim(),
        'advice': adviceController.text.trim(),
        'date': DateTime.now().toString().substring(0, 16),
      });
    });

    patientController.clear();
    complaintController.clear();
    symptomsController.clear();
    examinationController.clear();
    diagnosisController.clear();
    treatmentController.clear();
    adviceController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Clinical note saved successfully!')),
    );
  }

  Widget inputField(
      String label,
      TextEditingController controller, {
        int lines = 1,
        String? hint,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        maxLines: lines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
          color: notesPrimary,
        ),
      ),
    );
  }

  @override
  void dispose() {
    patientController.dispose();
    complaintController.dispose();
    symptomsController.dispose();
    examinationController.dispose();
    diagnosisController.dispose();
    treatmentController.dispose();
    adviceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: notesBackground,
      appBar: AppBar(
        title: const Text('Clinical Notes'),
        backgroundColor: notesPrimary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: notesPrimary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.note_alt, color: Colors.white, size: 38),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Clinical Documentation',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Create and manage patient consultation notes.',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),
            sectionTitle('Patient Information'),
            inputField(
              'Patient Name *',
              patientController,
              hint: 'Enter patient name',
            ),

            sectionTitle('Consultation Details'),
            inputField(
              'Chief Complaint *',
              complaintController,
              lines: 2,
              hint: 'Main reason for consultation',
            ),
            inputField(
              'Symptoms',
              symptomsController,
              lines: 3,
              hint: 'Describe patient symptoms',
            ),
            inputField(
              'Clinical Examination',
              examinationController,
              lines: 3,
              hint: 'Enter examination findings',
            ),

            sectionTitle('Diagnosis & Treatment'),
            inputField(
              'Diagnosis',
              diagnosisController,
              lines: 2,
              hint: 'Enter clinical diagnosis',
            ),
            inputField(
              'Treatment Plan',
              treatmentController,
              lines: 3,
              hint: 'Enter treatment details',
            ),
            inputField(
              'Doctor Advice',
              adviceController,
              lines: 3,
              hint: 'Enter advice and follow-up instructions',
            ),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: saveNote,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Save Clinical Note',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: notesPrimary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),
            sectionTitle('Saved Clinical Notes'),

            if (notes.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'No clinical notes saved yet.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

            ...notes.map((note) {
              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE0F2F1),
                    child: Icon(Icons.description, color: notesPrimary),
                  ),
                  title: Text(
                    note['patient']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Complaint: ${note['complaint']}\n'
                        'Diagnosis: ${note['diagnosis']!.isEmpty ? 'Not entered' : note['diagnosis']}\n'
                        '${note['date']}',
                  ),
                  isThreeLine: true,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

