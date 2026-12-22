
import 'package:flutter/material.dart';

const Color paymentPrimary = Color(0xFF087F8C);
const Color paymentBackground = Color(0xFFF4F8FA);

class OnlinePaymentsPage extends StatefulWidget {
  const OnlinePaymentsPage({super.key});

  @override
  State<OnlinePaymentsPage> createState() => _OnlinePaymentsPageState();
}

class _OnlinePaymentsPageState extends State<OnlinePaymentsPage> {
  final TextEditingController patientController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController transactionController =
  TextEditingController();

  String paymentMethod = 'UPI';
  String paymentStatus = 'Successful';

  final List<Map<String, String>> payments = [
    {
      'patient': 'Rahul Sharma',
      'amount': '1500',
      'method': 'UPI',
      'transaction': 'TXN10001',
      'status': 'Successful',
      'date': '22 Dec 2026',
    },
    {
      'patient': 'Priya Verma',
      'amount': '2500',
      'method': 'Credit Card',
      'transaction': 'TXN10002',
      'status': 'Pending',
      'date': '22 Dec 2026',
    },
    {
      'patient': 'Amit Kumar',
      'amount': '1000',
      'method': 'Net Banking',
      'transaction': 'TXN10003',
      'status': 'Failed',
      'date': '21 Dec 2026',
    },
  ];

  @override
  void dispose() {
    patientController.dispose();
    amountController.dispose();
    transactionController.dispose();
    super.dispose();
  }

  double get totalAmount {
    return payments.fold(0, (sum, item) {
      if (item['status'] == 'Successful') {
        return sum + (double.tryParse(item['amount'] ?? '0') ?? 0);
      }
      return sum;
    });
  }

  int get successfulPayments =>
      payments.where((p) => p['status'] == 'Successful').length;

  int get pendingPayments =>
      payments.where((p) => p['status'] == 'Pending').length;

  void addPayment() {
    if (patientController.text.trim().isEmpty ||
        amountController.text.trim().isEmpty ||
        transactionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all payment details'),
        ),
      );
      return;
    }

    final amount = double.tryParse(amountController.text.trim());

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid amount')),
      );
      return;
    }

    setState(() {
      payments.insert(0, {
        'patient': patientController.text.trim(),
        'amount': amount.toStringAsFixed(0),
        'method': paymentMethod,
        'transaction': transactionController.text.trim(),
        'status': paymentStatus,
        'date': '22 Dec 2026',
      });
    });

    patientController.clear();
    amountController.clear();
    transactionController.clear();

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Payment record added successfully'),
        backgroundColor: paymentPrimary,
      ),
    );
  }

  void showAddPaymentDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text(
                'Add Payment',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    inputField(
                      patientController,
                      'Patient Name',
                      Icons.person_outline,
                    ),
                    const SizedBox(height: 12),
                    inputField(
                      amountController,
                      'Amount (₹)',
                      Icons.currency_rupee,
                      number: true,
                    ),
                    const SizedBox(height: 12),
                    inputField(
                      transactionController,
                      'Transaction ID',
                      Icons.receipt_long_outlined,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: paymentMethod,
                      decoration: const InputDecoration(
                        labelText: 'Payment Method',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        'UPI',
                        'Credit Card',
                        'Debit Card',
                        'Net Banking',
                        'Cash',
                      ].map((method) {
                        return DropdownMenuItem(
                          value: method,
                          child: Text(method),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          paymentMethod = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: paymentStatus,
                      decoration: const InputDecoration(
                        labelText: 'Payment Status',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        'Successful',
                        'Pending',
                        'Failed',
                      ].map((status) {
                        return DropdownMenuItem(
                          value: status,
                          child: Text(status),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          paymentStatus = value!;
                        });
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
                  onPressed: addPayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: paymentPrimary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Save Payment'),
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
      String label,
      IconData icon, {
        bool number = false,
      }) {
    return TextField(
      controller: controller,
      keyboardType:
      number ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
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
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 23),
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
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Successful':
        return Colors.green;
      case 'Pending':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  Widget paymentCard(Map<String, String> payment, int index) {
    final status = payment['status'] ?? 'Pending';
    final color = statusColor(status);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: paymentPrimary.withValues(alpha: 0.1),
                child: const Icon(
                  Icons.currency_rupee,
                  color: paymentPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      payment['patient'] ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      payment['date'] ?? '',
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '₹${payment['amount']}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: paymentPrimary,
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          Row(
            children: [
              const Icon(
                Icons.payment,
                size: 16,
                color: Colors.grey,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  payment['method'] ?? '',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Transaction: ${payment['transaction']}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  setState(() {
                    if (value == 'Delete') {
                      payments.removeAt(index);
                    } else {
                      payments[index]['status'] = value;
                    }
                  });
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'Successful',
                    child: Text('Mark Successful'),
                  ),
                  const PopupMenuItem(
                    value: 'Pending',
                    child: Text('Mark Pending'),
                  ),
                  const PopupMenuItem(
                    value: 'Failed',
                    child: Text('Mark Failed'),
                  ),
                  const PopupMenuItem(
                    value: 'Delete',
                    child: Text('Delete Payment'),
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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: paymentBackground,
      appBar: AppBar(
        title: const Text(
          'Online Payments',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: paymentPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: showAddPaymentDialog,
        backgroundColor: paymentPrimary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Payment'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Payment Overview',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                summaryCard(
                  'Collected',
                  '₹${totalAmount.toStringAsFixed(0)}',
                  Icons.account_balance_wallet,
                  Colors.green,
                ),
                const SizedBox(width: 10),
                summaryCard(
                  'Successful',
                  '$successfulPayments',
                  Icons.check_circle_outline,
                  paymentPrimary,
                ),
                const SizedBox(width: 10),
                summaryCard(
                  'Pending',
                  '$pendingPayments',
                  Icons.pending_actions,
                  Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Payment History',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${payments.length} Records',
                  style: const TextStyle(
                    color: paymentPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            if (payments.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('No payment records found'),
                ),
              )
            else
              ...List.generate(
                payments.length,
                    (index) => paymentCard(payments[index], index),
              ),
            const SizedBox(height: 75),
          ],
        ),
      ),
    );
  }
}

