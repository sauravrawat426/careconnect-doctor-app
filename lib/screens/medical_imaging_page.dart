
import 'package:flutter/material.dart';

class MedicalImagingPage extends StatefulWidget {
  const MedicalImagingPage({super.key});

  @override
  State<MedicalImagingPage> createState() => _MedicalImagingPageState();
}

class _MedicalImagingPageState extends State<MedicalImagingPage> {
  static const Color primaryColor = Color(0xFF087F8C);
  static const Color bgColor = Color(0xFFF4F8FA);

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> imagingRecords = [
    {
      'patient': 'Rahul Sharma',
      'id': 'IMG001',
      'type': 'X-Ray',
      'bodyPart': 'Chest',
      'date': '22 Dec 2026',
      'doctor': 'Dr. Sharma',
      'status': 'Completed',
      'notes': 'Chest imaging report available for doctor review.',
    },
    {
      'patient': 'Priya Verma',
      'id': 'IMG002',
      'type': 'MRI',
      'bodyPart': 'Brain',
      'date': '21 Dec 2026',
      'doctor': 'Dr. Sharma',
      'status': 'Pending',
      'notes': 'MRI report is awaiting review.',
    },
    {
      'patient': 'Amit Kumar',
      'id': 'IMG003',
      'type': 'CT Scan',
      'bodyPart': 'Abdomen',
      'date': '20 Dec 2026',
      'doctor': 'Dr. Sharma',
      'status': 'Completed',
      'notes': 'CT scan report submitted for clinical assessment.',
    },
    {
      'patient': 'Neha Singh',
      'id': 'IMG004',
      'type': 'Ultrasound',
      'bodyPart': 'Abdomen',
      'date': '19 Dec 2026',
      'doctor': 'Dr. Sharma',
      'status': 'In Review',
      'notes': 'Imaging report is under review.',
    },
  ];

  String searchQuery = '';

  List<Map<String, String>> get filteredRecords {
    return imagingRecords.where((record) {
      final query = searchQuery.toLowerCase();

      return record['patient']!.toLowerCase().contains(query) ||
          record['type']!.toLowerCase().contains(query) ||
          record['id']!.toLowerCase().contains(query) ||
          record['bodyPart']!.toLowerCase().contains(query);
    }).toList();
  }

  void addImagingRecord() {
    final patientController = TextEditingController();
    final bodyPartController = TextEditingController();
    final notesController = TextEditingController();

    String selectedType = 'X-Ray';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, dialogSetState) {
            return AlertDialog(
              title: const Text('Add Medical Imaging'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: patientController,
                      decoration: const InputDecoration(
                        labelText: 'Patient Name',
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      value: selectedType,
                      decoration: const InputDecoration(
                        labelText: 'Imaging Type',
                        prefixIcon: Icon(Icons.medical_information),
                      ),
                      items: [
                        'X-Ray',
                        'MRI',
                        'CT Scan',
                        'Ultrasound',
                        'PET Scan',
                        'Mammography',
                      ].map((type) {
                        return DropdownMenuItem(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          dialogSetState(() => selectedType = value);
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: bodyPartController,
                      decoration: const InputDecoration(
                        labelText: 'Body Part',
                        prefixIcon: Icon(Icons.accessibility),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: notesController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Imaging Notes',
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
                    if (patientController.text.trim().isEmpty ||
                        bodyPartController.text.trim().isEmpty) {
                      return;
                    }

                    setState(() {
                      imagingRecords.insert(0, {
                        'patient': patientController.text.trim(),
                        'id':
                        'IMG${(imagingRecords.length + 1).toString().padLeft(3, '0')}',
                        'type': selectedType,
                        'bodyPart': bodyPartController.text.trim(),
                        'date': '22 Dec 2026',
                        'doctor': 'Dr. Sharma',
                        'status': 'Pending',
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
      patientController.dispose();
      bodyPartController.dispose();
      notesController.dispose();
    });
  }

  void showImagingDetails(Map<String, String> record) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Imaging Details'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                detailRow('Imaging ID', record['id']!),
                detailRow('Patient', record['patient']!),
                detailRow('Imaging Type', record['type']!),
                detailRow('Body Part', record['bodyPart']!),
                detailRow('Date', record['date']!),
                detailRow('Doctor', record['doctor']!),
                detailRow('Status', record['status']!),
                const SizedBox(height: 12),
                const Text(
                  'Notes',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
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
            if (record['status'] != 'Completed')
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    record['status'] = 'Completed';
                  });
                  Navigator.pop(dialogContext);
                },
                child: const Text('Mark Completed'),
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
            width: 100,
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
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'In Review':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }

  IconData getImagingIcon(String type) {
    switch (type) {
      case 'MRI':
        return Icons.monitor_heart;
      case 'CT Scan':
        return Icons.document_scanner;
      case 'Ultrasound':
        return Icons.waves;
      case 'PET Scan':
        return Icons.biotech;
      default:
        return Icons.medical_information;
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final completed = imagingRecords
        .where((record) => record['status'] == 'Completed')
        .length;

    final pending = imagingRecords
        .where((record) => record['status'] == 'Pending')
        .length;

    final inReview = imagingRecords
        .where((record) => record['status'] == 'In Review')
        .length;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Medical Imaging Overview',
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
                      'Total Scans',
                      imagingRecords.length.toString(),
                      Icons.image,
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
                      'Pending',
                      pending.toString(),
                      Icons.pending_actions,
                      Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: summaryCard(
                      'In Review',
                      inReview.toString(),
                      Icons.rate_review,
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
                      'Imaging Records',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: addImagingRecord,
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add Scan'),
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
                  hintText: 'Search patient, scan or body part...',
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
                    child: Text('No imaging records found'),
                  ),
                ),

              ...filteredRecords.map((record) {
                return imagingCard(record);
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

  Widget imagingCard(Map<String, String> record) {
    final status = record['status']!;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
                child: Icon(
                  getImagingIcon(record['type']!),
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
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${record['type']} - ${record['bodyPart']}',
                      style: const TextStyle(
                        fontSize: 12,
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
                  color: getStatusColor(status).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: getStatusColor(status),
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
              const Icon(
                Icons.calendar_month,
                size: 16,
                color: Colors.grey,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  record['date']!,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              Text(
                record['id']!,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => showImagingDetails(record),
              child: const Text(
                'View Details',
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

