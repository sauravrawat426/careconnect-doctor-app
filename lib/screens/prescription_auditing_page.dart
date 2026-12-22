
import 'package:flutter/material.dart';

class PrescriptionAuditingPage extends StatefulWidget {
  const PrescriptionAuditingPage({super.key});

  @override
  State<PrescriptionAuditingPage> createState() =>
      _PrescriptionAuditingPageState();
}

class _PrescriptionAuditingPageState
    extends State<PrescriptionAuditingPage> {
  static const Color primaryColor = Color(0xFF087F8C);

  final TextEditingController searchController = TextEditingController();

  String selectedFilter = 'All';

  final List<Map<String, dynamic>> prescriptions = [
    {
      'patient': 'Rahul Sharma',
      'doctor': 'Dr. Amit Verma',
      'medicine': 'Paracetamol 500mg',
      'date': '22 Dec 2026',
      'status': 'Pending',
      'id': 'RX001',
    },
    {
      'patient': 'Priya Singh',
      'doctor': 'Dr. Neha Gupta',
      'medicine': 'Vitamin D3',
      'date': '22 Dec 2026',
      'status': 'Approved',
      'id': 'RX002',
    },
    {
      'patient': 'Amit Kumar',
      'doctor': 'Dr. Raj Sharma',
      'medicine': 'Amoxicillin 500mg',
      'date': '21 Dec 2026',
      'status': 'Rejected',
      'id': 'RX003',
    },
    {
      'patient': 'Neha Verma',
      'doctor': 'Dr. Amit Verma',
      'medicine': 'Cetirizine 10mg',
      'date': '21 Dec 2026',
      'status': 'Pending',
      'id': 'RX004',
    },
  ];

  List<Map<String, dynamic>> get filteredPrescriptions {
    return prescriptions.where((item) {
      final matchesFilter = selectedFilter == 'All' ||
          item['status'] == selectedFilter;

      final query = searchController.text.toLowerCase();
      final matchesSearch =
          item['patient'].toString().toLowerCase().contains(query) ||
              item['medicine'].toString().toLowerCase().contains(query) ||
              item['id'].toString().toLowerCase().contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  void updateStatus(int index, String status) {
    setState(() {
      prescriptions[index]['status'] = status;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Prescription $status')),
    );
  }

  void showAuditDetails(Map<String, dynamic> item, int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Prescription Audit Details',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 18),
              detailRow('Prescription ID', item['id']),
              detailRow('Patient Name', item['patient']),
              detailRow('Doctor Name', item['doctor']),
              detailRow('Medicine', item['medicine']),
              detailRow('Date', item['date']),
              detailRow('Current Status', item['status']),
              const SizedBox(height: 20),
              const Text(
                'Audit Checklist',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 10),
              const Text('✓ Patient information available'),
              const Text('✓ Prescription details entered'),
              const Text('! Doctor review required'),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        updateStatus(index, 'Rejected');
                      },
                      child: const Text('Reject'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        updateStatus(index, 'Approved');
                      },
                      child: const Text('Approve'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
            ],
          ),
        );
      },
    );
  }

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.grey)),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget statCard(String title, int count, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 10),
            Text(
              '$count',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget prescriptionCard(Map<String, dynamic> item) {
    final index = prescriptions.indexOf(item);
    final status = item['status'];

    Color statusColor = status == 'Approved'
        ? Colors.green
        : status == 'Rejected'
        ? Colors.red
        : Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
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
              CircleAvatar(
                backgroundColor: primaryColor.withOpacity(0.1),
                child: const Icon(Icons.medication, color: primaryColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['patient'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      item['id'],
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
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
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          Text('Medicine: ${item['medicine']}'),
          const SizedBox(height: 7),
          Text('Doctor: ${item['doctor']}'),
          const SizedBox(height: 7),
          Text('Date: ${item['date']}'),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => showAuditDetails(item, index),
              icon: const Icon(Icons.fact_check),
              label: const Text('View Audit Details'),
              style: OutlinedButton.styleFrom(
                foregroundColor: primaryColor,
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
    final pending =
        prescriptions.where((e) => e['status'] == 'Pending').length;
    final approved =
        prescriptions.where((e) => e['status'] == 'Approved').length;
    final rejected =
        prescriptions.where((e) => e['status'] == 'Rejected').length;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FA),
      appBar: AppBar(
        title: const Text('Prescription Auditing'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Prescription Audit Dashboard',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            const Text(
              'Review and manage prescription approvals.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                statCard('Pending', pending, Icons.pending_actions, Colors.orange),
                const SizedBox(width: 10),
                statCard('Approved', approved, Icons.check_circle, Colors.green),
                const SizedBox(width: 10),
                statCard('Rejected', rejected, Icons.cancel, Colors.red),
              ],
            ),
            const SizedBox(height: 22),
            TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search patient, medicine or ID...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 15),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['All', 'Pending', 'Approved', 'Rejected'].map((filter) {
                  final selected = selectedFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: selected,
                      selectedColor: primaryColor.withOpacity(0.2),
                      onSelected: (_) {
                        setState(() => selectedFilter = filter);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Prescription Records',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (filteredPrescriptions.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('No prescriptions found'),
                ),
              )
            else
              ...filteredPrescriptions.map(prescriptionCard),
          ],
        ),
      ),
    );
  }
}

