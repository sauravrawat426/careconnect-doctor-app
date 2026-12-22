
import 'package:flutter/material.dart';

const Color telePrimary = Color(0xFF087F8C);
const Color teleBackground = Color(0xFFF4F8FA);

class TelemedicinePage extends StatefulWidget {
  const TelemedicinePage({super.key});

  @override
  State<TelemedicinePage> createState() => _TelemedicinePageState();
}

class _TelemedicinePageState extends State<TelemedicinePage> {
  final TextEditingController patientController = TextEditingController();
  final TextEditingController doctorController = TextEditingController();
  final TextEditingController reasonController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  DateTime? selectedDate;
  String selectedStatus = 'Scheduled';

  final List<Map<String, dynamic>> consultations = [];

  Future<void> selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  Future<void> selectTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      timeController.text = time.format(context);
    }
  }

  void addConsultation() {
    if (patientController.text.trim().isEmpty ||
        reasonController.text.trim().isEmpty ||
        selectedDate == null ||
        timeController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields.'),
        ),
      );
      return;
    }

    setState(() {
      consultations.insert(0, {
        'patient': patientController.text.trim(),
        'doctor': doctorController.text.trim(),
        'reason': reasonController.text.trim(),
        'time': timeController.text.trim(),
        'date': selectedDate!,
        'status': selectedStatus,
      });
    });

    patientController.clear();
    doctorController.clear();
    reasonController.clear();
    timeController.clear();

    setState(() {
      selectedDate = null;
      selectedStatus = 'Scheduled';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Online consultation added successfully!'),
      ),
    );
  }

  void updateStatus(int index, String status) {
    setState(() {
      consultations[index]['status'] = status;
    });
  }

  void deleteConsultation(int index) {
    setState(() {
      consultations.removeAt(index);
    });
  }

  void startVideoCall(String patient) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Video call for $patient. Connect a video-call service to start.',
        ),
      ),
    );
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      case 'Live':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  Widget inputField(
      String label,
      TextEditingController controller,
      IconData icon, {
        bool readOnly = false,
        VoidCallback? onTap,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        readOnly: readOnly,
        onTap: onTap,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: telePrimary),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget statCard(
      String title,
      int value,
      IconData icon,
      Color color,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    patientController.dispose();
    doctorController.dispose();
    reasonController.dispose();
    timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheduled = consultations
        .where((item) => item['status'] == 'Scheduled')
        .length;

    final completed = consultations
        .where((item) => item['status'] == 'Completed')
        .length;

    return Scaffold(
      backgroundColor: teleBackground,
      appBar: AppBar(
        title: const Text('Telemedicine'),
        backgroundColor: telePrimary,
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
                color: telePrimary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.video_call,
                    size: 45,
                    color: Colors.white,
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Online Consultation',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Connect with patients remotely.',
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
                statCard(
                  'Total',
                  consultations.length,
                  Icons.video_call,
                  Colors.blue,
                ),
                const SizedBox(width: 10),
                statCard(
                  'Scheduled',
                  scheduled,
                  Icons.calendar_month,
                  Colors.orange,
                ),
                const SizedBox(width: 10),
                statCard(
                  'Completed',
                  completed,
                  Icons.check_circle,
                  Colors.green,
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Schedule Online Consultation',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            inputField(
              'Patient Name *',
              patientController,
              Icons.person,
            ),

            inputField(
              'Doctor Name',
              doctorController,
              Icons.medical_services,
            ),

            inputField(
              'Consultation Reason *',
              reasonController,
              Icons.description,
            ),

            inputField(
              'Consultation Date *',
              TextEditingController(
                text: selectedDate == null
                    ? ''
                    : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
              ),
              Icons.calendar_today,
              readOnly: true,
              onTap: selectDate,
            ),

            inputField(
              'Consultation Time *',
              timeController,
              Icons.access_time,
              readOnly: true,
              onTap: selectTime,
            ),

            const Text(
              'Consultation Status',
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
              items: [
                'Scheduled',
                'Live',
                'Completed',
                'Cancelled',
              ].map((status) {
                return DropdownMenuItem(
                  value: status,
                  child: Text(status),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedStatus = value;
                  });
                }
              },
            ),

            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: addConsultation,
                icon: const Icon(Icons.add),
                label: const Text(
                  'Schedule Consultation',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: telePrimary,
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Online Consultation Records',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (consultations.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text(
                    'No online consultations scheduled.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

            ...consultations.asMap().entries.map((entry) {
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
                              Icons.video_call,
                              color: telePrimary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item['patient'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'Delete') {
                                deleteConsultation(index);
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
                                value: 'Live',
                                child: Text('Live'),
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
                      Text('Doctor: ${item['doctor']}'),
                      Text(
                        'Date: ${date.day}/${date.month}/${date.year}',
                      ),
                      Text('Time: ${item['time']}'),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: statusColor(status).withOpacity(0.12),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                status,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: statusColor(status),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton.icon(
                            onPressed: () =>
                                startVideoCall(item['patient']),
                            icon: const Icon(Icons.video_call, size: 18),
                            label: const Text('Join Call'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: telePrimary,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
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
}

