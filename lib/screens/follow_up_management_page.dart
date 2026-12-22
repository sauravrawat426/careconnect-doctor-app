
import 'package:flutter/material.dart';

const Color followPrimary = Color(0xFF087F8C);
const Color followBackground = Color(0xFFF4F8FA);

class FollowUpManagementPage extends StatefulWidget {
  const FollowUpManagementPage({super.key});

  @override
  State<FollowUpManagementPage> createState() =>
      _FollowUpManagementPageState();
}

class _FollowUpManagementPageState
    extends State<FollowUpManagementPage> {
  final TextEditingController patientController =
  TextEditingController();
  final TextEditingController reasonController =
  TextEditingController();
  final TextEditingController notesController =
  TextEditingController();

  DateTime? selectedDate;
  String selectedStatus = 'Scheduled';

  final List<Map<String, dynamic>> followUps = [];

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: followPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  void addFollowUp() {
    if (patientController.text.trim().isEmpty ||
        reasonController.text.trim().isEmpty ||
        selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter patient, reason and date.'),
        ),
      );
      return;
    }

    setState(() {
      followUps.insert(0, {
        'patient': patientController.text.trim(),
        'reason': reasonController.text.trim(),
        'notes': notesController.text.trim(),
        'date': selectedDate!,
        'status': selectedStatus,
      });
    });

    patientController.clear();
    reasonController.clear();
    notesController.clear();

    setState(() {
      selectedDate = null;
      selectedStatus = 'Scheduled';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Follow-up added successfully!'),
      ),
    );
  }

  void updateStatus(int index, String status) {
    setState(() {
      followUps[index]['status'] = status;
    });
  }

  void deleteFollowUp(int index) {
    setState(() {
      followUps.removeAt(index);
    });
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  @override
  void dispose() {
    patientController.dispose();
    reasonController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheduled = followUps
        .where((item) => item['status'] == 'Scheduled')
        .length;
    final completed = followUps
        .where((item) => item['status'] == 'Completed')
        .length;

    return Scaffold(
      backgroundColor: followBackground,
      appBar: AppBar(
        title: const Text('Follow-up Management'),
        backgroundColor: followPrimary,
        foregroundColor: Colors.white,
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
                color: followPrimary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.event_repeat,
                    color: Colors.white,
                    size: 40,
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Patient Follow-ups',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Schedule and track patient follow-up visits.',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: statisticCard(
                    'Total',
                    followUps.length.toString(),
                    Icons.people,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: statisticCard(
                    'Scheduled',
                    scheduled.toString(),
                    Icons.calendar_month,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: statisticCard(
                    'Completed',
                    completed.toString(),
                    Icons.check_circle,
                    Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'Add New Follow-up',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            inputField(
              'Patient Name',
              patientController,
              Icons.person,
            ),

            inputField(
              'Follow-up Reason',
              reasonController,
              Icons.medical_information,
            ),

            const Text(
              'Follow-up Date',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 8),

            InkWell(
              onTap: pickDate,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      color: followPrimary,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      selectedDate == null
                          ? 'Select follow-up date'
                          : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                    ),
                    const Spacer(),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Status',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              initialValue: selectedStatus,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: ['Scheduled', 'Completed', 'Cancelled']
                  .map(
                    (status) => DropdownMenuItem(
                  value: status,
                  child: Text(status),
                ),
              )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedStatus = value;
                  });
                }
              },
            ),

            const SizedBox(height: 15),

            TextField(
              controller: notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Additional Notes',
                hintText: 'Enter follow-up instructions...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: addFollowUp,
                icon: const Icon(Icons.add),
                label: const Text(
                  'Add Follow-up',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: followPrimary,
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Follow-up Records',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (followUps.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text(
                    'No follow-up records available.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

            ...followUps.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final date = item['date'] as DateTime;
              final status = item['status'] as String;

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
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
                              Icons.person,
                              color: followPrimary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item['patient'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'Delete') {
                                deleteFollowUp(index);
                              } else {
                                updateStatus(index, value);
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'Scheduled',
                                child: Text('Scheduled'),
                              ),
                              const PopupMenuItem(
                                value: 'Completed',
                                child: Text('Completed'),
                              ),
                              const PopupMenuItem(
                                value: 'Cancelled',
                                child: Text('Cancelled'),
                              ),
                              const PopupMenuItem(
                                value: 'Delete',
                                child: Text('Delete'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('Reason: ${item['reason']}'),
                      const SizedBox(height: 6),
                      Text(
                        'Date: ${date.day}/${date.month}/${date.year}',
                      ),
                      if ((item['notes'] as String).isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text('Notes: ${item['notes']}'),
                      ],
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor(status).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                            color: statusColor(status),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget statisticCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget inputField(
      String label,
      TextEditingController controller,
      IconData icon,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: followPrimary),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

