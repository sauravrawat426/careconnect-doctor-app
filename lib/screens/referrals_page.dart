
import 'package:flutter/material.dart';

const Color referralPrimary = Color(0xFF087F8C);
const Color referralBackground = Color(0xFFF4F8FA);

class ReferralsPage extends StatefulWidget {
  const ReferralsPage({super.key});

  @override
  State<ReferralsPage> createState() => _ReferralsPageState();
}

class _ReferralsPageState extends State<ReferralsPage> {
  final List<Map<String, String>> referrals = [
    {
      'patient': 'Rahul Sharma',
      'doctor': 'Dr. Amit Verma',
      'specialty': 'Cardiology',
      'reason': 'Heart checkup',
      'date': '22 Dec 2026',
      'status': 'Pending',
    },
    {
      'patient': 'Priya Verma',
      'doctor': 'Dr. Neha Singh',
      'specialty': 'Neurology',
      'reason': 'Headache evaluation',
      'date': '21 Dec 2026',
      'status': 'Completed',
    },
  ];

  final patientController = TextEditingController();
  final doctorController = TextEditingController();
  final reasonController = TextEditingController();

  String specialty = 'Cardiology';

  final List<String> specialties = [
    'Cardiology',
    'Neurology',
    'Orthopedics',
    'Dermatology',
    'Pediatrics',
    'ENT',
    'General Medicine',
    'Other',
  ];

  void addReferral() {
    patientController.clear();
    doctorController.clear();
    reasonController.clear();
    specialty = 'Cardiology';

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Create New Referral'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: patientController,
                    decoration: const InputDecoration(
                      labelText: 'Patient Name',
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: doctorController,
                    decoration: const InputDecoration(
                      labelText: 'Referred Doctor Name',
                      prefixIcon: Icon(Icons.medical_services),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: specialty,
                    decoration: const InputDecoration(
                      labelText: 'Specialty',
                      prefixIcon: Icon(Icons.local_hospital),
                    ),
                    items: specialties.map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setDialogState(() => specialty = value);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: reasonController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Referral Reason',
                      prefixIcon: Icon(Icons.description),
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
                  backgroundColor: referralPrimary,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  if (patientController.text.trim().isEmpty ||
                      doctorController.text.trim().isEmpty ||
                      reasonController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(this.context).showSnackBar(
                      const SnackBar(
                        content: Text('Please fill all required fields'),
                      ),
                    );
                    return;
                  }

                  setState(() {
                    referrals.insert(0, {
                      'patient': patientController.text.trim(),
                      'doctor': doctorController.text.trim(),
                      'specialty': specialty,
                      'reason': reasonController.text.trim(),
                      'date': '22 Dec 2026',
                      'status': 'Pending',
                    });
                  });

                  Navigator.pop(dialogContext);
                  ScaffoldMessenger.of(this.context).showSnackBar(
                    const SnackBar(
                      content: Text('Referral added successfully'),
                    ),
                  );
                },
                child: const Text('Save Referral'),
              ),
            ],
          );
        },
      ),
    );
  }

  void updateStatus(int index) {
    setState(() {
      referrals[index]['status'] =
      referrals[index]['status'] == 'Pending'
          ? 'Completed'
          : 'Pending';
    });
  }

  @override
  void dispose() {
    patientController.dispose();
    doctorController.dispose();
    reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pending = referrals
        .where((item) => item['status'] == 'Pending')
        .length;

    final completed = referrals.length - pending;

    return Scaffold(
      backgroundColor: referralBackground,
      appBar: AppBar(
        title: const Text('Referrals'),
        backgroundColor: referralPrimary,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addReferral,
        backgroundColor: referralPrimary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('New Referral'),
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
                color: referralPrimary,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.send_and_archive,
                      color: Colors.white, size: 38),
                  SizedBox(height: 12),
                  Text(
                    'Referral Management',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Refer patients to specialist doctors',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: _statCard(
                    'Total Referrals',
                    referrals.length.toString(),
                    Icons.assignment,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _statCard(
                    'Pending',
                    pending.toString(),
                    Icons.pending_actions,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _statCard(
                    'Completed',
                    completed.toString(),
                    Icons.check_circle,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
            const Text(
              'Referral Records',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            if (referrals.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('No referrals available'),
                ),
              ),

            ...List.generate(referrals.length, (index) {
              final item = referrals[index];
              final isCompleted = item['status'] == 'Completed';

              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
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
                              color: referralPrimary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item['patient']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'status') {
                                updateStatus(index);
                              } else if (value == 'delete') {
                                setState(() {
                                  referrals.removeAt(index);
                                });
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'status',
                                child: Text('Change Status'),
                              ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete Referral'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Divider(height: 22),
                      _infoRow(
                        Icons.medical_services,
                        'Specialist',
                        item['doctor']!,
                      ),
                      _infoRow(
                        Icons.local_hospital,
                        'Department',
                        item['specialty']!,
                      ),
                      _infoRow(
                        Icons.description,
                        'Reason',
                        item['reason']!,
                      ),
                      _infoRow(
                        Icons.calendar_today,
                        'Date',
                        item['date']!,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isCompleted
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              item['status']!,
                              style: TextStyle(
                                color: isCompleted
                                    ? Colors.green
                                    : Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String title, String count, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: referralPrimary, size: 25),
          const SizedBox(height: 8),
          Text(
            count,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          Icon(icon, size: 18, color: referralPrimary),
          const SizedBox(width: 9),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

