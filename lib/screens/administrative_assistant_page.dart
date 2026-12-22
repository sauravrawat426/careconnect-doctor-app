
import 'package:flutter/material.dart';

const Color adminPrimary = Color(0xFF087F8C);
const Color adminBackground = Color(0xFFF4F8FA);

class AdministrativeAssistantPage extends StatefulWidget {
  const AdministrativeAssistantPage({super.key});

  @override
  State<AdministrativeAssistantPage> createState() =>
      _AdministrativeAssistantPageState();
}

class _AdministrativeAssistantPageState
    extends State<AdministrativeAssistantPage> {
  String selectedFilter = 'All';

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> tasks = [
    {
      'title': 'Review patient medical reports',
      'description': 'Review Rahul Sharma latest blood test report.',
      'category': 'Medical Reports',
      'time': '10:00 AM',
      'priority': 'High',
      'done': false,
    },
    {
      'title': 'Confirm patient appointments',
      'description': 'Confirm tomorrow appointments with patients.',
      'category': 'Appointments',
      'time': '11:00 AM',
      'priority': 'Medium',
      'done': false,
    },
    {
      'title': 'Follow-up with Priya Verma',
      'description': 'Contact patient regarding follow-up consultation.',
      'category': 'Follow-up',
      'time': '12:30 PM',
      'priority': 'High',
      'done': false,
    },
    {
      'title': 'Check pending payments',
      'description': 'Review outstanding patient payments.',
      'category': 'Payments',
      'time': '02:00 PM',
      'priority': 'Low',
      'done': true,
    },
    {
      'title': 'Update patient records',
      'description': 'Update medical records after consultation.',
      'category': 'Patient Records',
      'time': '03:00 PM',
      'priority': 'Medium',
      'done': false,
    },
  ];

  final List<Map<String, String>> appointments = [
    {
      'patient': 'Rahul Sharma',
      'doctor': 'Dr. Sharma',
      'time': '09:30 AM',
      'type': 'General Checkup',
      'status': 'Confirmed',
    },
    {
      'patient': 'Priya Verma',
      'doctor': 'Dr. Sharma',
      'time': '11:00 AM',
      'type': 'Follow-up',
      'status': 'Pending',
    },
    {
      'patient': 'Amit Kumar',
      'doctor': 'Dr. Sharma',
      'time': '02:30 PM',
      'type': 'Consultation',
      'status': 'Confirmed',
    },
  ];

  List<Map<String, dynamic>> get filteredTasks {
    final query = searchController.text.toLowerCase();

    return tasks.where((task) {
      final matchesSearch =
          task['title'].toString().toLowerCase().contains(query) ||
              task['category'].toString().toLowerCase().contains(query);

      final matchesFilter = selectedFilter == 'All' ||
          (selectedFilter == 'Pending' && !task['done']) ||
          (selectedFilter == 'Completed' && task['done']);

      return matchesSearch && matchesFilter;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Color priorityColor(String priority) {
    switch (priority) {
      case 'High':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  void toggleTask(int index) {
    setState(() {
      filteredTasks[index]['done'] = !filteredTasks[index]['done'];
    });
  }

  void addTaskDialog() {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    final timeController = TextEditingController();

    String category = 'Appointments';
    String priority = 'Medium';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add New Task'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Task Title',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: descriptionController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: timeController,
                      decoration: const InputDecoration(
                        labelText: 'Time',
                        hintText: 'Example: 10:30 AM',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: category,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        'Appointments',
                        'Follow-up',
                        'Payments',
                        'Medical Reports',
                        'Patient Records',
                        'Other',
                      ].map((item) {
                        return DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() => category = value);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: priority,
                      decoration: const InputDecoration(
                        labelText: 'Priority',
                        border: OutlineInputBorder(),
                      ),
                      items: ['High', 'Medium', 'Low'].map((item) {
                        return DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() => priority = value);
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
                    backgroundColor: adminPrimary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (titleController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter task title'),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      tasks.insert(0, {
                        'title': titleController.text.trim(),
                        'description':
                        descriptionController.text.trim(),
                        'category': category,
                        'time': timeController.text.trim().isEmpty
                            ? 'Not set'
                            : timeController.text.trim(),
                        'priority': priority,
                        'done': false,
                      });
                    });

                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Task added successfully'),
                      ),
                    );
                  },
                  child: const Text('Add Task'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void addAppointmentDialog() {
    final patientController = TextEditingController();
    final timeController = TextEditingController();
    final typeController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Appointment'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: patientController,
                decoration: const InputDecoration(
                  labelText: 'Patient Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: timeController,
                decoration: const InputDecoration(
                  labelText: 'Appointment Time',
                  hintText: 'Example: 04:00 PM',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: typeController,
                decoration: const InputDecoration(
                  labelText: 'Appointment Type',
                  border: OutlineInputBorder(),
                ),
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
              backgroundColor: adminPrimary,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              if (patientController.text.trim().isEmpty ||
                  timeController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Enter patient name and appointment time'),
                  ),
                );
                return;
              }

              setState(() {
                appointments.add({
                  'patient': patientController.text.trim(),
                  'doctor': 'Dr. Sharma',
                  'time': timeController.text.trim(),
                  'type': typeController.text.trim().isEmpty
                      ? 'General Consultation'
                      : typeController.text.trim(),
                  'status': 'Pending',
                });
              });

              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Appointment added successfully'),
                ),
              );
            },
            child: const Text('Save Appointment'),
          ),
        ],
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
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 9),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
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

  Widget sectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: adminPrimary),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget taskCard(Map<String, dynamic> task, int index) {
    final done = task['done'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Checkbox(
            value: done,
            activeColor: adminPrimary,
            onChanged: (_) => toggleTask(index),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task['title'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    decoration:
                    done ? TextDecoration.lineThrough : null,
                    color: done ? Colors.grey : Colors.black87,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  task['description'],
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 7,
                  runSpacing: 5,
                  children: [
                    Chip(
                      label: Text(
                        task['category'],
                        style: const TextStyle(fontSize: 10),
                      ),
                      visualDensity: VisualDensity.compact,
                      backgroundColor:
                      adminPrimary.withOpacity(0.08),
                      side: BorderSide.none,
                    ),
                    Chip(
                      label: Text(
                        task['priority'],
                        style: TextStyle(
                          fontSize: 10,
                          color: priorityColor(task['priority']),
                        ),
                      ),
                      visualDensity: VisualDensity.compact,
                      backgroundColor:
                      priorityColor(task['priority']).withOpacity(0.1),
                      side: BorderSide.none,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),
          Column(
            children: [
              const Icon(
                Icons.access_time,
                size: 16,
                color: Colors.grey,
              ),
              Text(
                task['time'],
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget appointmentCard(Map<String, String> appointment) {
    final isConfirmed = appointment['status'] == 'Confirmed';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: adminPrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.calendar_month,
              color: adminPrimary,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appointment['patient']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${appointment['type']} • ${appointment['time']}',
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
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: (isConfirmed ? Colors.green : Colors.orange)
                  .withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              appointment['status']!,
              style: TextStyle(
                color: isConfirmed ? Colors.green : Colors.orange,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pending = tasks.where((t) => !t['done']).length;
    final completed = tasks.where((t) => t['done']).length;

    return Scaffold(
      backgroundColor: adminBackground,
      appBar: AppBar(
        title: const Text(
          'Administrative Assistant',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: adminPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addTaskDialog,
        backgroundColor: adminPrimary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(15),
          children: [
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: adminPrimary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.support_agent,
                    color: Colors.white,
                    size: 32,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Doctor Administration Center',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 19,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Manage daily activities, appointments and tasks.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            sectionTitle('Dashboard Overview', Icons.dashboard),

            Row(
              children: [
                summaryCard(
                  'Total Tasks',
                  '${tasks.length}',
                  Icons.task_alt,
                  adminPrimary,
                ),
                const SizedBox(width: 9),
                summaryCard(
                  'Pending',
                  '$pending',
                  Icons.pending_actions,
                  Colors.orange,
                ),
                const SizedBox(width: 9),
                summaryCard(
                  'Completed',
                  '$completed',
                  Icons.check_circle,
                  Colors.green,
                ),
              ],
            ),

            sectionTitle('Quick Actions', Icons.flash_on),

            Row(
              children: [
                Expanded(
                  child: quickAction(
                    'Add Task',
                    Icons.add_task,
                    addTaskDialog,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: quickAction(
                    'Appointment',
                    Icons.calendar_month,
                    addAppointmentDialog,
                  ),
                ),
              ],
            ),

            sectionTitle('Task Management', Icons.checklist),

            TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search tasks...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(11),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              children: ['All', 'Pending', 'Completed'].map((filter) {
                final selected = selectedFilter == filter;

                return ChoiceChip(
                  label: Text(filter),
                  selected: selected,
                  selectedColor: adminPrimary,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : Colors.black87,
                  ),
                  onSelected: (_) {
                    setState(() => selectedFilter = filter);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 10),

            if (filteredTasks.isEmpty)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: Text('No tasks found'),
                ),
              )
            else
              ...filteredTasks.map((task) {
                final index = tasks.indexOf(task);
                return taskCard(task, index);
              }),

            sectionTitle(
              'Today Appointments',
              Icons.calendar_today,
            ),

            ...appointments.map(appointmentCard),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.orange,
                  ),
                  SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'Demo data: Tasks and appointments are stored '
                          'locally in this screen. Backend integration is '
                          'needed for shared schedules and real reminders.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 70),
          ],
        ),
      ),
    );
  }

  Widget quickAction(
      String title,
      IconData icon,
      VoidCallback onTap,
      ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 17),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(icon, color: adminPrimary, size: 25),
            const SizedBox(height: 7),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

