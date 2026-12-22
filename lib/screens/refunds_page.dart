
import 'package:flutter/material.dart';

const Color refundPrimaryColor = Color(0xFF087F8C);
const Color refundBackgroundColor = Color(0xFFF4F8FA);

class RefundsPage extends StatefulWidget {
  const RefundsPage({super.key});

  @override
  State<RefundsPage> createState() => _RefundsPageState();
}

class _RefundsPageState extends State<RefundsPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedFilter = 'All';

  final List<Map<String, dynamic>> refunds = [
    {
      'id': 'REF-1001',
      'patient': 'Rahul Sharma',
      'paymentId': 'PAY-2001',
      'amount': 1500.0,
      'date': '22 Dec 2026',
      'reason': 'Appointment cancelled',
      'method': 'UPI',
      'status': 'Pending',
    },
    {
      'id': 'REF-1002',
      'patient': 'Priya Verma',
      'paymentId': 'PAY-2002',
      'amount': 2000.0,
      'date': '21 Dec 2026',
      'reason': 'Duplicate payment',
      'method': 'Card',
      'status': 'Approved',
    },
    {
      'id': 'REF-1003',
      'patient': 'Amit Kumar',
      'paymentId': 'PAY-2003',
      'amount': 800.0,
      'date': '20 Dec 2026',
      'reason': 'Service not received',
      'method': 'Cash',
      'status': 'Rejected',
    },
    {
      'id': 'REF-1004',
      'patient': 'Neha Singh',
      'paymentId': 'PAY-2004',
      'amount': 1200.0,
      'date': '19 Dec 2026',
      'reason': 'Appointment rescheduled',
      'method': 'UPI',
      'status': 'Refunded',
    },
    {
      'id': 'REF-1005',
      'patient': 'Rohit Verma',
      'paymentId': 'PAY-2005',
      'amount': 1000.0,
      'date': '18 Dec 2026',
      'reason': 'Incorrect payment',
      'method': 'Card',
      'status': 'Pending',
    },
  ];

  List<Map<String, dynamic>> get filteredRefunds {
    final query = searchController.text.toLowerCase();

    return refunds.where((refund) {
      final matchesSearch =
          refund['patient'].toString().toLowerCase().contains(query) ||
              refund['id'].toString().toLowerCase().contains(query) ||
              refund['paymentId'].toString().toLowerCase().contains(query);

      final matchesFilter =
          selectedFilter == 'All' ||
              refund['status'] == selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  double get totalRefundAmount {
    return refunds.fold<double>(
      0,
          (sum, item) => sum + (item['amount'] as double),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pending = refunds.where((r) => r['status'] == 'Pending').length;
    final approved = refunds.where((r) => r['status'] == 'Approved').length;
    final refunded = refunds.where((r) => r['status'] == 'Refunded').length;

    return Scaffold(
      backgroundColor: refundBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Refunds Management',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: refundPrimaryColor,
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
                'Refund Overview',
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
                      refunds.length.toString(),
                      Icons.receipt_long,
                      refundPrimaryColor,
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
                  const SizedBox(width: 8),
                  Expanded(
                    child: _summaryCard(
                      'Approved',
                      approved.toString(),
                      Icons.check_circle_outline,
                      Colors.blue,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: _summaryCard(
                      'Refunded',
                      refunded.toString(),
                      Icons.check_circle,
                      Colors.green,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _summaryCard(
                      'Total Amount',
                      '₹${totalRefundAmount.toStringAsFixed(0)}',
                      Icons.currency_rupee,
                      Colors.purple,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'Refund Requests',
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
                  hintText: 'Search patient or refund ID...',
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
                children: [
                  'All',
                  'Pending',
                  'Approved',
                  'Rejected',
                  'Refunded',
                ].map((filter) {
                  final selected = selectedFilter == filter;

                  return ChoiceChip(
                    label: Text(filter),
                    selected: selected,
                    selectedColor: refundPrimaryColor,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : Colors.black87,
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

              const SizedBox(height: 16),

              if (filteredRefunds.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Text('No refund requests found.'),
                  ),
                )
              else
                ...filteredRefunds.map((refund) => _refundCard(refund)),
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
      child: const Row(
        children: [
          Icon(
            Icons.currency_exchange,
            color: refundPrimaryColor,
            size: 38,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Refund Management',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: refundPrimaryColor,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Review refund requests and track refund status.',
                  style: TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(
      String title,
      String value,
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
          const SizedBox(height: 9),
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
    );
  }

  Widget _refundCard(Map<String, dynamic> refund) {
    final status = refund['status'] as String;

    Color statusColor = Colors.orange;

    if (status == 'Approved') {
      statusColor = Colors.blue;
    } else if (status == 'Rejected') {
      statusColor = Colors.red;
    } else if (status == 'Refunded') {
      statusColor = Colors.green;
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
                  Icons.currency_exchange,
                  color: refundPrimaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      refund['patient'],
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      refund['id'],
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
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
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 25),

          _detailRow(
            Icons.currency_rupee,
            'Refund Amount',
            '₹${refund['amount'].toStringAsFixed(2)}',
          ),

          const SizedBox(height: 10),

          _detailRow(
            Icons.payment,
            'Payment ID',
            refund['paymentId'],
          ),

          const SizedBox(height: 10),

          _detailRow(
            Icons.calendar_today,
            'Request Date',
            refund['date'],
          ),

          const SizedBox(height: 10),

          _detailRow(
            Icons.info_outline,
            'Reason',
            refund['reason'],
          ),

          const SizedBox(height: 10),

          _detailRow(
            Icons.account_balance_wallet,
            'Payment Method',
            refund['method'],
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _showRefundDetails(refund),
                  icon: const Icon(Icons.visibility, size: 17),
                  label: const Text('Details'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: refundPrimaryColor,
                  ),
                ),
              ),
              if (status == 'Pending') ...[
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _updateStatus(refund, 'Approved'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Approve'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _updateStatus(refund, 'Rejected'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Reject'),
                  ),
                ),
              ],
            ],
          ),

          if (status == 'Approved')
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _updateStatus(refund, 'Refunded'),
                icon: const Icon(Icons.check_circle),
                label: const Text('Mark as Refunded'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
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
        Icon(icon, color: refundPrimaryColor, size: 18),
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

  void _updateStatus(
      Map<String, dynamic> refund,
      String newStatus,
      ) {
    setState(() {
      refund['status'] = newStatus;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Refund status updated to $newStatus'),
      ),
    );
  }

  void _showRefundDetails(Map<String, dynamic> refund) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Refund Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _dialogRow('Refund ID', refund['id'].toString()),
            _dialogRow('Patient', refund['patient'].toString()),
            _dialogRow('Payment ID', refund['paymentId'].toString()),
            _dialogRow(
              'Amount',
              '₹${refund['amount'].toStringAsFixed(2)}',
            ),
            _dialogRow('Date', refund['date'].toString()),
            _dialogRow('Reason', refund['reason'].toString()),
            _dialogRow('Method', refund['method'].toString()),
            _dialogRow('Status', refund['status'].toString()),
            const SizedBox(height: 10),
            const Text(
              'Demo only: status changes are local and do not '
                  'initiate an actual payment refund.',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'Close',
              style: TextStyle(color: refundPrimaryColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dialogRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 95,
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

