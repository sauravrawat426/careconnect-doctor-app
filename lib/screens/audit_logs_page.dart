
import 'package:flutter/material.dart';

const Color auditPrimary = Color(0xFF087F8C);
const Color auditBackground = Color(0xFFF4F8FA);

class AuditLogsPage extends StatefulWidget {
  const AuditLogsPage({super.key});

  @override
  State<AuditLogsPage> createState() => _AuditLogsPageState();
}

class _AuditLogsPageState extends State<AuditLogsPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedFilter = 'All';
  String searchText = '';

  final List<Map<String, dynamic>> logs = [
    {
      'user': 'Dr. Amit Sharma',
      'role': 'Doctor',
      'action': 'Patient Record Created',
      'module': 'Patient Management',
      'description': 'Created a new patient record for Rahul Kumar.',
      'time': '10:30 AM',
      'date': '22 Dec 2026',
      'status': 'Success',
      'icon': Icons.person_add_alt_1,
      'color': Colors.green,
    },
    {
      'user': 'Priya Verma',
      'role': 'Receptionist',
      'action': 'Appointment Updated',
      'module': 'Appointment Management',
      'description': 'Updated appointment schedule for patient.',
      'time': '10:15 AM',
      'date': '22 Dec 2026',
      'status': 'Success',
      'icon': Icons.calendar_month,
      'color': Colors.blue,
    },
    {
      'user': 'Dr. Amit Sharma',
      'role': 'Doctor',
      'action': 'Prescription Created',
      'module': 'Prescription Management',
      'description': 'Created a new patient prescription.',
      'time': '09:45 AM',
      'date': '22 Dec 2026',
      'status': 'Success',
      'icon': Icons.medication,
      'color': Colors.purple,
    },
    {
      'user': 'Rahul Singh',
      'role': 'Lab Technician',
      'action': 'Lab Report Uploaded',
      'module': 'Lab Reports',
      'description': 'Uploaded a diagnostic laboratory report.',
      'time': '09:20 AM',
      'date': '22 Dec 2026',
      'status': 'Success',
      'icon': Icons.upload_file,
      'color': Colors.orange,
    },
    {
      'user': 'Neha Gupta',
      'role': 'Accountant',
      'action': 'Payment Updated',
      'module': 'Billing',
      'description': 'Updated payment information.',
      'time': '08:50 AM',
      'date': '22 Dec 2026',
      'status': 'Failed',
      'icon': Icons.payment,
      'color': Colors.red,
    },
    {
      'user': 'Priya Verma',
      'role': 'Receptionist',
      'action': 'Patient Login',
      'module': 'Authentication',
      'description': 'User successfully logged in.',
      'time': '08:30 AM',
      'date': '22 Dec 2026',
      'status': 'Success',
      'icon': Icons.login,
      'color': Colors.teal,
    },
    {
      'user': 'Dr. Amit Sharma',
      'role': 'Doctor',
      'action': 'Medical History Viewed',
      'module': 'Medical History',
      'description': 'Viewed a patient medical history.',
      'time': 'Yesterday',
      'date': '21 Dec 2026',
      'status': 'Success',
      'icon': Icons.history,
      'color': Colors.indigo,
    },
  ];

  List<Map<String, dynamic>> get filteredLogs {
    return logs.where((log) {
      final matchesSearch =
          log['user'].toString().toLowerCase().contains(
            searchText.toLowerCase(),
          ) ||
              log['action'].toString().toLowerCase().contains(
                searchText.toLowerCase(),
              ) ||
              log['module'].toString().toLowerCase().contains(
                searchText.toLowerCase(),
              );

      final matchesFilter = selectedFilter == 'All' ||
          log['status'] == selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  int get successCount =>
      logs.where((log) => log['status'] == 'Success').length;

  int get failedCount =>
      logs.where((log) => log['status'] == 'Failed').length;

  void showLogDetails(Map<String, dynamic> log) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Activity Details'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _detail('User', log['user']),
              _detail('Role', log['role']),
              _detail('Action', log['action']),
              _detail('Module', log['module']),
              _detail('Description', log['description']),
              _detail('Date', log['date']),
              _detail('Time', log['time']),
              _detail('Status', log['status']),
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

  Widget _detail(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600),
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
    final items = filteredLogs;

    return Scaffold(
      backgroundColor: auditBackground,
      appBar: AppBar(
        backgroundColor: auditPrimary,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Audit Logs',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () {
              setState(() {});
            },
            icon: const Icon(Icons.refresh, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Activity Overview',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF183B45),
              ),
            ),
            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: _summaryCard(
                    'Total Activities',
                    '${logs.length}',
                    Icons.receipt_long,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _summaryCard(
                    'Successful',
                    '$successCount',
                    Icons.check_circle_outline,
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _summaryCard(
              'Failed Activities',
              '$failedCount',
              Icons.error_outline,
              Colors.red,
              fullWidth: true,
            ),

            const SizedBox(height: 22),
            const Text(
              'Activity History',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF183B45),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search user, action or module...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              children: ['All', 'Success', 'Failed'].map((filter) {
                return ChoiceChip(
                  label: Text(filter),
                  selected: selectedFilter == filter,
                  selectedColor: auditPrimary.withOpacity(0.18),
                  onSelected: (_) {
                    setState(() {
                      selectedFilter = filter;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            if (items.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text('No activity logs found'),
                ),
              ),

            ...items.map((log) {
              final Color color = log['color'];

              return Card(
                color: Colors.white,
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(15),
                  onTap: () => showLogDetails(log),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: color.withOpacity(0.12),
                              child: Icon(
                                log['icon'],
                                color: color,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    log['action'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    log['user'],
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _statusBadge(log['status']),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            log['description'],
                            style: TextStyle(
                              color: Colors.grey.shade700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(
                              Icons.folder_outlined,
                              size: 15,
                              color: Colors.grey.shade600,
                            ),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                log['module'],
                                style: const TextStyle(fontSize: 11),
                              ),
                            ),
                            Icon(
                              Icons.access_time,
                              size: 15,
                              color: Colors.grey.shade600,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              '${log['date']} • ${log['time']}',
                              style: const TextStyle(fontSize: 10),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'View Details →',
                            style: TextStyle(
                              color: auditPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard(
      String title,
      String value,
      IconData icon,
      Color color, {
        bool fullWidth = false,
      }) {
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 23),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    final isSuccess = status == 'Success';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: isSuccess
            ? Colors.green.withOpacity(0.10)
            : Colors.red.withOpacity(0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: isSuccess ? Colors.green.shade700 : Colors.red.shade700,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

