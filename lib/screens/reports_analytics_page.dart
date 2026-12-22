
import 'package:flutter/material.dart';

const Color reportPrimary = Color(0xFF087F8C);
const Color reportBackground = Color(0xFFF4F8FA);

class ReportsAnalyticsPage extends StatefulWidget {
  const ReportsAnalyticsPage({super.key});

  @override
  State<ReportsAnalyticsPage> createState() =>
      _ReportsAnalyticsPageState();
}

class _ReportsAnalyticsPageState extends State<ReportsAnalyticsPage> {
  String selectedPeriod = 'This Month';

  final List<Map<String, dynamic>> monthlyData = [
    {'month': 'Jan', 'patients': 65, 'appointments': 80},
    {'month': 'Feb', 'patients': 78, 'appointments': 95},
    {'month': 'Mar', 'patients': 90, 'appointments': 110},
    {'month': 'Apr', 'patients': 72, 'appointments': 88},
    {'month': 'May', 'patients': 105, 'appointments': 125},
    {'month': 'Jun', 'patients': 120, 'appointments': 145},
  ];

  final List<Map<String, dynamic>> activities = [
    {
      'title': 'New Patients',
      'value': '48',
      'subtitle': 'Patients registered',
      'icon': Icons.person_add_alt_1,
      'color': Colors.blue,
    },
    {
      'title': 'Appointments',
      'value': '156',
      'subtitle': 'Total appointments',
      'icon': Icons.calendar_month,
      'color': Colors.orange,
    },
    {
      'title': 'Consultations',
      'value': '124',
      'subtitle': 'Completed consultations',
      'icon': Icons.medical_services,
      'color': Colors.purple,
    },
    {
      'title': 'Revenue',
      'value': '₹85,500',
      'subtitle': 'Total collected',
      'icon': Icons.currency_rupee,
      'color': Colors.green,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: reportBackground,
      appBar: AppBar(
        backgroundColor: reportPrimary,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Reports & Analytics',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh demo report',
            onPressed: () {
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Report refreshed'),
                ),
              );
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
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Dashboard Overview',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF183B45),
                    ),
                  ),
                ),
                DropdownButton<String>(
                  value: selectedPeriod,
                  underline: const SizedBox(),
                  items: [
                    'This Week',
                    'This Month',
                    'This Year',
                  ].map((period) {
                    return DropdownMenuItem(
                      value: period,
                      child: Text(
                        period,
                        style: const TextStyle(fontSize: 12),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedPeriod = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 15),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: activities.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.35,
              ),
              itemBuilder: (context, index) {
                final item = activities[index];
                return _statCard(item);
              },
            ),

            const SizedBox(height: 24),
            _sectionTitle('Patient & Appointment Trends'),
            const SizedBox(height: 12),
            _chartCard(),

            const SizedBox(height: 24),
            _sectionTitle('Appointment Summary'),
            const SizedBox(height: 12),
            _appointmentSummary(),

            const SizedBox(height: 24),
            _sectionTitle('Revenue Overview'),
            const SizedBox(height: 12),
            _revenueCard(),

            const SizedBox(height: 24),
            _sectionTitle('Clinic Performance'),
            const SizedBox(height: 12),
            _performanceCard(),

            const SizedBox(height: 24),
            _sectionTitle('Quick Reports'),
            const SizedBox(height: 12),
            _quickReports(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _statCard(Map<String, dynamic> item) {
    final Color color = item['color'];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(item['icon'], color: color, size: 23),
          ),
          const SizedBox(height: 9),
          Text(
            item['value'],
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            item['title'],
            style: TextStyle(
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
          Text(
            item['subtitle'],
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF183B45),
      ),
    );
  }

  Widget _chartCard() {
    final maxValue = monthlyData
        .map((item) => item['appointments'] as int)
        .reduce((a, b) => a > b ? a : b);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.bar_chart, color: reportPrimary),
              SizedBox(width: 8),
              Text(
                'Monthly Activity',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 175,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: monthlyData.map((item) {
                final patientValue = item['patients'] as int;
                final appointmentValue =
                item['appointments'] as int;

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _bar(
                              patientValue / maxValue,
                              Colors.blue,
                            ),
                            const SizedBox(width: 3),
                            _bar(
                              appointmentValue / maxValue,
                              reportPrimary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item['month'],
                        style: const TextStyle(fontSize: 10),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 15),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _legend(Colors.blue, 'Patients'),
              SizedBox(width: 18),
              _legend(reportPrimary, 'Appointments'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _bar(double ratio, Color color) {
    return Container(
      width: 10,
      height: 120 * ratio + 5,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(5),
        ),
      ),
    );
  }

  Widget _appointmentSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _progressRow(
            'Completed',
            '124',
            0.80,
            Colors.green,
          ),
          _progressRow(
            'Pending',
            '20',
            0.13,
            Colors.orange,
          ),
          _progressRow(
            'Cancelled',
            '12',
            0.07,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _progressRow(
      String title,
      String value,
      double progress,
      Color color,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: Colors.grey.shade200,
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }

  Widget _revenueCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Revenue',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 5),
          const Text(
            '₹85,500',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 15),
          _progressRow(
            'Online Payments',
            '₹52,000',
            0.61,
            Colors.blue,
          ),
          _progressRow(
            'Cash Payments',
            '₹33,500',
            0.39,
            Colors.orange,
          ),
        ],
      ),
    );
  }

  Widget _performanceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _performanceRow('Patient Satisfaction', '92%', 0.92),
          _performanceRow('Appointment Completion', '80%', 0.80),
          _performanceRow('Follow-up Rate', '75%', 0.75),
        ],
      ),
    );
  }

  Widget _performanceRow(
      String title,
      String value,
      double progress,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text(title)),
              Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 7),
          LinearProgressIndicator(
            value: progress,
            color: reportPrimary,
            backgroundColor: Colors.grey.shade200,
            minHeight: 7,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }

  Widget _quickReports() {
    final reports = [
      {
        'title': 'Patient Report',
        'subtitle': 'Patient registration and activity',
        'icon': Icons.people_outline,
      },
      {
        'title': 'Appointment Report',
        'subtitle': 'Appointment status and schedule',
        'icon': Icons.calendar_month,
      },
      {
        'title': 'Revenue Report',
        'subtitle': 'Payment and collection summary',
        'icon': Icons.currency_rupee,
      },
      {
        'title': 'Consultation Report',
        'subtitle': 'Completed and pending consultations',
        'icon': Icons.medical_services_outlined,
      },
    ];

    return Column(
      children: reports.map((report) {
        return Card(
          color: Colors.white,
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 9),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: clinicLightColor,
              child: Icon(
                report['icon'] as IconData,
                color: reportPrimary,
              ),
            ),
            title: Text(
              report['title'] as String,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(report['subtitle'] as String),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(report['title'] as String),
                  content: const Text(
                    'This is a sample report. Connect your clinic database '
                        'to view actual report data.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }).toList(),
    );
  }
}

const Color clinicLightColor = Color(0xFFE4F3F4);

class _legend extends StatelessWidget {
  final Color color;
  final String label;

  const _legend(this.color, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 9,
          width: 9,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}

