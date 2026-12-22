
import 'package:flutter/material.dart';

class SurgeryHistoryPage extends StatefulWidget {
  const SurgeryHistoryPage({super.key});

  @override
  State<SurgeryHistoryPage> createState() => _SurgeryHistoryPageState();
}

class _SurgeryHistoryPageState extends State<SurgeryHistoryPage> {
  static const Color primaryColor = Color(0xFF087F8C);
  static const Color backgroundColor = Color(0xFFF4F8FA);

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> surgeryRecords = [
    {
      'patient': 'Rahul Sharma',
      'age': '32',
      'surgery': 'Appendectomy',
      'doctor': 'Dr. Amit Verma',
      'date': '15 Dec 2026',
      'hospital': 'City Care Hospital',
      'status': 'Completed',
      'notes': 'Patient recovered well after surgery.',
    },
    {
      'patient': 'Priya Singh',
      'age': '27',
      'surgery': 'Gallbladder Surgery',
      'doctor': 'Dr. Neha Gupta',
      'date': '10 Nov 2026',
      'hospital': 'CareConnect Hospital',
      'status': 'Completed',
      'notes': 'Post-operative follow-up required.',
    },
    {
      'patient': 'Amit Kumar',
      'age': '45',
      'surgery': 'Knee Replacement',
      'doctor': 'Dr. Raj Sharma',
      'date': '05 Oct 2026',
      'hospital': 'Apollo Clinic',
      'status': 'Follow-up',
      'notes': 'Regular physiotherapy follow-up.',
    },
  ];

  List<Map<String, String>> get filteredRecords {
    final query = searchController.text.toLowerCase();

    return surgeryRecords.where((record) {
      return record['patient']!.toLowerCase().contains(query) ||
          record['surgery']!.toLowerCase().contains(query) ||
          record['doctor']!.toLowerCase().contains(query);
    }).toList();
  }

  void addSurgeryRecord() {
    final patientController = TextEditingController();
    final ageController = TextEditingController();
    final surgeryController = TextEditingController();
    final doctorController = TextEditingController();
    final hospitalController = TextEditingController();
    final notesController = TextEditingController();

    String status = 'Completed';
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add Surgery Record'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    buildInput(patientController, 'Patient Name'),
                    buildInput(ageController, 'Patient Age',
                        keyboardType: TextInputType.number),
                    buildInput(surgeryController, 'Surgery Name'),
                    buildInput(doctorController, 'Surgeon Name'),
                    buildInput(hospitalController, 'Hospital Name'),
                    buildInput(notesController, 'Surgery Notes'),
                    const SizedBox(height: 10),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Surgery Date'),
                      subtitle: Text(
                        '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                      ),
                      trailing: const Icon(Icons.calendar_month),
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: selectedDate,
                          firstDate: DateTime(1950),
                          lastDate: DateTime(2100),
                        );

                        if (date != null) {
                          setDialogState(() {
                            selectedDate = date;
                          });
                        }
                      },
                    ),
                    DropdownButtonFormField<String>(
                      initialValue: status,
                      decoration: const InputDecoration(
                        labelText: 'Surgery Status',
                      ),
                      items: ['Completed', 'Follow-up', 'Scheduled']
                          .map((value) => DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() => status = value);
                        }
                      },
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
                    if (patientController.text.trim().isEmpty ||
                        surgeryController.text.trim().isEmpty ||
                        doctorController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Patient, surgery and surgeon name are required',
                          ),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      surgeryRecords.insert(0, {
                        'patient': patientController.text.trim(),
                        'age': ageController.text.trim(),
                        'surgery': surgeryController.text.trim(),
                        'doctor': doctorController.text.trim(),
                        'date':
                        '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                        'hospital': hospitalController.text.trim(),
                        'status': status,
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
    );
  }

  Widget buildInput(
      TextEditingController controller,
      String label, {
        TextInputType keyboardType = TextInputType.text,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  void showDetails(Map<String, String> record) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Surgery Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            detail('Patient', record['patient']!),
            detail('Age', record['age']!),
            detail('Surgery', record['surgery']!),
            detail('Surgeon', record['doctor']!),
            detail('Date', record['date']!),
            detail('Hospital', record['hospital']!),
            detail('Status', record['status']!),
            const SizedBox(height: 10),
            const Text(
              'Notes',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(record['notes']!),
          ],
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

  Widget detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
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

  Color getStatusColor(String status) {
    if (status == 'Completed') return Colors.green;
    if (status == 'Follow-up') return Colors.orange;
    return Colors.blue;
  }

  Widget surgeryCard(Map<String, String> record) {
    final color = getStatusColor(record['status']!);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFFE0F2F1),
                child: Icon(
                  Icons.medical_services,
                  color: primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record['patient']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      'Age: ${record['age']}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  record['status']!,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          Text(
            record['surgery']!,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text('Surgeon: ${record['doctor']}'),
          const SizedBox(height: 6),
          Text('Date: ${record['date']}'),
          const SizedBox(height: 6),
          Text('Hospital: ${record['hospital']}'),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => showDetails(record),
              icon: const Icon(Icons.visibility),
              label: const Text('View Surgery Details'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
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
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Surgery History'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Surgery History Dashboard',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'View and manage patient surgery records.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: statCard(
                    'Total Surgeries',
                    surgeryRecords.length.toString(),
                    Icons.medical_services,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: statCard(
                    'Completed',
                    surgeryRecords
                        .where((e) => e['status'] == 'Completed')
                        .length
                        .toString(),
                    Icons.check_circle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search patient or surgery...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Surgery Records',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: addSurgeryRecord,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (filteredRecords.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text('No surgery records found'),
                ),
              )
            else
              ...filteredRecords.map(surgeryCard),
          ],
        ),
      ),
    );
  }

  Widget statCard(String title, String count, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primaryColor, size: 25),
          const SizedBox(height: 10),
          Text(
            count,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

