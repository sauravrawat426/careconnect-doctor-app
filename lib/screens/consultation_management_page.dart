
import 'package:flutter/material.dart';

class ConsultationManagementPage extends StatefulWidget {
  const ConsultationManagementPage({super.key});

  @override
  State<ConsultationManagementPage> createState() =>
      _ConsultationManagementPageState();
}

class _ConsultationManagementPageState
    extends State<ConsultationManagementPage> {
  static const Color primaryColor = Color(0xFF087F8C);

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> consultations = [
    {
      'patient': 'Rahul Sharma',
      'age': '32',
      'date': '22 Dec 2026',
      'time': '09:30 AM',
      'type': 'General Checkup',
      'status': 'Completed',
    },
    {
      'patient': 'Priya Verma',
      'age': '27',
      'date': '22 Dec 2026',
      'time': '10:30 AM',
      'type': 'Follow-up',
      'status': 'In Progress',
    },
    {
      'patient': 'Amit Kumar',
      'age': '45',
      'date': '22 Dec 2026',
      'time': '11:30 AM',
      'type': 'Blood Pressure',
      'status': 'Scheduled',
    },
  ];

  String searchQuery = '';

  List<Map<String, String>> get filteredConsultations {
    return consultations.where((consultation) {
      return consultation['patient']!
          .toLowerCase()
          .contains(searchQuery.toLowerCase());
    }).toList();
  }

  void addConsultation() {
    final nameController = TextEditingController();
    final ageController = TextEditingController();
    final typeController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Consultation'),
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
                    labelText: 'Patient Age',
                    prefixIcon: Icon(Icons.cake),
                  ),
                ),
                TextField(
                  controller: typeController,
                  decoration: const InputDecoration(
                    labelText: 'Consultation Type',
                    prefixIcon: Icon(Icons.medical_services),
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
                    typeController.text.trim().isEmpty) {
                  return;
                }

                setState(() {
                  consultations.insert(0, {
                    'patient': nameController.text.trim(),
                    'age': ageController.text.trim(),
                    'date': '22 Dec 2026',
                    'time': TimeOfDay.now().format(context),
                    'type': typeController.text.trim(),
                    'status': 'Scheduled',
                  });
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Save Consultation'),
            ),
          ],
        );
      },
    ).then((_) {
      nameController.dispose();
      ageController.dispose();
      typeController.dispose();
    });
  }

  void showConsultationDetails(Map<String, String> item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Consultation Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Patient: ${item['patient']}'),
              const SizedBox(height: 10),
              Text('Age: ${item['age']} years'),
              const SizedBox(height: 10),
              Text('Date: ${item['date']}'),
              const SizedBox(height: 10),
              Text('Time: ${item['time']}'),
              const SizedBox(height: 10),
              Text('Type: ${item['type']}'),
              const SizedBox(height: 10),
              Text('Status: ${item['status']}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            if (item['status'] != 'Completed')
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    item['status'] = 'Completed';
                  });
                  Navigator.pop(context);
                },
                child: const Text('Mark Completed'),
              ),
          ],
        );
      },
    );
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'In Progress':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final completed = consultations
        .where((e) => e['status'] == 'Completed').length;

    final inProgress = consultations
        .where((e) => e['status'] == 'In Progress').length;

    final scheduled = consultations
        .where((e) => e['status'] == 'Scheduled').length;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Consultation Overview',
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
                      'Total',
                      consultations.length.toString(),
                      Icons.people,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: summaryCard(
                      'Completed',
                      completed.toString(),
                      Icons.check_circle,
                      Colors.green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: summaryCard(
                      'In Progress',
                      inProgress.toString(),
                      Icons.pending_actions,
                      Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: summaryCard(
                      'Scheduled',
                      scheduled.toString(),
                      Icons.calendar_month,
                      Colors.blue,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Consultation List',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: addConsultation,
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

              TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search patient...',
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

              if (filteredConsultations.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(25),
                    child: Text('No consultations found'),
                  ),
                ),

              ...filteredConsultations.map((item) {
                return consultationCard(item);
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

  Widget consultationCard(Map<String, String> item) {
    final status = item['status']!;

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
                      item['patient']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Age: ${item['age']} years',
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor(status).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor(status),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  item['date']!,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              const Icon(Icons.access_time, size: 16, color: Colors.grey),
              const SizedBox(width: 5),
              Text(
                item['time']!,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  item['type']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => showConsultationDetails(item),
                child: const Text(
                  'View Details',
                  style: TextStyle(color: primaryColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
