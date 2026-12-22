
import 'package:flutter/material.dart';

const Color insurancePrimary = Color(0xFF087F8C);
const Color insuranceBackground = Color(0xFFF4F8FA);

class InsuranceManagementPage extends StatefulWidget {
  const InsuranceManagementPage({super.key});

  @override
  State<InsuranceManagementPage> createState() =>
      _InsuranceManagementPageState();
}

class _InsuranceManagementPageState
    extends State<InsuranceManagementPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedFilter = 'All';

  final List<Map<String, dynamic>> insuranceList = [
    {
      'patient': 'Rahul Sharma',
      'id': 'INS-1001',
      'provider': 'Star Health Insurance',
      'policy': 'SH-2025-45678',
      'coverage': 500000.0,
      'used': 125000.0,
      'expiry': '25 Dec 2027',
      'status': 'Active',
      'claim': 'Approved',
      'phone': '9876543210',
    },
    {
      'patient': 'Priya Verma',
      'id': 'INS-1002',
      'provider': 'HDFC ERGO',
      'policy': 'HD-2025-98765',
      'coverage': 300000.0,
      'used': 50000.0,
      'expiry': '15 Mar 2027',
      'status': 'Active',
      'claim': 'Pending',
      'phone': '9876543211',
    },
    {
      'patient': 'Amit Kumar',
      'id': 'INS-1003',
      'provider': 'ICICI Lombard',
      'policy': 'IC-2024-12345',
      'coverage': 200000.0,
      'used': 200000.0,
      'expiry': '10 Jan 2026',
      'status': 'Expired',
      'claim': 'Rejected',
      'phone': '9876543212',
    },
    {
      'patient': 'Neha Singh',
      'id': 'INS-1004',
      'provider': 'Care Health',
      'policy': 'CH-2025-78901',
      'coverage': 700000.0,
      'used': 100000.0,
      'expiry': '30 Aug 2027',
      'status': 'Active',
      'claim': 'Pending',
      'phone': '9876543213',
    },
  ];

  List<Map<String, dynamic>> get filteredInsurance {
    final query = searchController.text.toLowerCase();

    return insuranceList.where((item) {
      final matchesSearch =
          item['patient'].toString().toLowerCase().contains(query) ||
              item['provider'].toString().toLowerCase().contains(query) ||
              item['policy'].toString().toLowerCase().contains(query);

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

  Color statusColor(String status) {
    switch (status) {
      case 'Active':
      case 'Approved':
        return Colors.green;
      case 'Pending':
        return Colors.orange;
      case 'Rejected':
      case 'Expired':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  void showInsuranceDetails(Map<String, dynamic> item) {
    final coverage = item['coverage'] as double;
    final used = item['used'] as double;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Insurance Details'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              detailRow('Patient', item['patient']),
              detailRow('Insurance ID', item['id']),
              detailRow('Provider', item['provider']),
              detailRow('Policy Number', item['policy']),
              detailRow('Coverage', '₹${coverage.toStringAsFixed(0)}'),
              detailRow('Amount Used', '₹${used.toStringAsFixed(0)}'),
              detailRow(
                'Remaining',
                '₹${(coverage - used).toStringAsFixed(0)}',
              ),
              detailRow('Expiry Date', item['expiry']),
              detailRow('Insurance Status', item['status']),
              detailRow('Claim Status', item['claim']),
              detailRow('Phone', item['phone']),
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
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showAddInsuranceDialog() {
    final patientController = TextEditingController();
    final providerController = TextEditingController();
    final policyController = TextEditingController();
    final coverageController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Insurance'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildInput(patientController, 'Patient Name'),
              buildInput(providerController, 'Insurance Provider'),
              buildInput(policyController, 'Policy Number'),
              buildInput(
                coverageController,
                'Coverage Amount',
                keyboardType: TextInputType.number,
              ),
              buildInput(
                phoneController,
                'Phone Number',
                keyboardType: TextInputType.phone,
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
              backgroundColor: insurancePrimary,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final coverage =
              double.tryParse(coverageController.text.trim());

              if (patientController.text.trim().isEmpty ||
                  providerController.text.trim().isEmpty ||
                  policyController.text.trim().isEmpty ||
                  coverage == null ||
                  coverage <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please enter valid insurance details'),
                  ),
                );
                return;
              }

              setState(() {
                insuranceList.insert(0, {
                  'patient': patientController.text.trim(),
                  'id': 'INS-${1000 + insuranceList.length + 1}',
                  'provider': providerController.text.trim(),
                  'policy': policyController.text.trim(),
                  'coverage': coverage,
                  'used': 0.0,
                  'expiry': 'Not specified',
                  'status': 'Active',
                  'claim': 'Pending',
                  'phone': phoneController.text.trim(),
                });
              });

              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Insurance added successfully'),
                ),
              );
            },
            child: const Text('Save Insurance'),
          ),
        ],
      ),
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
          borderRadius: BorderRadius.circular(14),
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
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget insuranceCard(Map<String, dynamic> item) {
    final coverage = item['coverage'] as double;
    final used = item['used'] as double;
    final remaining = (coverage - used).clamp(0, coverage).toDouble();
    final progress = coverage > 0 ? used / coverage : 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: insurancePrimary.withOpacity(0.1),
                child: const Icon(
                  Icons.health_and_safety,
                  color: insurancePrimary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['patient'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      item['provider'],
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
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: statusColor(item['status']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item['status'],
                  style: TextStyle(
                    color: statusColor(item['status']),
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          Text(
            'Policy: ${item['policy']}',
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Coverage Used',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 7),
          LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: 7,
            backgroundColor: Colors.grey.shade200,
            color: insurancePrimary,
            borderRadius: BorderRadius.circular(10),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: amountInfo('Total Coverage', coverage),
              ),
              Expanded(
                child: amountInfo('Remaining', remaining),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.calendar_month,
                size: 16,
                color: Colors.grey,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  'Expiry: ${item['expiry']}',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => showInsuranceDetails(item),
                child: const Text(
                  'View Details',
                  style: TextStyle(color: insurancePrimary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget amountInfo(String title, double amount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(color: Colors.grey, fontSize: 11),
        ),
        const SizedBox(height: 4),
        Text(
          '₹${amount.toStringAsFixed(0)}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeCount =
        insuranceList.where((e) => e['status'] == 'Active').length;
    final expiredCount =
        insuranceList.where((e) => e['status'] == 'Expired').length;
    final pendingClaims =
        insuranceList.where((e) => e['claim'] == 'Pending').length;

    return Scaffold(
      backgroundColor: insuranceBackground,
      appBar: AppBar(
        title: const Text(
          'Insurance Management',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: insurancePrimary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: showAddInsuranceDialog,
        backgroundColor: insurancePrimary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Insurance'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  summaryCard(
                    'Total Policies',
                    '${insuranceList.length}',
                    Icons.folder_copy,
                    insurancePrimary,
                  ),
                  const SizedBox(width: 9),
                  summaryCard(
                    'Active',
                    '$activeCount',
                    Icons.verified,
                    Colors.green,
                  ),
                  const SizedBox(width: 9),
                  summaryCard(
                    'Expired',
                    '$expiredCount',
                    Icons.warning,
                    Colors.red,
                  ),
                  const SizedBox(width: 9),
                  summaryCard(
                    'Pending Claims',
                    '$pendingClaims',
                    Icons.pending_actions,
                    Colors.orange,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: TextField(
                controller: searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search patient, provider or policy...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                children: ['All', 'Active', 'Expired'].map((filter) {
                  final selected = selectedFilter == filter;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: selected,
                      selectedColor: insurancePrimary,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : Colors.black87,
                      ),
                      onSelected: (_) {
                        setState(() => selectedFilter = filter);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: filteredInsurance.isEmpty
                  ? const Center(
                child: Text('No insurance records found'),
              )
                  : ListView.builder(
                padding: const EdgeInsets.fromLTRB(14, 5, 14, 85),
                itemCount: filteredInsurance.length,
                itemBuilder: (context, index) {
                  return insuranceCard(filteredInsurance[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

