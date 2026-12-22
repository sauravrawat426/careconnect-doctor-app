
import 'package:flutter/material.dart';

const Color surgeryPrimary = Color(0xFF087F8C);
const Color surgeryBackground = Color(0xFFF4F8FA);

class SurgeryProceduresPage extends StatefulWidget {
  const SurgeryProceduresPage({super.key});

  @override
  State<SurgeryProceduresPage> createState() =>
      _SurgeryProceduresPageState();
}

class _SurgeryProceduresPageState
    extends State<SurgeryProceduresPage> {
  final TextEditingController patientController = TextEditingController();
  final TextEditingController procedureController = TextEditingController();
  final TextEditingController surgeonController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  DateTime? surgeryDate;
  String selectedStatus = 'Scheduled';

  final List<Map<String, dynamic>> procedures = [];

  Future<void> selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (date != null) {
      setState(() {
        surgeryDate = date;
      });
    }
  }

  void addProcedure() {
    if (patientController.text.trim().isEmpty ||
        procedureController.text.trim().isEmpty ||
        surgeryDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Patient, procedure and date are required.'),
        ),
      );
      return;
    }

    setState(() {
      procedures.insert(0, {
        'patient': patientController.text.trim(),
        'procedure': procedureController.text.trim(),
        'surgeon': surgeonController.text.trim(),
        'notes': notesController.text.trim(),
        'date': surgeryDate!,
        'status': selectedStatus,
      });
    });

    patientController.clear();
    procedureController.clear();
    surgeonController.clear();
    notesController.clear();

    setState(() {
      surgeryDate = null;
      selectedStatus = 'Scheduled';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Procedure record added successfully!'),
      ),
    );
  }

  void updateStatus(int index, String status) {
    setState(() {
      procedures[index]['status'] = status;
    });
  }

  void deleteProcedure(int index) {
    setState(() {
      procedures.removeAt(index);
    });
  }

  Color getStatusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'Cancelled':
        return Colors.red;
      case 'In Progress':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  Widget inputField(
      String label,
      TextEditingController controller,
      IconData icon, {
        int lines = 1,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        maxLines: lines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: surgeryPrimary),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget statisticCard(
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
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    patientController.dispose();
    procedureController.dispose();
    surgeonController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheduled = procedures
        .where((p) => p['status'] == 'Scheduled')
        .length;
    final completed = procedures
        .where((p) => p['status'] == 'Completed')
        .length;

    return Scaffold(
      backgroundColor: surgeryBackground,
      appBar: AppBar(
        title: const Text('Surgery & Procedures'),
        backgroundColor: surgeryPrimary,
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
                color: surgeryPrimary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.medical_services,
                    color: Colors.white,
                    size: 40,
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Surgery Management',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Manage surgery and procedure records.',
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
                statisticCard(
                  'Total',
                  procedures.length,
                  Icons.list_alt,
                  Colors.blue,
                ),
                const SizedBox(width: 10),
                statisticCard(
                  'Scheduled',
                  scheduled,
                  Icons.calendar_month,
                  Colors.orange,
                ),
                const SizedBox(width: 10),
                statisticCard(
                  'Completed',
                  completed,
                  Icons.check_circle,
                  Colors.green,
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Text(
              'Add Surgery / Procedure',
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
              'Surgery / Procedure Name *',
              procedureController,
              Icons.medical_information,
            ),

            inputField(
              'Surgeon Name',
              surgeonController,
              Icons.person_outline,
            ),

            const Text(
              'Procedure Date *',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 8),

            InkWell(
              onTap: selectDate,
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
                      color: surgeryPrimary,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      surgeryDate == null
                          ? 'Select procedure date'
                          : '${surgeryDate!.day}/${surgeryDate!.month}/${surgeryDate!.year}',
                    ),
                    const Spacer(),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Procedure Status',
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
                'In Progress',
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

            const SizedBox(height: 15),

            inputField(
              'Procedure Notes',
              notesController,
              Icons.notes,
              lines: 3,
            ),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: addProcedure,
                icon: const Icon(Icons.add),
                label: const Text(
                  'Save Procedure',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: surgeryPrimary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Surgery & Procedure Records',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (procedures.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text(
                    'No surgery records available.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

            ...procedures.asMap().entries.map((entry) {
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
                              Icons.medical_services,
                              color: surgeryPrimary,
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
                                deleteProcedure(index);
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
                                value: 'In Progress',
                                child: Text('In Progress'),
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
                      Text('Procedure: ${item['procedure']}'),
                      const SizedBox(height: 5),
                      Text(
                        'Surgeon: ${item['surgeon'].toString().isEmpty ? 'Not entered' : item['surgeon']}',
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Date: ${date.day}/${date.month}/${date.year}',
                      ),
                      if (item['notes'].toString().isNotEmpty) ...[
                        const SizedBox(height: 5),
                        Text('Notes: ${item['notes']}'),
                      ],
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: getStatusColor(status).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                            color: getStatusColor(status),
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
}

