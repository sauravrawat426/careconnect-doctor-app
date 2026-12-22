
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color clinicalPrimary = Color(0xFF087F8C);
const Color clinicalBackground = Color(0xFFF4F8FA);

class ClinicalDocumentationAssistantPage extends StatefulWidget {
  const ClinicalDocumentationAssistantPage({super.key});

  @override
  State<ClinicalDocumentationAssistantPage> createState() =>
      _ClinicalDocumentationAssistantPageState();
}

class _ClinicalDocumentationAssistantPageState
    extends State<ClinicalDocumentationAssistantPage> {
  final patientController = TextEditingController();
  final ageController = TextEditingController();
  final symptomsController = TextEditingController();
  final historyController = TextEditingController();
  final examinationController = TextEditingController();
  final diagnosisController = TextEditingController();
  final treatmentController = TextEditingController();
  final medicineController = TextEditingController();
  final adviceController = TextEditingController();
  final followUpController = TextEditingController();

  String selectedGender = 'Male';
  String selectedType = 'Consultation Note';
  String generatedNote = '';

  @override
  void dispose() {
    patientController.dispose();
    ageController.dispose();
    symptomsController.dispose();
    historyController.dispose();
    examinationController.dispose();
    diagnosisController.dispose();
    treatmentController.dispose();
    medicineController.dispose();
    adviceController.dispose();
    followUpController.dispose();
    super.dispose();
  }

  void generateDocumentation() {
    if (patientController.text.trim().isEmpty ||
        symptomsController.text.trim().isEmpty ||
        diagnosisController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter patient name, symptoms and diagnosis.',
          ),
        ),
      );
      return;
    }

    setState(() {
      generatedNote = '''
CLINICAL DOCUMENTATION

Document Type: $selectedType

PATIENT INFORMATION
Patient Name: ${patientController.text}
Age: ${ageController.text}
Gender: $selectedGender

CHIEF COMPLAINT / SYMPTOMS
${symptomsController.text}

MEDICAL HISTORY
${historyController.text.isEmpty ? 'Not provided' : historyController.text}

CLINICAL EXAMINATION
${examinationController.text.isEmpty ? 'Not provided' : examinationController.text}

DIAGNOSIS
${diagnosisController.text}

TREATMENT PLAN
${treatmentController.text.isEmpty ? 'Not provided' : treatmentController.text}

MEDICATIONS
${medicineController.text.isEmpty ? 'Not provided' : medicineController.text}

DOCTOR'S ADVICE
${adviceController.text.isEmpty ? 'Not provided' : adviceController.text}

FOLLOW-UP
${followUpController.text.isEmpty ? 'Not specified' : followUpController.text}

Note: This document is generated from the information entered by the doctor. Verify all details before saving it to the patient's medical record.
''';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Clinical documentation generated successfully!'),
      ),
    );
  }

  Future<void> copyDocumentation() async {
    if (generatedNote.isEmpty) return;

    await Clipboard.setData(
      ClipboardData(text: generatedNote),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Documentation copied!')),
    );
  }

  void clearForm() {
    patientController.clear();
    ageController.clear();
    symptomsController.clear();
    historyController.clear();
    examinationController.clear();
    diagnosisController.clear();
    treatmentController.clear();
    medicineController.clear();
    adviceController.clear();
    followUpController.clear();

    setState(() {
      generatedNote = '';
      selectedGender = 'Male';
      selectedType = 'Consultation Note';
    });
  }

  Widget sectionHeading(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: clinicalPrimary, size: 21),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget inputField(
      String label,
      TextEditingController controller, {
        String? hint,
        int maxLines = 1,
        TextInputType keyboardType = TextInputType.text,
        bool required = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: required ? '$label *' : label,
          hintText: hint,
          alignLabelWithHint: maxLines > 1,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.all(14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: const BorderSide(
              color: clinicalPrimary,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  Widget generatedSection(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: clinicalPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value.isEmpty ? 'Not provided' : value,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: clinicalBackground,
      appBar: AppBar(
        title: const Text(
          'Clinical Documentation Assistant',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        backgroundColor: clinicalPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(15),
          children: [
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: clinicalPrimary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.edit_document,
                    color: Colors.white,
                    size: 32,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Clinical Documentation',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Create structured patient consultation notes easily.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            sectionHeading('Document Information', Icons.description),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: DropdownButtonFormField<String>(
                value: selectedType,
                decoration: const InputDecoration(
                  labelText: 'Documentation Type',
                  border: OutlineInputBorder(),
                ),
                items: [
                  'Consultation Note',
                  'Progress Note',
                  'Discharge Summary',
                  'Clinical Assessment',
                  'Follow-up Note',
                ].map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedType = value);
                  }
                },
              ),
            ),

            sectionHeading('Patient Information', Icons.person),

            inputField(
              'Patient Name',
              patientController,
              hint: 'Enter patient full name',
              required: true,
            ),

            Row(
              children: [
                Expanded(
                  child: inputField(
                    'Age',
                    ageController,
                    hint: 'Age',
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedGender,
                        isExpanded: true,
                        items: ['Male', 'Female', 'Other'].map((gender) {
                          return DropdownMenuItem(
                            value: gender,
                            child: Text(gender),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => selectedGender = value);
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),

            sectionHeading('Clinical Details', Icons.medical_services),

            inputField(
              'Chief Complaints / Symptoms',
              symptomsController,
              hint: 'Describe patient symptoms...',
              maxLines: 3,
              required: true,
            ),

            inputField(
              'Medical History',
              historyController,
              hint: 'Previous diseases, surgeries, family history...',
              maxLines: 3,
            ),

            inputField(
              'Clinical Examination',
              examinationController,
              hint: 'Enter examination findings and observations...',
              maxLines: 3,
            ),

            inputField(
              'Diagnosis',
              diagnosisController,
              hint: 'Enter clinical diagnosis...',
              maxLines: 2,
              required: true,
            ),

            sectionHeading('Treatment & Prescription', Icons.medication),

            inputField(
              'Treatment Plan',
              treatmentController,
              hint: 'Describe the planned treatment...',
              maxLines: 3,
            ),

            inputField(
              'Medications',
              medicineController,
              hint: 'Medicine name, dosage and frequency...',
              maxLines: 3,
            ),

            inputField(
              'Doctor Advice',
              adviceController,
              hint: 'Lifestyle advice and precautions...',
              maxLines: 3,
            ),

            inputField(
              'Follow-up Instructions',
              followUpController,
              hint: 'Enter next visit date or follow-up advice...',
              maxLines: 2,
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 50,
              child: ElevatedButton.icon(
                onPressed: generateDocumentation,
                icon: const Icon(Icons.auto_awesome),
                label: const Text(
                  'Generate Clinical Documentation',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: clinicalPrimary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: clearForm,
              icon: const Icon(Icons.refresh),
              label: const Text('Clear Form'),
              style: OutlinedButton.styleFrom(
                foregroundColor: clinicalPrimary,
                minimumSize: const Size(double.infinity, 45),
              ),
            ),

            if (generatedNote.isNotEmpty) ...[
              sectionHeading(
                'Generated Clinical Note',
                Icons.article_outlined,
              ),

              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: clinicalPrimary.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'DOCUMENT PREVIEW',
                      style: TextStyle(
                        color: clinicalPrimary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    const Divider(height: 22),
                    generatedSection('Patient', patientController.text),
                    generatedSection(
                      'Document Type',
                      selectedType,
                    ),
                    generatedSection(
                      'Symptoms',
                      symptomsController.text,
                    ),
                    generatedSection(
                      'Medical History',
                      historyController.text,
                    ),
                    generatedSection(
                      'Clinical Examination',
                      examinationController.text,
                    ),
                    generatedSection(
                      'Diagnosis',
                      diagnosisController.text,
                    ),
                    generatedSection(
                      'Treatment Plan',
                      treatmentController.text,
                    ),
                    generatedSection(
                      'Medications',
                      medicineController.text,
                    ),
                    generatedSection(
                      'Doctor Advice',
                      adviceController.text,
                    ),
                    generatedSection(
                      'Follow-up',
                      followUpController.text,
                    ),
                    const Divider(),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: copyDocumentation,
                        icon: const Icon(Icons.copy),
                        label: const Text('Copy Clinical Note'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: clinicalPrimary,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

