
import 'package:flutter/material.dart';

const Color historyPrimaryColor = Color(0xFF087F8C);
const Color historyBackgroundColor = Color(0xFFF4F8FA);

class PrescriptionHistoryPage extends StatefulWidget {
  const PrescriptionHistoryPage({super.key});

  @override
  State<PrescriptionHistoryPage> createState() =>
      _PrescriptionHistoryPageState();
}

class _PrescriptionHistoryPageState
    extends State<PrescriptionHistoryPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedFilter = 'All';

  final List<Map<String, dynamic>> prescriptions = [
    {
      'id': 'RX-1001',
      'patient': 'Rahul Sharma',
      'age': '32 Years',
      'date': '22 Dec 2026',
      'doctor': 'Dr. Amit Kumar',
      'diagnosis': 'Common Cold',
      'medicine': 'Paracetamol 500mg',
      'status': 'Active',
      'color': Colors.green,
    },
    {
      'id': 'RX-1002',
      'patient': 'Priya Verma',
      'age': '27 Years',
      'date': '20 Dec 2026',
      'doctor': 'Dr. Amit Kumar',
      'diagnosis': 'Fever',
      'medicine': 'As prescribed',
      'status': 'Completed',
      'color': Colors.blue,
    },
    {
      'id': 'RX-1003',
      'patient': 'Amit Kumar',
      'age': '45 Years',
      'date': '18 Dec 2026',
      'doctor': 'Dr. Amit Kumar',
      'diagnosis': 'Headache',
      'medicine': 'As prescribed',
      'status': 'Active',
      'color': Colors.green,
    },
    {
      'id': 'RX-1004',
      'patient': 'Neha Singh',
      'age': '35 Years',
      'date': '15 Dec 2026',
      'doctor': 'Dr. Amit Kumar',
      'diagnosis': 'Stomach Pain',
      'medicine': 'As prescribed',
      'status': 'Completed',
      'color': Colors.blue,
    },
  ];

  List<Map<String, dynamic>> get filteredPrescriptions {
    return prescriptions.where((item) {
      final query = searchController.text.toLowerCase();

      final matchesSearch =
          item['patient'].toString().toLowerCase().contains(query) ||
              item['id'].toString().toLowerCase().contains(query) ||
              item['diagnosis'].toString().toLowerCase().contains(query);

      final matchesFilter = selectedFilter == 'All' ||
          item['status'] == selectedFilter;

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
    final activeCount = prescriptions
        .where((item) => item['status'] == 'Active')
        .length;

    final completedCount = prescriptions
        .where((item) => item['status'] == 'Completed')
        .length;

    return Scaffold(
      backgroundColor: historyBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Prescription History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: historyPrimaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Prescription Overview',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF263238),
                ),
              ),
              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: _summaryCard(
                      'Total',
                      prescriptions.length.toString(),
                      Icons.receipt_long,
                      historyPrimaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _summaryCard(
                      'Active',
                      activeCount.toString(),
                      Icons.check_circle_outline,
                      Colors.green,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _summaryCard(
                      'Completed',
                      completedCount.toString(),
                      Icons.task_alt,
                      Colors.blue,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                'All Prescriptions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: searchController,
                onChanged: (value) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search patient, ID or diagnosis...',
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

              Wrap(
                spacing: 8,
                children: ['All', 'Active', 'Completed'].map((filter) {
                  final isSelected = selectedFilter == filter;

                  return ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    selectedColor: historyPrimaryColor,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w600,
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

              if (filteredPrescriptions.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(30),
                  child: Center(
                    child: Text(
                      'No prescriptions found.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                )
              else
                ...filteredPrescriptions.map(
                      (item) => _prescriptionCard(item),
                ),
            ],
          ),
        ),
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
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
          ),
        ],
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

  Widget _prescriptionCard(Map<String, dynamic> item) {
    final Color statusColor = item['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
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
              CircleAvatar(
                backgroundColor: historyPrimaryColor.withOpacity(0.1),
                child: const Icon(
                  Icons.description,
                  color: historyPrimaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['patient'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${item['id']}  •  ${item['age']}',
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
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item['status'],
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 25),

          _detailRow(Icons.calendar_today, 'Date', item['date']),
          const SizedBox(height: 10),
          _detailRow(Icons.medical_services, 'Diagnosis', item['diagnosis']),
          const SizedBox(height: 10),
          _detailRow(Icons.medication, 'Medicine', item['medicine']),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _showPrescriptionDetails(item),
              icon: const Icon(Icons.visibility),
              label: const Text('View Prescription Details'),
              style: OutlinedButton.styleFrom(
                foregroundColor: historyPrimaryColor,
                side: const BorderSide(color: historyPrimaryColor),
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

  Widget _detailRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: historyPrimaryColor, size: 18),
        const SizedBox(width: 10),
        Text(
          '$title: ',
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 13,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  void _showPrescriptionDetails(Map<String, dynamic> item) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('Prescription Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _dialogRow('Prescription ID', item['id']),
              _dialogRow('Patient', item['patient']),
              _dialogRow('Age', item['age']),
              _dialogRow('Date', item['date']),
              _dialogRow('Doctor', item['doctor']),
              _dialogRow('Diagnosis', item['diagnosis']),
              _dialogRow('Medicine', item['medicine']),
              _dialogRow('Status', item['status']),
              const SizedBox(height: 10),
              const Text(
                'Demo data only. Verify actual prescriptions '
                    'with the treating doctor.',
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
                style: TextStyle(color: historyPrimaryColor),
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
            width: 105,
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
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

