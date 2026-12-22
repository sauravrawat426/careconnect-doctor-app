
import 'package:flutter/material.dart';

const Color diagnosticPrimaryColor = Color(0xFF087F8C);
const Color diagnosticBackgroundColor = Color(0xFFF4F8FA);

class DiagnosticTestsPage extends StatefulWidget {
  const DiagnosticTestsPage({super.key});

  @override
  State<DiagnosticTestsPage> createState() =>
      _DiagnosticTestsPageState();
}

class _DiagnosticTestsPageState extends State<DiagnosticTestsPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedFilter = 'All';

  final List<Map<String, String>> tests = [
    {
      'id': 'TEST-1001',
      'patient': 'Rahul Sharma',
      'test': 'Complete Blood Count (CBC)',
      'date': '22 Dec 2026',
      'doctor': 'Dr. Amit Kumar',
      'category': 'Blood Test',
      'status': 'Completed',
      'result': 'Normal',
      'lab': 'City Diagnostic Lab',
    },
    {
      'id': 'TEST-1002',
      'patient': 'Priya Verma',
      'test': 'Blood Sugar Test',
      'date': '21 Dec 2026',
      'doctor': 'Dr. Amit Kumar',
      'category': 'Diabetes Test',
      'status': 'Pending',
      'result': 'Awaiting report',
      'lab': 'Health Care Lab',
    },
    {
      'id': 'TEST-1003',
      'patient': 'Amit Kumar',
      'test': 'Lipid Profile',
      'date': '20 Dec 2026',
      'doctor': 'Dr. Amit Kumar',
      'category': 'Blood Test',
      'status': 'In Progress',
      'result': 'Processing',
      'lab': 'City Diagnostic Lab',
    },
    {
      'id': 'TEST-1004',
      'patient': 'Neha Singh',
      'test': 'X-Ray Chest',
      'date': '18 Dec 2026',
      'doctor': 'Dr. Amit Kumar',
      'category': 'Imaging',
      'status': 'Completed',
      'result': 'Report available',
      'lab': 'Metro Imaging Centre',
    },
    {
      'id': 'TEST-1005',
      'patient': 'Rohit Verma',
      'test': 'Thyroid Profile',
      'date': '17 Dec 2026',
      'doctor': 'Dr. Amit Kumar',
      'category': 'Hormone Test',
      'status': 'Pending',
      'result': 'Awaiting report',
      'lab': 'Health Care Lab',
    },
  ];

  List<Map<String, String>> get filteredTests {
    final query = searchController.text.toLowerCase();

    return tests.where((test) {
      final matchesSearch =
          test['patient']!.toLowerCase().contains(query) ||
              test['id']!.toLowerCase().contains(query) ||
              test['test']!.toLowerCase().contains(query);

      final matchesFilter =
          selectedFilter == 'All' ||
              test['status'] == selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final completed =
        tests.where((t) => t['status'] == 'Completed').length;
    final pending =
        tests.where((t) => t['status'] == 'Pending').length;
    final progress =
        tests.where((t) => t['status'] == 'In Progress').length;

    return Scaffold(
      backgroundColor: diagnosticBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Diagnostic Tests',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: diagnosticPrimaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _overviewBanner(),

              const SizedBox(height: 22),

              const Text(
                'Test Overview',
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
                      'Total',
                      tests.length.toString(),
                      Icons.biotech,
                      diagnosticPrimaryColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _summaryCard(
                      'Completed',
                      completed.toString(),
                      Icons.check_circle,
                      Colors.green,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _summaryCard(
                      'Pending',
                      pending.toString(),
                      Icons.pending_actions,
                      Colors.orange,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              _summaryCard(
                'In Progress',
                progress.toString(),
                Icons.hourglass_top,
                Colors.blue,
              ),

              const SizedBox(height: 24),

              const Text(
                'Diagnostic Test Records',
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
                  hintText: 'Search patient, test or ID...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 14),

              Wrap(
                spacing: 8,
                children: ['All', 'Pending', 'In Progress', 'Completed']
                    .map((filter) {
                  final isSelected = selectedFilter == filter;

                  return ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    selectedColor: diagnosticPrimaryColor,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontSize: 12,
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 15),

              if (filteredTests.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(25),
                    child: Text('No diagnostic tests found.'),
                  ),
                )
              else
                ...filteredTests.map((test) => _testCard(test)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _overviewBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F2F1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.biotech,
                color: diagnosticPrimaryColor,
                size: 30,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Diagnostic Test Management',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: diagnosticPrimaryColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            'Manage patient diagnostic tests, track test status '
                'and review available reports.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.black87,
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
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
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _testCard(Map<String, String> test) {
    final status = test['status']!;

    Color statusColor = Colors.orange;
    if (status == 'Completed') {
      statusColor = Colors.green;
    } else if (status == 'In Progress') {
      statusColor = Colors.blue;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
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
                  Icons.science,
                  color: diagnosticPrimaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      test['test']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${test['id']} • ${test['patient']}',
                      style: const TextStyle(
                        fontSize: 11,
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
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 25),

          _detailRow(
            Icons.calendar_today,
            'Test Date',
            test['date']!,
          ),

          const SizedBox(height: 10),

          _detailRow(
            Icons.category,
            'Category',
            test['category']!,
          ),

          const SizedBox(height: 10),

          _detailRow(
            Icons.person,
            'Doctor',
            test['doctor']!,
          ),

          const SizedBox(height: 10),

          _detailRow(
            Icons.science_outlined,
            'Result',
            test['result']!,
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _showTestDetails(test),
              icon: const Icon(Icons.visibility),
              label: const Text('View Test Details'),
              style: OutlinedButton.styleFrom(
                foregroundColor: diagnosticPrimaryColor,
                side: const BorderSide(
                  color: diagnosticPrimaryColor,
                ),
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

  Widget _detailRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Row(
      children: [
        Icon(icon, color: diagnosticPrimaryColor, size: 18),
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
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  void _showTestDetails(Map<String, String> test) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('Diagnostic Test Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _dialogRow('Test ID', test['id']!),
              _dialogRow('Patient', test['patient']!),
              _dialogRow('Test Name', test['test']!),
              _dialogRow('Date', test['date']!),
              _dialogRow('Category', test['category']!),
              _dialogRow('Doctor', test['doctor']!),
              _dialogRow('Laboratory', test['lab']!),
              _dialogRow('Status', test['status']!),
              _dialogRow('Result', test['result']!),
              const SizedBox(height: 10),
              const Text(
                'Demo data only. Confirm diagnostic results '
                    'from the verified laboratory report.',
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
                style: TextStyle(color: diagnosticPrimaryColor),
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
            width: 85,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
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

