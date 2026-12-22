
import 'package:flutter/material.dart';

const Color emergencyPrimaryColor = Color(0xFF087F8C);
const Color emergencyBackgroundColor = Color(0xFFF4F8FA);

class EmergencyInformationPage extends StatefulWidget {
  const EmergencyInformationPage({super.key});

  @override
  State<EmergencyInformationPage> createState() =>
      _EmergencyInformationPageState();
}

class _EmergencyInformationPageState
    extends State<EmergencyInformationPage> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> patients = [
    {
      'name': 'Rahul Sharma',
      'id': 'PT-1001',
      'blood': 'B+',
      'allergy': 'Penicillin',
      'condition': 'Asthma',
      'contact': '9876543210',
      'emergency': 'Ramesh Sharma',
      'phone': '9876501234',
    },
    {
      'name': 'Priya Verma',
      'id': 'PT-1002',
      'blood': 'O+',
      'allergy': 'Dust',
      'condition': 'Diabetes',
      'contact': '9876543211',
      'emergency': 'Amit Verma',
      'phone': '9876501235',
    },
    {
      'name': 'Amit Kumar',
      'id': 'PT-1003',
      'blood': 'A+',
      'allergy': 'None',
      'condition': 'Hypertension',
      'contact': '9876543212',
      'emergency': 'Sunil Kumar',
      'phone': '9876501236',
    },
    {
      'name': 'Neha Singh',
      'id': 'PT-1004',
      'blood': 'AB+',
      'allergy': 'Food Allergy',
      'condition': 'None',
      'contact': '9876543213',
      'emergency': 'Pooja Singh',
      'phone': '9876501237',
    },
  ];

  List<Map<String, String>> get filteredPatients {
    final query = searchController.text.toLowerCase();

    return patients.where((patient) {
      return patient['name']!.toLowerCase().contains(query) ||
          patient['id']!.toLowerCase().contains(query) ||
          patient['blood']!.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: emergencyBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Emergency Information',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: emergencyPrimaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _emergencyBanner(),

              const SizedBox(height: 22),

              const Text(
                'Emergency Overview',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _summaryCard(
                      'Patients',
                      patients.length.toString(),
                      Icons.people,
                      emergencyPrimaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _summaryCard(
                      'Allergies',
                      patients
                          .where((p) => p['allergy'] != 'None')
                          .length
                          .toString(),
                      Icons.warning_amber,
                      Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _summaryCard(
                      'Conditions',
                      patients
                          .where((p) => p['condition'] != 'None')
                          .length
                          .toString(),
                      Icons.medical_information,
                      Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                'Patient Emergency Records',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search patient, ID or blood group...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              if (filteredPatients.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(25),
                    child: Text('No patient records found.'),
                  ),
                )
              else
                ...filteredPatients.map(
                      (patient) => _patientCard(patient),
                ),

              const SizedBox(height: 15),

              _emergencyGuidelines(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emergencyBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.emergency,
                color: Colors.red,
                size: 30,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Emergency Patient Information',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            'Quick access to important patient information '
                'during an emergency situation.',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(
      String title,
      String count,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 15,
        horizontal: 7,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 25),
          const SizedBox(height: 8),
          Text(
            count,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _patientCard(Map<String, String> patient) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 7,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFFE0F2F1),
                child: Icon(
                  Icons.person,
                  color: emergencyPrimaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patient['name']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      patient['id']!,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  patient['blood']!,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 25),

          _infoRow(
            Icons.warning_amber,
            'Allergies',
            patient['allergy']!,
            Colors.orange,
          ),

          const SizedBox(height: 10),

          _infoRow(
            Icons.medical_information,
            'Medical Condition',
            patient['condition']!,
            Colors.red,
          ),

          const SizedBox(height: 10),

          _infoRow(
            Icons.phone,
            'Patient Contact',
            patient['contact']!,
            emergencyPrimaryColor,
          ),

          const SizedBox(height: 10),

          _infoRow(
            Icons.contact_emergency,
            'Emergency Contact',
            patient['emergency']!,
            emergencyPrimaryColor,
          ),

          const SizedBox(height: 10),

          _infoRow(
            Icons.call,
            'Emergency Phone',
            patient['phone']!,
            emergencyPrimaryColor,
          ),

          const SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _showDetails(patient),
              icon: const Icon(Icons.visibility),
              label: const Text('View Emergency Details'),
              style: ElevatedButton.styleFrom(
                backgroundColor: emergencyPrimaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(
      IconData icon,
      String title,
      String value,
      Color color,
      ) {
    return Row(
      children: [
        Icon(icon, color: color, size: 19),
        const SizedBox(width: 10),
        Text(
          '$title: ',
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _emergencyGuidelines() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Emergency Guidelines',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text('• Verify patient identity before treatment.'),
          SizedBox(height: 8),
          Text('• Check allergies and existing medical conditions.'),
          SizedBox(height: 8),
          Text('• Contact the emergency contact when appropriate.'),
          SizedBox(height: 8),
          Text('• Follow your hospital emergency protocol.'),
        ],
      ),
    );
  }

  void _showDetails(Map<String, String> patient) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('Emergency Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _dialogRow('Patient', patient['name']!),
              _dialogRow('Patient ID', patient['id']!),
              _dialogRow('Blood Group', patient['blood']!),
              _dialogRow('Allergies', patient['allergy']!),
              _dialogRow('Condition', patient['condition']!),
              _dialogRow('Contact', patient['contact']!),
              _dialogRow('Emergency Person', patient['emergency']!),
              _dialogRow('Emergency Phone', patient['phone']!),
              const SizedBox(height: 10),
              const Text(
                'Demo information only. Confirm all details '
                    'from the patient’s verified medical record.',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Close',
                style: TextStyle(color: emergencyPrimaryColor),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _dialogRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

