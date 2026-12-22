
import 'package:flutter/material.dart';

class TreatmentPlansPage extends StatefulWidget {
  const TreatmentPlansPage({super.key});

  @override
  State<TreatmentPlansPage> createState() => _TreatmentPlansPageState();
}

class _TreatmentPlansPageState extends State<TreatmentPlansPage> {
  static const Color primaryColor = Color(0xFF087F8C);
  static const Color bgColor = Color(0xFFF4F8FA);

  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> treatmentPlans = [
    {
      'patient': 'Rahul Sharma',
      'condition': 'High Blood Pressure',
      'doctor': 'Dr. Sharma',
      'startDate': '20 Dec 2026',
      'duration': '30 Days',
      'progress': 0.65,
      'status': 'In Progress',
      'notes': 'Regular monitoring and scheduled follow-ups.',
    },
    {
      'patient': 'Priya Verma',
      'condition': 'Migraine',
      'doctor': 'Dr. Sharma',
      'startDate': '18 Dec 2026',
      'duration': '15 Days',
      'progress': 1.0,
      'status': 'Completed',
      'notes': 'Treatment plan completed. Review recommended.',
    },
    {
      'patient': 'Amit Kumar',
      'condition': 'Diabetes Management',
      'doctor': 'Dr. Sharma',
      'startDate': '22 Dec 2026',
      'duration': '60 Days',
      'progress': 0.20,
      'status': 'In Progress',
      'notes': 'Regular sugar monitoring and clinical review.',
    },
  ];

  String searchQuery = '';

  List<Map<String, dynamic>> get filteredPlans {
    return treatmentPlans.where((plan) {
      return plan['patient']
          .toString()
          .toLowerCase()
          .contains(searchQuery.toLowerCase()) ||
          plan['condition']
              .toString()
              .toLowerCase()
              .contains(searchQuery.toLowerCase());
    }).toList();
  }

  void addTreatmentPlan() {
    final patientController = TextEditingController();
    final conditionController = TextEditingController();
    final durationController = TextEditingController();
    final notesController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Treatment Plan'),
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
                TextField(
                  controller: conditionController,
                  decoration: const InputDecoration(
                    labelText: 'Medical Condition',
                    prefixIcon: Icon(Icons.medical_services),
                  ),
                ),
                TextField(
                  controller: durationController,
                  decoration: const InputDecoration(
                    labelText: 'Duration',
                    hintText: 'Example: 30 Days',
                    prefixIcon: Icon(Icons.calendar_month),
                  ),
                ),
                TextField(
                  controller: notesController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Treatment Notes',
                    prefixIcon: Icon(Icons.notes),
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
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (patientController.text.trim().isEmpty ||
                    conditionController.text.trim().isEmpty ||
                    durationController.text.trim().isEmpty) {
                  return;
                }

                setState(() {
                  treatmentPlans.insert(0, {
                    'patient': patientController.text.trim(),
                    'condition': conditionController.text.trim(),
                    'doctor': 'Dr. Sharma',
                    'startDate': '22 Dec 2026',
                    'duration': durationController.text.trim(),
                    'progress': 0.0,
                    'status': 'In Progress',
                    'notes': notesController.text.trim(),
                  });
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Save Plan'),
            ),
          ],
        );
      },
    ).then((_) {
      patientController.dispose();
      conditionController.dispose();
      durationController.dispose();
      notesController.dispose();
    });
  }

  void showPlanDetails(Map<String, dynamic> plan) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Treatment Plan Details'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                detailRow('Patient', plan['patient']),
                detailRow('Condition', plan['condition']),
                detailRow('Doctor', plan['doctor']),
                detailRow('Start Date', plan['startDate']),
                detailRow('Duration', plan['duration']),
                detailRow('Status', plan['status']),
                const SizedBox(height: 12),
                const Text(
                  'Treatment Notes',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  plan['notes'].toString().isEmpty
                      ? 'No notes added'
                      : plan['notes'],
                ),
                const SizedBox(height: 15),
                const Text(
                  'Treatment Progress',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: plan['progress'],
                  color: primaryColor,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(10),
                ),
                const SizedBox(height: 5),
                Text('${(plan['progress'] * 100).round()}% completed'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
            if (plan['status'] != 'Completed')
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    plan['progress'] = 1.0;
                    plan['status'] = 'Completed';
                  });
                  Navigator.pop(dialogContext);
                },
                child: const Text('Mark Completed'),
              ),
          ],
        );
      },
    );
  }

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 95,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Color getStatusColor(String status) {
    return status == 'Completed' ? Colors.green : Colors.orange;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = treatmentPlans.length;
    final completed = treatmentPlans
        .where((p) => p['status'] == 'Completed')
        .length;
    final active = total - completed;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Treatment Plan Overview',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: summaryCard(
                      'Total Plans',
                      total.toString(),
                      Icons.assignment,
                      primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: summaryCard(
                      'Active Plans',
                      active.toString(),
                      Icons.pending_actions,
                      Colors.orange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: summaryCard(
                      'Completed',
                      completed.toString(),
                      Icons.check_circle,
                      Colors.green,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: summaryCard(
                      'Progress',
                      total == 0
                          ? '0%'
                          : '${(treatmentPlans.fold<double>(
                        0,
                            (sum, p) => sum + p['progress'],
                      ) / total * 100).round()}%',
                      Icons.trending_up,
                      Colors.blue,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      'Treatment Plans',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: addTreatmentPlan,
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add Plan'),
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
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search patient or condition...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              if (filteredPlans.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(25),
                    child: Text('No treatment plans found'),
                  ),
                ),

              ...filteredPlans.map((plan) => planCard(plan)),
            ],
          ),
        ),
      ),
    );
  }

  Widget summaryCard(
      String title,
      String count,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(height: 10),
          Text(
            count,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget planCard(Map<String, dynamic> plan) {
    final status = plan['status'] as String;
    final progress = plan['progress'] as double;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: primaryColor.withOpacity(0.12),
                child: const Icon(
                  Icons.medical_services,
                  color: primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plan['patient'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      plan['condition'],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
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
                  color: getStatusColor(status).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: getStatusColor(status),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Treatment Progress',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              Text('${(progress * 100).round()}%'),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            color: primaryColor,
            backgroundColor: Colors.grey.shade200,
            minHeight: 7,
            borderRadius: BorderRadius.circular(10),
          ),

          const SizedBox(height: 15),
          Row(
            children: [
              const Icon(Icons.calendar_month,
                  size: 16, color: Colors.grey),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  plan['startDate'],
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              const Icon(Icons.timelapse,
                  size: 16, color: Colors.grey),
              const SizedBox(width: 5),
              Text(
                plan['duration'],
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => showPlanDetails(plan),
              child: const Text(
                'View Details',
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

