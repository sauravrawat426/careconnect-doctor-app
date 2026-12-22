
import 'package:flutter/material.dart';

class AppointmentRemindersPage extends StatefulWidget {
  const AppointmentRemindersPage({super.key});

  @override
  State<AppointmentRemindersPage> createState() =>
      _AppointmentRemindersPageState();
}

class _AppointmentRemindersPageState
    extends State<AppointmentRemindersPage> {
  final Color primaryColor = const Color(0xFF087F8C);

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> reminders = [
    {
      'patient': 'Rahul Sharma',
      'doctor': 'Dr. Amit',
      'date': '25 Dec 2026',
      'time': '10:00 AM',
      'type': 'Appointment Reminder',
      'status': 'Pending',
    },
    {
      'patient': 'Priya Verma',
      'doctor': 'Dr. Neha',
      'date': '26 Dec 2026',
      'time': '11:30 AM',
      'type': 'Follow-up Reminder',
      'status': 'Sent',
    },
    {
      'patient': 'Amit Kumar',
      'doctor': 'Dr. Raj',
      'date': '27 Dec 2026',
      'time': '02:00 PM',
      'type': 'Appointment Reminder',
      'status': 'Pending',
    },
  ];

  List<Map<String, dynamic>> get filteredReminders {
    final query = searchController.text.toLowerCase();

    return reminders.where((reminder) {
      return reminder['patient'].toLowerCase().contains(query) ||
          reminder['type'].toLowerCase().contains(query);
    }).toList();
  }

  void showReminderDialog({int? index}) {
    final isEditing = index != null;
    final reminder = isEditing ? reminders[index] : null;

    final patientController =
    TextEditingController(text: reminder?['patient'] ?? '');
    final doctorController =
    TextEditingController(text: reminder?['doctor'] ?? '');
    final dateController =
    TextEditingController(text: reminder?['date'] ?? '');
    final timeController =
    TextEditingController(text: reminder?['time'] ?? '');

    String type = reminder?['type'] ?? 'Appointment Reminder';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                isEditing ? 'Edit Reminder' : 'Add Reminder',
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: patientController,
                      decoration: const InputDecoration(
                        labelText: 'Patient Name',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: doctorController,
                      decoration: const InputDecoration(
                        labelText: 'Doctor Name',
                        prefixIcon: Icon(Icons.medical_services),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: dateController,
                      decoration: const InputDecoration(
                        labelText: 'Date',
                        hintText: '25 Dec 2026',
                        prefixIcon: Icon(Icons.calendar_month),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: timeController,
                      decoration: const InputDecoration(
                        labelText: 'Time',
                        hintText: '10:00 AM',
                        prefixIcon: Icon(Icons.access_time),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: type,
                      decoration: const InputDecoration(
                        labelText: 'Reminder Type',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Appointment Reminder',
                          child: Text('Appointment Reminder'),
                        ),
                        DropdownMenuItem(
                          value: 'Follow-up Reminder',
                          child: Text('Follow-up Reminder'),
                        ),
                        DropdownMenuItem(
                          value: 'Medicine Reminder',
                          child: Text('Medicine Reminder'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() => type = value);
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
                    if (patientController.text.trim().isEmpty ||
                        doctorController.text.trim().isEmpty ||
                        dateController.text.trim().isEmpty ||
                        timeController.text.trim().isEmpty) {
                      return;
                    }

                    final newReminder = {
                      'patient': patientController.text.trim(),
                      'doctor': doctorController.text.trim(),
                      'date': dateController.text.trim(),
                      'time': timeController.text.trim(),
                      'type': type,
                      'status': 'Pending',
                    };

                    setState(() {
                      if (isEditing) {
                        reminders[index] = newReminder;
                      } else {
                        reminders.add(newReminder);
                      }
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: Text(isEditing ? 'Update' : 'Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void deleteReminder(int index) {
    setState(() {
      reminders.removeAt(index);
    });
  }

  Widget summaryCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: primaryColor, size: 25),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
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
    final pendingCount =
        reminders.where((r) => r['status'] == 'Pending').length;

    final sentCount =
        reminders.where((r) => r['status'] == 'Sent').length;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FA),
      appBar: AppBar(
        title: const Text(
          'Appointment Reminders',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                summaryCard(
                  'Total',
                  reminders.length.toString(),
                  Icons.notifications_active,
                ),
                const SizedBox(width: 10),
                summaryCard(
                  'Pending',
                  pendingCount.toString(),
                  Icons.schedule,
                ),
                const SizedBox(width: 10),
                summaryCard(
                  'Sent',
                  sentCount.toString(),
                  Icons.check_circle,
                ),
              ],
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Reminder List',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => showReminderDialog(),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search patient or reminder...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (filteredReminders.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('No reminders found'),
                ),
              ),
            ...filteredReminders.map((reminder) {
              final index = reminders.indexOf(reminder);
              final isSent = reminder['status'] == 'Sent';

              return Container(
                margin: const EdgeInsets.only(bottom: 13),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                          primaryColor.withValues(alpha: 0.12),
                          child: Icon(
                            Icons.notifications,
                            color: primaryColor,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            reminder['patient'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'edit') {
                              showReminderDialog(index: index);
                            } else if (value == 'delete') {
                              deleteReminder(index);
                            }
                          },
                          itemBuilder: (context) => const [
                            PopupMenuItem(
                              value: 'edit',
                              child: Text('Edit'),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete'),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('Doctor: ${reminder['doctor']}'),
                    const SizedBox(height: 6),
                    Text('Type: ${reminder['type']}'),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          size: 16,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 6),
                        Text(reminder['date']),
                        const SizedBox(width: 14),
                        const Icon(
                          Icons.access_time,
                          size: 16,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 6),
                        Text(reminder['time']),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: isSent
                                ? Colors.green.shade50
                                : Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            reminder['status'],
                            style: TextStyle(
                              color: isSent
                                  ? Colors.green
                                  : Colors.orange.shade800,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const Spacer(),
                        if (!isSent)
                          TextButton.icon(
                            onPressed: () {
                              setState(() {
                                reminders[index]['status'] = 'Sent';
                              });
                            },
                            icon: const Icon(Icons.send, size: 16),
                            label: const Text('Mark as Sent'),
                          ),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

