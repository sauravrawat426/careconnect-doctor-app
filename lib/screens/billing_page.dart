
import 'package:flutter/material.dart';

class BillingPage extends StatefulWidget {
  const BillingPage({super.key});

  @override
  State<BillingPage> createState() => _BillingPageState();
}

class _BillingPageState extends State<BillingPage> {
  static const Color primaryColor = Color(0xFF087F8C);
  static const Color backgroundColor = Color(0xFFF4F8FA);

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> bills = [
    {
      'id': 'INV001',
      'patient': 'Rahul Sharma',
      'service': 'General Consultation',
      'amount': 800.0,
      'date': '22 Dec 2026',
      'status': 'Paid',
    },
    {
      'id': 'INV002',
      'patient': 'Priya Singh',
      'service': 'Blood Test',
      'amount': 1500.0,
      'date': '22 Dec 2026',
      'status': 'Pending',
    },
    {
      'id': 'INV003',
      'patient': 'Amit Kumar',
      'service': 'Specialist Consultation',
      'amount': 1200.0,
      'date': '21 Dec 2026',
      'status': 'Paid',
    },
    {
      'id': 'INV004',
      'patient': 'Neha Verma',
      'service': 'Medical Checkup',
      'amount': 2000.0,
      'date': '20 Dec 2026',
      'status': 'Pending',
    },
  ];

  List<Map<String, dynamic>> get filteredBills {
    final query = searchController.text.toLowerCase();

    return bills.where((bill) {
      return bill['patient'].toString().toLowerCase().contains(query) ||
          bill['id'].toString().toLowerCase().contains(query) ||
          bill['service'].toString().toLowerCase().contains(query);
    }).toList();
  }

  double get totalRevenue {
    return bills
        .where((bill) => bill['status'] == 'Paid')
        .fold(0.0, (sum, bill) => sum + bill['amount']);
  }

  double get pendingAmount {
    return bills
        .where((bill) => bill['status'] == 'Pending')
        .fold(0.0, (sum, bill) => sum + bill['amount']);
  }

  void createBill() {
    final patientController = TextEditingController();
    final serviceController = TextEditingController();
    final amountController = TextEditingController();

    String status = 'Pending';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Create New Bill'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    inputField(patientController, 'Patient Name'),
                    inputField(serviceController, 'Service Name'),
                    inputField(
                      amountController,
                      'Amount (₹)',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      initialValue: status,
                      decoration: const InputDecoration(
                        labelText: 'Payment Status',
                        border: OutlineInputBorder(),
                      ),
                      items: ['Pending', 'Paid']
                          .map(
                            (item) => DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        ),
                      )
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
                    final amount =
                    double.tryParse(amountController.text.trim());

                    if (patientController.text.trim().isEmpty ||
                        serviceController.text.trim().isEmpty ||
                        amount == null ||
                        amount <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Enter valid bill details'),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      bills.insert(0, {
                        'id': 'INV${(bills.length + 1).toString().padLeft(3, '0')}',
                        'patient': patientController.text.trim(),
                        'service': serviceController.text.trim(),
                        'amount': amount,
                        'date': '22 Dec 2026',
                        'status': status,
                      });
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Create Bill'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget inputField(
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
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  void showBillDetails(Map<String, dynamic> bill) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bill Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            detailRow('Invoice ID', bill['id'].toString()),
            detailRow('Patient', bill['patient'].toString()),
            detailRow('Service', bill['service'].toString()),
            detailRow(
              'Amount',
              '₹${(bill['amount'] as num).toStringAsFixed(2)}',
            ),
            detailRow('Date', bill['date'].toString()),
            detailRow('Status', bill['status'].toString()),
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

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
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
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  void markAsPaid(int index) {
    final bill = filteredBills[index];
    final actualIndex = bills.indexOf(bill);

    setState(() {
      bills[actualIndex]['status'] = 'Paid';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Payment marked as Paid')),
    );
  }

  void deleteBill(int index) {
    final bill = filteredBills[index];
    final actualIndex = bills.indexOf(bill);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Bill?'),
        content: const Text('Are you sure you want to delete this bill?'),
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
                bills.removeAt(actualIndex);
              });
              Navigator.pop(dialogContext);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Widget statCard(
      String title,
      String amount,
      IconData icon,
      Color color,
      ) {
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
              amount,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget billCard(Map<String, dynamic> bill, int index) {
    final isPaid = bill['status'] == 'Paid';
    final statusColor = isPaid ? Colors.green : Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFFE0F2F1),
                child: Icon(Icons.receipt_long, color: primaryColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bill['patient'],
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      bill['id'],
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '₹${(bill['amount'] as num).toStringAsFixed(0)}',
                style: const TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          Row(
            children: [
              const Icon(Icons.medical_services_outlined,
                  size: 17, color: Colors.grey),
              const SizedBox(width: 7),
              Expanded(child: Text(bill['service'])),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.calendar_today,
                  size: 16, color: Colors.grey),
              const SizedBox(width: 7),
              Text(bill['date']),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  bill['status'],
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => showBillDetails(bill),
                  child: const Text('View Bill'),
                ),
              ),
              const SizedBox(width: 8),
              if (!isPaid)
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => markAsPaid(index),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Mark Paid'),
                  ),
                ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'delete') {
                    deleteBill(index);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete Bill'),
                  ),
                ],
              ),
            ],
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
    final paidCount = bills.where((e) => e['status'] == 'Paid').length;
    final pendingCount =
        bills.where((e) => e['status'] == 'Pending').length;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Billing Management'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Billing Dashboard',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Manage patient bills and payments.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                statCard(
                  'Revenue',
                  '₹${totalRevenue.toStringAsFixed(0)}',
                  Icons.account_balance_wallet,
                  Colors.green,
                ),
                const SizedBox(width: 10),
                statCard(
                  'Pending',
                  '₹${pendingAmount.toStringAsFixed(0)}',
                  Icons.pending_actions,
                  Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                statCard(
                  'Paid Bills',
                  '$paidCount',
                  Icons.check_circle,
                  Colors.green,
                ),
                const SizedBox(width: 10),
                statCard(
                  'Pending Bills',
                  '$pendingCount',
                  Icons.receipt_long,
                  Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 22),
            TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search patient, invoice or service...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Billing Records',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: createBill,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Create Bill'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (filteredBills.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text('No bills found'),
                ),
              )
            else
              ...filteredBills.asMap().entries.map(
                    (entry) => billCard(entry.value, entry.key),
              ),
          ],
        ),
      ),
    );
  }
}

