

import 'package:flutter/material.dart';

class PatientRecordsPage extends StatefulWidget {
  const PatientRecordsPage({super.key});

  @override
  State<PatientRecordsPage> createState() => _PatientRecordsPageState();
}

class _PatientRecordsPageState extends State<PatientRecordsPage> {
  static const Color primaryColor = Color(0xFF087F8C);
  static const Color bgColor = Color(0xFFF4F8FA);

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> patientRecords = [
    {
      'name': 'Rahul Sharma',
      'id': 'PT001',
      'age': '32',
      'gender': 'Male',
      'phone': '9876543210',
      'blood': 'B+',
      'condition': 'High Blood Pressure',
      'date': '22 Dec 2026',
      'notes': 'Regular health monitoring required.',
    },
    {
      'name': 'Priya Verma',
      'id': 'PT002',
      'age': '27',
      'gender': 'Female',
      'phone': '9876543211',
      'blood': 'O+',
      'condition': 'Migraine',
      'date': '21 Dec 2026',
      'notes': 'Follow-up consultation recommended.',
    },
    {
      'name': 'Amit Kumar',
      'id': 'PT003',
      'age': '45',
      'gender': 'Male',
      'phone': '9876543212',
      'blood': 'A+',
      'condition': 'Diabetes',
      'date': '20 Dec 2026',
      'notes': 'Regular clinical review required.',
    },
  ];

  String searchQuery = '';

  List<Map<String, String>> get filteredRecords {
    return patientRecords.where((record) {
      final query = searchQuery.toLowerCase();

      return record['name']!.toLowerCase().contains(query) ||
          record['id']!.toLowerCase().contains(query) ||
          record['condition']!.toLowerCase().contains(query);
    }).toList();
  }

  void addPatientRecord() {
    final nameController = TextEditingController();
    final ageController = TextEditingController();
    final phoneController = TextEditingController();
    final conditionController = TextEditingController();
    final bloodController = TextEditingController();
    final notesController = TextEditingController();

    String gender = 'Male';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, dialogSetState) {
            return AlertDialog(
              title: const Text('Add Patient Record'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Patient Name',
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                    TextField(
                      controller: ageController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Age',
                        prefixIcon: Icon(Icons.cake),
                      ),
                    ),
                    DropdownButtonFormField<String>(
                      value: gender,
                      decoration: const InputDecoration(
                        labelText: 'Gender',
                        prefixIcon: Icon(Icons.people),
                      ),
                      items: ['Male', 'Female', 'Other']
                          .map(
                            (value) => DropdownMenuItem(
                          value: value,
                          child: Text(value),
                        ),
                      )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          dialogSetState(() => gender = value);
                        }
                      },
                    ),
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        prefixIcon: Icon(Icons.phone),
                      ),
                    ),
                    TextField(
                      controller: bloodController,
                      decoration: const InputDecoration(
                        labelText: 'Blood Group',
                        prefixIcon: Icon(Icons.bloodtype),
                      ),
                    ),
                    TextField(
                      controller: conditionController,
                      decoration: const InputDecoration(
                        labelText: 'Medical Condition',
                        prefixIcon: Icon(Icons.medical_services),
                      ),
                    ),
                    TextField(
                      controller: notesController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Medical Notes',
                        prefixIcon: Icon(Icons.notes),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (nameController.text.trim().isEmpty ||
                        ageController.text.trim().isEmpty ||
                        conditionController.text.trim().isEmpty) {
                      return;
                    }

                    setState(() {
                      patientRecords.insert(0, {
                        'name': nameController.text.trim(),
                        'id': 'PT${(patientRecords.length + 1).toString().padLeft(3, '0')}',
                        'age': ageController.text.trim(),
                        'gender': gender,
                        'phone': phoneController.text.trim(),
                        'blood': bloodController.text.trim().isEmpty
                            ? 'Not provided'
                            : bloodController.text.trim(),
                        'condition': conditionController.text.trim(),
                        'date': '22 Dec 2026',
                        'notes': notesController.text.trim(),
                      });
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Save Record'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      nameController.dispose();
      ageController.dispose();
      phoneController.dispose();
      conditionController.dispose();
      bloodController.dispose();
      notesController.dispose();
    });
  }

  void showRecordDetails(Map<String, String> record) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Patient Record Details'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                detailRow('Patient ID', record['id']!),
                detailRow('Name', record['name']!),
                detailRow('Age', record['age']!),
                detailRow('Gender', record['gender']!),
                detailRow('Phone', record['phone']!),
                detailRow('Blood Group', record['blood']!),
                detailRow('Condition', record['condition']!),
                detailRow('Date', record['date']!),
                const SizedBox(height: 12),
                const Text(
                  'Medical Notes',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  record['notes']!.isEmpty
                      ? 'No notes available'
                      : record['notes']!,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void deleteRecord(int index) {
    final record = filteredRecords[index];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Patient Record?'),
          content: Text(
            'Are you sure you want to delete ${record['name']}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  patientRecords.remove(record);
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 95,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Patient Records Overview',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: summaryCard(
                      'Total Records',
                      patientRecords.length.toString(),
                      Icons.folder,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: summaryCard(
                      'Male Patients',
                      patientRecords
                          .where((p) => p['gender'] == 'Male')
                          .length
                          .toString(),
                      Icons.male,
                      Colors.blue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: summaryCard(
                      'Female Patients',
                      patientRecords
                          .where((p) => p['gender'] == 'Female')
                          .length
                          .toString(),
                      Icons.female,
                      Colors.pink,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: summaryCard(
                      'Medical Records',
                      patientRecords.length.toString(),
                      Icons.medical_information,
                      Colors.orange,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      'All Patient Records',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: addPatientRecord,
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add Record'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search name, ID or condition...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              if (filteredRecords.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(25),
                    child: Text('No patient records found'),
                  ),
                ),

              ...filteredRecords.map((record) {
                final index = filteredRecords.indexOf(record);
                return recordCard(record, index);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget summaryCard(
      String title,
      String count,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(height: 10),
          Text(
            count,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget recordCard(Map<String, String> record, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: primaryColor.withOpacity(0.12),
                child: const Icon(
                  Icons.person,
                  color: primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record['name']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'ID: ${record['id']}',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'view') {
                    showRecordDetails(record);
                  } else if (value == 'delete') {
                    deleteRecord(index);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'view',
                    child: Text('View Details'),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete Record'),
                  ),
                ],
              ),
            ],
          ),
          const Divider(height: 25),
          Row(
            children: [
              const Icon(Icons.cake, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text('Age: ${record['age']}'),
              const SizedBox(width: 15),
              const Icon(Icons.bloodtype, size: 16, color: Colors.red),
              const SizedBox(width: 5),
              Text(record['blood']!),
            ],
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Condition: ${record['condition']}',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => showRecordDetails(record),
              child: const Text(
                'View Full Record',
                style: TextStyle(color: primaryColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
