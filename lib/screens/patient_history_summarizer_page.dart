
import 'package:flutter/material.dart';

const Color summarizerPrimary = Color(0xFF087F8C);
const Color summarizerBackground = Color(0xFFF4F8FA);

class PatientHistorySummarizerPage extends StatefulWidget {
  const PatientHistorySummarizerPage({super.key});

  @override
  State<PatientHistorySummarizerPage> createState() =>
      _PatientHistorySummarizerPageState();
}

class _PatientHistorySummarizerPageState
    extends State<PatientHistorySummarizerPage> {
  String selectedPatient = 'Rahul Sharma';
  bool summaryGenerated = true;

  final List<Map<String, dynamic>> patients = [
    {
      'name': 'Rahul Sharma',
      'age': '35',
      'gender': 'Male',
      'blood': 'B+',
      'condition': 'Hypertension',
      'allergies': 'Penicillin',
      'medicines': 'Amlodipine 5mg',
      'visits': '12',
      'lastVisit': '18 Dec 2026',
      'diagnosis': 'High blood pressure',
      'history':
      'Patient has a history of hypertension for 3 years. Blood pressure requires regular monitoring.',
      'tests': 'Blood Pressure, ECG, Lipid Profile',
      'notes': 'Regular follow-up recommended. Monitor BP daily.',
    },
    {
      'name': 'Priya Verma',
      'age': '29',
      'gender': 'Female',
      'blood': 'O+',
      'condition': 'Diabetes Type 2',
      'allergies': 'No known allergies',
      'medicines': 'Metformin 500mg',
      'visits': '8',
      'lastVisit': '15 Dec 2026',
      'diagnosis': 'Type 2 Diabetes',
      'history':
      'Patient has Type 2 Diabetes and needs regular blood glucose monitoring.',
      'tests': 'HbA1c, Fasting Blood Sugar',
      'notes': 'Follow prescribed diet and monitor blood sugar regularly.',
    },
    {
      'name': 'Amit Kumar',
      'age': '42',
      'gender': 'Male',
      'blood': 'A+',
      'condition': 'Asthma',
      'allergies': 'Dust',
      'medicines': 'Prescribed inhaler',
      'visits': '6',
      'lastVisit': '10 Dec 2026',
      'diagnosis': 'Bronchial Asthma',
      'history':
      'Patient has a history of asthma with occasional breathing difficulty.',
      'tests': 'Pulmonary Function Test',
      'notes': 'Avoid known triggers and attend scheduled follow-ups.',
    },
  ];

  Map<String, dynamic> get currentPatient =>
      patients.firstWhere((p) => p['name'] == selectedPatient);

  void generateSummary() {
    setState(() {
      summaryGenerated = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Patient history summary generated'),
      ),
    );
  }

  void copySummary() {
    final p = currentPatient;

    final summary = '''
PATIENT HISTORY SUMMARY

Patient: ${p['name']}
Age: ${p['age']}
Gender: ${p['gender']}
Blood Group: ${p['blood']}

Medical Condition: ${p['condition']}
Allergies: ${p['allergies']}
Current Medicines: ${p['medicines']}
Previous Visits: ${p['visits']}
Last Visit: ${p['lastVisit']}

Diagnosis: ${p['diagnosis']}
Medical History: ${p['history']}
Tests: ${p['tests']}
Doctor Notes: ${p['notes']}
''';

    // Clipboard is available through the Flutter services package.
    // Use the share/copy action from the dialog below if needed.
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Patient Summary'),
        content: SingleChildScrollView(
          child: SelectableText(summary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 8),
      child: Row(
        children: [
          Icon(icon, color: summarizerPrimary, size: 20),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget infoCard(
      String title,
      String value,
      IconData icon, {
        Color color = summarizerPrimary,
      }) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 19,
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 19),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget summarySection(
      String title,
      String description,
      IconData icon, {
        Color color = summarizerPrimary,
      }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 19),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = currentPatient;

    return Scaffold(
      backgroundColor: summarizerBackground,
      appBar: AppBar(
        title: const Text(
          'Patient History Summarizer',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: summarizerPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(15),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: summarizerPrimary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 30,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Patient History Summary',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Review patient medical information in one place.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            sectionTitle('Select Patient', Icons.person_search),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedPatient,
                  isExpanded: true,
                  items: patients.map((patient) {
                    return DropdownMenuItem<String>(
                      value: patient['name'],
                      child: Text(patient['name']),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedPatient = value;
                        summaryGenerated = false;
                      });
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 25,
                        backgroundColor: Color(0xFFE2F3F4),
                        child: Icon(
                          Icons.person,
                          color: summarizerPrimary,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              '${p['age']} years • ${p['gender']}',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.verified_user,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 25),
                  Row(
                    children: [
                      Expanded(
                        child: infoCard(
                          'Blood Group',
                          p['blood'],
                          Icons.bloodtype,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: infoCard(
                          'Previous Visits',
                          p['visits'],
                          Icons.calendar_month,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            sectionTitle('Medical Overview', Icons.medical_information),

            infoCard(
              'Primary Condition',
              p['condition'],
              Icons.monitor_heart,
              color: Colors.orange,
            ),
            const SizedBox(height: 9),
            infoCard(
              'Known Allergies',
              p['allergies'],
              Icons.warning_amber,
              color: Colors.red,
            ),
            const SizedBox(height: 9),
            infoCard(
              'Current Medicines',
              p['medicines'],
              Icons.medication,
            ),
            const SizedBox(height: 9),
            infoCard(
              'Last Visit',
              p['lastVisit'],
              Icons.event_available,
            ),

            const SizedBox(height: 18),

            SizedBox(
              height: 48,
              child: ElevatedButton.icon(
                onPressed: generateSummary,
                icon: const Icon(Icons.auto_awesome),
                label: const Text(
                  'Generate Patient Summary',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: summarizerPrimary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (summaryGenerated) ...[
              Row(
                children: [
                  Expanded(
                    child: sectionTitle(
                      'Generated Summary',
                      Icons.summarize,
                    ),
                  ),
                  IconButton(
                    onPressed: copySummary,
                    tooltip: 'View summary text',
                    icon: const Icon(
                      Icons.copy,
                      color: summarizerPrimary,
                    ),
                  ),
                ],
              ),

              summarySection(
                'Medical History',
                p['history'],
                Icons.history,
              ),
              summarySection(
                'Diagnosis',
                p['diagnosis'],
                Icons.health_and_safety,
                color: Colors.orange,
              ),
              summarySection(
                'Allergies & Medicines',
                'Allergies: ${p['allergies']}\nMedicines: ${p['medicines']}',
                Icons.medication,
                color: Colors.red,
              ),
              summarySection(
                'Previous Tests',
                p['tests'],
                Icons.biotech,
              ),
              summarySection(
                'Doctor Notes & Recommendations',
                p['notes'],
                Icons.note_alt,
                color: Colors.deepPurple,
              ),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.orange.withOpacity(0.3),
                  ),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.orange,
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Demo summary: Please verify all medical details '
                            'against the original patient records before '
                            'making clinical decisions.',
                        style: TextStyle(
                          fontSize: 12,
                          height: 1.4,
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

