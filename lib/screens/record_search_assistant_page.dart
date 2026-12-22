
import 'package:flutter/material.dart';

const Color recordPrimary = Color(0xFF087F8C);
const Color recordBackground = Color(0xFFF4F8FA);

class RecordSearchAssistantPage extends StatefulWidget {
  const RecordSearchAssistantPage({super.key});

  @override
  State<RecordSearchAssistantPage> createState() =>
      _RecordSearchAssistantPageState();
}

class _RecordSearchAssistantPageState
    extends State<RecordSearchAssistantPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedCategory = 'All';
  String selectedFilter = 'All';

  final List<Map<String, String>> records = [
    {
      'title': 'Patient Medical History',
      'patient': 'Rahul Sharma',
      'id': 'PAT-1001',
      'category': 'Medical History',
      'date': '18 Dec 2026',
      'description': 'Hypertension history and previous treatments.',
      'status': 'Available',
      'details':
      'Patient has a history of hypertension. Regular blood pressure monitoring and scheduled follow-up are recorded.',
    },
    {
      'title': 'Prescription Record',
      'patient': 'Priya Verma',
      'id': 'PAT-1002',
      'category': 'Prescription',
      'date': '17 Dec 2026',
      'description': 'Previous prescribed medicines and dosage.',
      'status': 'Available',
      'details':
      'Prescription record contains medicine names, dosage and frequency entered by the treating doctor.',
    },
    {
      'title': 'Blood Test Report',
      'patient': 'Amit Kumar',
      'id': 'PAT-1003',
      'category': 'Lab Report',
      'date': '15 Dec 2026',
      'description': 'CBC and blood sugar test report.',
      'status': 'Available',
      'details':
      'Blood test report record. Refer to the original laboratory report for verified results.',
    },
    {
      'title': 'Appointment Record',
      'patient': 'Neha Singh',
      'id': 'PAT-1004',
      'category': 'Appointment',
      'date': '12 Dec 2026',
      'description': 'Previous consultation appointment details.',
      'status': 'Available',
      'details':
      'Appointment record includes consultation date and appointment information.',
    },
    {
      'title': 'Medical Imaging Report',
      'patient': 'Rohit Verma',
      'id': 'PAT-1005',
      'category': 'Imaging',
      'date': '10 Dec 2026',
      'description': 'Previous imaging report record.',
      'status': 'Pending',
      'details':
      'Imaging report is pending in this demo. Verify the original report before clinical use.',
    },
    {
      'title': 'Consultation Notes',
      'patient': 'Anjali Gupta',
      'id': 'PAT-1006',
      'category': 'Clinical Notes',
      'date': '08 Dec 2026',
      'description': 'Doctor consultation and examination notes.',
      'status': 'Available',
      'details':
      'Consultation note includes symptoms, examination findings and doctor-entered observations.',
    },
    {
      'title': 'Surgery History',
      'patient': 'Vikas Sharma',
      'id': 'PAT-1007',
      'category': 'Surgery',
      'date': '05 Dec 2026',
      'description': 'Previous surgery history record.',
      'status': 'Available',
      'details':
      'Previous surgery information and related medical documentation.',
    },
    {
      'title': 'Treatment Plan',
      'patient': 'Pooja Singh',
      'id': 'PAT-1008',
      'category': 'Treatment Plan',
      'date': '02 Dec 2026',
      'description': 'Patient treatment and follow-up plan.',
      'status': 'Available',
      'details':
      'Doctor-entered treatment plan and follow-up instructions.',
    },
  ];

  final List<String> categories = [
    'All',
    'Medical History',
    'Prescription',
    'Lab Report',
    'Appointment',
    'Imaging',
    'Clinical Notes',
    'Surgery',
    'Treatment Plan',
  ];

  List<Map<String, String>> get filteredRecords {
    final query = searchController.text.trim().toLowerCase();

    return records.where((record) {
      final matchesSearch =
          record['title']!.toLowerCase().contains(query) ||
              record['patient']!.toLowerCase().contains(query) ||
              record['id']!.toLowerCase().contains(query) ||
              record['description']!.toLowerCase().contains(query);

      final matchesCategory = selectedCategory == 'All' ||
          record['category'] == selectedCategory;

      final matchesStatus = selectedFilter == 'All' ||
          record['status'] == selectedFilter;

      return matchesSearch && matchesCategory && matchesStatus;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  IconData categoryIcon(String category) {
    switch (category) {
      case 'Medical History':
        return Icons.history;
      case 'Prescription':
        return Icons.medication;
      case 'Lab Report':
        return Icons.biotech;
      case 'Appointment':
        return Icons.calendar_month;
      case 'Imaging':
        return Icons.image_search;
      case 'Clinical Notes':
        return Icons.note_alt;
      case 'Surgery':
        return Icons.local_hospital;
      case 'Treatment Plan':
        return Icons.assignment;
      default:
        return Icons.folder;
    }
  }

  Color statusColor(String status) {
    return status == 'Available' ? Colors.green : Colors.orange;
  }

  void showRecordDetails(Map<String, String> record) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(record['title']!),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              detailRow('Patient', record['patient']!),
              detailRow('Patient ID', record['id']!),
              detailRow('Category', record['category']!),
              detailRow('Date', record['date']!),
              detailRow('Status', record['status']!),
              const Divider(height: 25),
              const Text(
                'Record Details',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                record['details']!,
                style: const TextStyle(height: 1.5),
              ),
            ],
          ),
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

  Widget detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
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
              textAlign: TextAlign.end,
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

  Widget summaryCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget recordCard(Map<String, String> record) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: recordPrimary.withOpacity(0.1),
                child: Icon(
                  categoryIcon(record['category']!),
                  color: recordPrimary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record['title']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      record['patient']!,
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
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: statusColor(record['status']!).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  record['status']!,
                  style: TextStyle(
                    color: statusColor(record['status']!),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 23),
          Text(
            record['description']!,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.badge_outlined,
                size: 15,
                color: Colors.grey,
              ),
              const SizedBox(width: 5),
              Text(
                record['id']!,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.calendar_today,
                size: 14,
                color: Colors.grey,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  record['date']!,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => showRecordDetails(record),
                child: const Text(
                  'View Record',
                  style: TextStyle(
                    color: recordPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final available =
        records.where((r) => r['status'] == 'Available').length;
    final pending =
        records.where((r) => r['status'] == 'Pending').length;

    return Scaffold(
      backgroundColor: recordBackground,
      appBar: AppBar(
        title: const Text(
          'Record Search Assistant',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: recordPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(15),
                children: [
                  Container(
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: recordPrimary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.manage_search,
                          color: Colors.white,
                          size: 32,
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Smart Medical Record Search',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Find patient records and medical documents quickly.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      summaryCard(
                        'Total Records',
                        '${records.length}',
                        Icons.folder,
                        recordPrimary,
                      ),
                      const SizedBox(width: 9),
                      summaryCard(
                        'Available',
                        '$available',
                        Icons.check_circle,
                        Colors.green,
                      ),
                      const SizedBox(width: 9),
                      summaryCard(
                        'Pending',
                        '$pending',
                        Icons.pending_actions,
                        Colors.orange,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Search Medical Records',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText:
                      'Search patient, ID, report or record...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: recordPrimary,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 17),

                  const Text(
                    'Record Category',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 9),

                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: categories.map((category) {
                        final selected = selectedCategory == category;

                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            selectedColor: recordPrimary,
                            labelStyle: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : Colors.black87,
                              fontSize: 11,
                            ),
                            onSelected: (_) {
                              setState(() {
                                selectedCategory = category;
                              });
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Search Results',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      DropdownButton<String>(
                        value: selectedFilter,
                        underline: const SizedBox(),
                        items: ['All', 'Available', 'Pending'].map((item) {
                          return DropdownMenuItem(
                            value: item,
                            child: Text(
                              item,
                              style: const TextStyle(fontSize: 12),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => selectedFilter = value);
                          }
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '${filteredRecords.length} records found',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 12),

                  if (filteredRecords.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(30),
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 45,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          Text('No matching records found'),
                        ],
                      ),
                    )
                  else
                    ...filteredRecords.map(recordCard),

                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.orange,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Demo records only. Connect your patient '
                                'database and access permissions before '
                                'using real medical records.',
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}

