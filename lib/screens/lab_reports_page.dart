
import 'package:flutter/material.dart';

const Color labPrimary = Color(0xFF087F8C);
const Color labBackground = Color(0xFFF4F8FA);

class LabReportsPage extends StatefulWidget {
  const LabReportsPage({super.key});

  @override
  State<LabReportsPage> createState() => _LabReportsPageState();
}

class _LabReportsPageState extends State<LabReportsPage> {
  final List<Map<String, String>> reports = [
    {
      'patient': 'Rahul Sharma',
      'test': 'Complete Blood Count',
      'date': '22 Dec 2026',
      'lab': 'City Diagnostic Lab',
      'status': 'Completed',
      'result': 'Report available for doctor review.',
    },
    {
      'patient': 'Priya Verma',
      'test': 'Blood Sugar Test',
      'date': '22 Dec 2026',
      'lab': 'Health Care Laboratory',
      'status': 'Pending',
      'result': 'Report is awaiting laboratory processing.',
    },
    {
      'patient': 'Amit Kumar',
      'test': 'Lipid Profile',
      'date': '21 Dec 2026',
      'lab': 'City Diagnostic Lab',
      'status': 'Completed',
      'result': 'Report available for doctor review.',
    },
  ];

  final patientController = TextEditingController();
  final testController = TextEditingController();
  final labController = TextEditingController();

  void addReport() {
    patientController.clear();
    testController.clear();
    labController.clear();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add New Lab Report'),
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
              const SizedBox(height: 12),
              TextField(
                controller: testController,
                decoration: const InputDecoration(
                  labelText: 'Test Name',
                  prefixIcon: Icon(Icons.biotech),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: labController,
                decoration: const InputDecoration(
                  labelText: 'Laboratory Name',
                  prefixIcon: Icon(Icons.local_hospital),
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
              backgroundColor: labPrimary,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              if (patientController.text.trim().isEmpty ||
                  testController.text.trim().isEmpty ||
                  labController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please fill all fields'),
                  ),
                );
                return;
              }

              setState(() {
                reports.insert(0, {
                  'patient': patientController.text.trim(),
                  'test': testController.text.trim(),
                  'date': '22 Dec 2026',
                  'lab': labController.text.trim(),
                  'status': 'Pending',
                  'result': 'Report is awaiting laboratory processing.',
                });
              });

              Navigator.pop(dialogContext);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Lab report added successfully'),
                ),
              );
            },
            child: const Text('Save Report'),
          ),
        ],
      ),
    );
  }

  void viewReport(Map<String, String> report) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Lab Report Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detail('Patient', report['patient']!),
            _detail('Test', report['test']!),
            _detail('Laboratory', report['lab']!),
            _detail('Date', report['date']!),
            _detail('Status', report['status']!),
            const Divider(),
            Text(report['result']!),
            const SizedBox(height: 8),
            const Text(
              'Demo information only. Verify actual laboratory results before clinical use.',
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text('$label: $value'),
    );
  }

  @override
  void dispose() {
    patientController.dispose();
    testController.dispose();
    labController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pending = reports.where((r) => r['status'] == 'Pending').length;
    final completed = reports.length - pending;

    return Scaffold(
      backgroundColor: labBackground,
      appBar: AppBar(
        title: const Text('Lab Reports'),
        backgroundColor: labPrimary,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addReport,
        backgroundColor: labPrimary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Report'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: labPrimary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.biotech,
                    size: 40,
                    color: Colors.white,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Laboratory Reports',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Manage and review patient lab reports',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: _statCard(
                    'Total',
                    reports.length.toString(),
                    Icons.folder,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _statCard(
                    'Pending',
                    pending.toString(),
                    Icons.pending_actions,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _statCard(
                    'Completed',
                    completed.toString(),
                    Icons.check_circle,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'Patient Lab Reports',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (reports.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text('No lab reports available'),
                ),
              ),

            ...List.generate(reports.length, (index) {
              final report = reports[index];
              final isCompleted = report['status'] == 'Completed';

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Color(0xFFE0F2F1),
                            child: Icon(
                              Icons.description,
                              color: labPrimary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  report['patient']!,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  report['test']!,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'view') {
                                viewReport(report);
                              } else if (value == 'delete') {
                                setState(() {
                                  reports.removeAt(index);
                                });
                              }
                            },
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: 'view',
                                child: Text('View Details'),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete Report'),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const Divider(height: 22),

                      _infoRow(
                        Icons.local_hospital,
                        'Laboratory',
                        report['lab']!,
                      ),
                      _infoRow(
                        Icons.calendar_today,
                        'Date',
                        report['date']!,
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isCompleted
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              report['status']!,
                              style: TextStyle(
                                color: isCompleted
                                    ? Colors.green
                                    : Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () => viewReport(report),
                            child: const Text('View Report'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String count, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: labPrimary, size: 25),
          const SizedBox(height: 8),
          Text(
            count,
            style: const TextStyle(
              fontSize: 20,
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
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Icon(icon, size: 18, color: labPrimary),
          const SizedBox(width: 9),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
