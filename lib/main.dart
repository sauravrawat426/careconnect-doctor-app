
import 'package:flutter/material.dart';

import 'screens/ai_chatbot_page.dart';
import 'screens/consultation_management_page.dart';
import 'screens/clinical_notes_page.dart';
import 'screens/prescription_creation_page.dart';
import 'screens/prescription_auditing_page.dart';
import 'screens/prescription_history_page.dart';
import 'screens/treatment_plans_page.dart';
import 'screens/follow_up_management_page.dart';
import 'screens/referrals_page.dart';
import 'screens/patient_records_page.dart';
import 'screens/surgery_history_page.dart';
import 'screens/surgery_procedures_page.dart';
import 'screens/lab_reports_page.dart';
import 'screens/diagnostic_tests_page.dart';
import 'screens/medical_imaging_page.dart';
import 'screens/document_management_page.dart';
import 'screens/telemedicine_page.dart';
import 'screens/patient_messaging_page.dart';
import 'screens/notifications_page.dart';
import 'screens/appointment_reminders_page.dart';
import 'screens/billing_page.dart';
import 'screens/online_payments_page.dart';
import 'screens/payment_history_page.dart';
import 'screens/insurance_management_page.dart';
import 'screens/patient_history_summarizer_page.dart';
import 'screens/clinical_documentation_assistant_page.dart';
import 'screens/administrative_assistant_page.dart';
import 'screens/record_search_assistant_page.dart';
import 'screens/staff_management_page.dart';
import 'screens/multi_clinic_management_page.dart';
import 'screens/reports_analytics_page.dart';
import 'screens/privacy_consent_page.dart';
import 'screens/security_page.dart';
import 'screens/backup_recovery_page.dart';
import 'screens/system_settings_page.dart';


void main() {
  runApp(const CareConnectApp());
}

const Color primaryColor = Color(0xFF087F8C);
const Color bgColor = Color(0xFFF4F8FA);

class CareConnectApp extends StatelessWidget {
  const CareConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CareConnect Doctor',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: primaryColor,
        scaffoldBackgroundColor: bgColor,
      ),
      home: const DoctorDashboard(),
    );
  }
}

class DoctorDashboard extends StatefulWidget {
  const DoctorDashboard({super.key});

  @override
  State<DoctorDashboard> createState() => _DoctorDashboardState();
}

class _DoctorDashboardState extends State<DoctorDashboard> {
  int selectedIndex = 0;

  final List<Map<String, String>> patients = [
    {'name': 'Rahul Sharma', 'age': '32', 'problem': 'Fever'},
    {'name': 'Priya Verma', 'age': '27', 'problem': 'Headache'},
    {'name': 'Amit Kumar', 'age': '45', 'problem': 'Blood Pressure'},
    {'name': 'Neha Singh', 'age': '30', 'problem': 'Checkup'},
  ];

  final List<Map<String, String>> appointments = [
    {'name': 'Rahul Sharma', 'time': '09:30 AM', 'status': 'Confirmed'},
    {'name': 'Priya Verma', 'time': '10:30 AM', 'status': 'Pending'},
    {'name': 'Amit Kumar', 'time': '11:30 AM', 'status': 'Confirmed'},
  ];

  final List<Map<String, String>> messages = [
    {'name': 'Rahul Sharma', 'message': 'Hello Doctor'},
    {'name': 'Priya Verma', 'message': 'I need an appointment'},
    {'name': 'Amit Kumar', 'message': 'Thank you Doctor'},
  ];

  final List<String> titles = [
    'Doctor Dashboard',
    'Patients',
    'Appointments',
    'Chat',
    'Doctor Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: buildAppDrawer(),
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: Text(titles[selectedIndex]),
        actions: [
          IconButton(
            onPressed: () {
              _openMenuItem('Notifications & Reminders');
            },
            icon: const Icon(Icons.notifications_outlined),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 15),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: primaryColor),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          dashboardPage(),
          patientPage(),
          appointmentPage(),
          chatPage(),
          profilePage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        height: 70,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFD9F0F0),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people),
            label: 'Patients',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Appointment',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_outlined),
            selectedIcon: Icon(Icons.chat),
            label: 'Chat',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // DRAWER MENU

  Widget buildAppDrawer() {
    final List<String> menuItems = [
      'Dashboard',
      'Doctor Profile',
      'Patient Management',
      'Medical History Management',
      'Appointment & Scheduling Management',
      'Consultation Management',
      'Clinical Notes Management',
      'Prescription Management',
      'Prescription Auditing',
      'Patient Medical Records',
      'Surgery History',
      'Surgery & Procedure Management',
      'Diagnostic Test Management',
      'Laboratory Report Management',
      'Medical Imaging Management',
      'Treatment & Care Plan',
      'Follow-up Management',
      'Specialist Referral Management',
      'Emergency Medical Information',
      'Telemedicine & Video Consultation',
      'Payments & Billing',
      'Online Payment Options',
      'Payment History',
      'Insurance & Claim Management',
      'AI Assistance Chatbot',
      'AI Clinical Documentation Assistant',
      'AI Patient History Summary',
      'AI Appointment & Administrative Assistant',
      'Patient Communication',
      'Notifications & Reminders',
      'Appointment Reminders',
      'Document Management',
      'Record Search Assistant',
      'Reports & Analytics',
      'Staff & Team Management',
      'Role-Based Access Control',
      'Multi-Clinic Management',
      'Audit Logs',
      'Privacy & Security',
      'Security',
      'Backup & Recovery',
      'Settings & System Administration',
    ];

    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              color: primaryColor,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.medical_services,
                      size: 32,
                      color: primaryColor,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'CareConnect Doctor',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Doctor Management System',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  final title = menuItems[index];

                  return ListTile(
                    leading: Icon(
                      _getMenuIcon(index),
                      color: primaryColor,
                    ),
                    title: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 13,
                      color: Colors.grey,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      _openMenuItem(title);
                    },
                  );
                },
              ),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                'CareConnect v1.0',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // DRAWER ICONS

  IconData _getMenuIcon(int index) {
    const icons = [
      Icons.dashboard,
      Icons.person,
      Icons.people,
      Icons.history,
      Icons.calendar_month,
      Icons.medical_services,
      Icons.edit_note,
      Icons.receipt_long,
      Icons.fact_check,
      Icons.folder_shared,
      Icons.local_hospital,
      Icons.healing,
      Icons.biotech,
      Icons.science,
      Icons.image,
      Icons.assignment,
      Icons.update,
      Icons.person_search,
      Icons.emergency,
      Icons.video_call,
      Icons.receipt,
      Icons.payment,
      Icons.account_balance_wallet,
      Icons.health_and_safety,
      Icons.smart_toy,
      Icons.description,
      Icons.summarize,
      Icons.support_agent,
      Icons.chat,
      Icons.notifications,
      Icons.alarm,
      Icons.folder,
      Icons.search,
      Icons.analytics,
      Icons.groups,
      Icons.admin_panel_settings,
      Icons.business,
      Icons.history_edu,
      Icons.privacy_tip,
      Icons.security,
      Icons.backup,
      Icons.settings,
    ];

    return icons[index % icons.length];
  }

  // OPEN MENU ITEM

  void _openMenuItem(String title) {
    Widget? page;

    switch (title) {
      case 'AI Assistance Chatbot':
        page = const AIChatbotPage();
        break;

      case 'Consultation Management':
        page = const ConsultationManagementPage();
        break;

      case 'Clinical Notes Management':
        page = const ClinicalNotesPage();
        break;

      case 'Prescription Management':
        page = const PrescriptionCreationPage();
        break;

      case 'Prescription Auditing':
        page = const PrescriptionAuditingPage();
        break;

      case 'Prescription History':
        page = const PrescriptionHistoryPage();
        break;

      case 'Treatment & Care Plan':
        page = const TreatmentPlansPage();
        break;

      case 'Follow-up Management':
        page = const FollowUpManagementPage();
        break;

      case 'Specialist Referral Management':
        page = const ReferralsPage();
        break;

      case 'Emergency Medical Information':
        page = const EmergencyInformationPage();
        break;

      case 'Patient Medical Records':
        page = const PatientRecordsPage();
        break;

      case 'Surgery History':
        page = const SurgeryHistoryPage();
        break;

      case 'Surgery & Procedure Management':
        page = const SurgeryProceduresPage();
        break;

      case 'Laboratory Report Management':
        page = const LabReportsPage();
        break;

      case 'Diagnostic Test Management':
        page = const DiagnosticTestsPage();
        break;

      case 'Medical Imaging Management':
        page = const MedicalImagingPage();
        break;

      case 'Document Management':
        page = const DocumentManagementPage();
        break;

      case 'Telemedicine & Video Consultation':
        page = const TelemedicinePage();
        break;

      case 'Patient Communication':
        page = const PatientMessagingPage();
        break;

      case 'Notifications & Reminders':
        page = const NotificationsPage();
        break;

      case 'Appointment Reminders':
        page = const AppointmentRemindersPage();
        break;

      case 'Record Search Assistant':
        page = const RecordSearchAssistantPage();
        break;

      case 'Payments & Billing':
        page = const BillingPage();
        break;

      case 'Online Payment Options':
        page = const OnlinePaymentsPage();
        break;

      case 'Payment History':
        page = const PaymentHistoryPage();
        break;

      case 'Insurance & Claim Management':
        page = const InsuranceManagementPage();
        break;

      case 'AI Patient History Summary':
        page = const PatientHistorySummarizerPage();
        break;

      case 'AI Clinical Documentation Assistant':
        page = const ClinicalDocumentationAssistantPage();
        break;

      case 'AI Appointment & Administrative Assistant':
        page = const AdministrativeAssistantPage();
        break;

      case 'Staff & Team Management':
        page = const StaffManagementPage();
        break;

      case 'Multi-Clinic Management':
        page = const MultiClinicManagementPage();
        break;

      case 'Reports & Analytics':
        page = const ReportsAnalyticsPage();
        break;

      case 'Privacy & Security':
        page = const PrivacyConsentPage();
        break;

      case 'Security':
        page = const SecurityPage();
        break;

      case 'Backup & Recovery':
        page = const BackupRecoveryPage();
        break;

      case 'Settings & System Administration':
        page = const SystemSettingsPage();
        break;

      case 'Dashboard':
        setState(() => selectedIndex = 0);
        return;

      case 'Patient Management':
        setState(() => selectedIndex = 1);
        return;

      case 'Appointment & Scheduling Management':
        setState(() => selectedIndex = 2);
        return;

      case 'Doctor Profile':
        setState(() => selectedIndex = 4);
        return;

      default:
        page = Scaffold(
          appBar: AppBar(
            title: Text(title),
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                '$title Screen\n\nThis module will be developed next.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
    }

    if (page != null && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => page!,
        ),
      );
    }
  }

  // DASHBOARD SCREEN

  Widget dashboardPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Welcome, Doctor 👋',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'Here is your clinic overview today.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.4,
          children: [
            statCard(
              'Patients',
              '${patients.length}',
              Icons.people,
              Colors.blue,
            ),
            statCard(
              'Appointments',
              '${appointments.length}',
              Icons.calendar_month,
              Colors.teal,
            ),
            statCard(
              'Pending Reports',
              '05',
              Icons.description,
              Colors.orange,
            ),
            statCard(
              'Revenue',
              '₹12,500',
              Icons.currency_rupee,
              Colors.green,
            ),
          ],
        ),
        const SizedBox(height: 25),
        sectionTitle("Today's Appointments"),
        const SizedBox(height: 10),
        ...appointments.take(3).map(
              (a) => appointmentTile(a),
        ),
        const SizedBox(height: 20),
        sectionTitle('Recent Patients'),
        ...patients.take(3).map(
              (p) => patientTile(p),
        ),
      ],
    );
  }

  // STAT CARD

  Widget statCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Card(
      elevation: 1,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: color, size: 28),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // PATIENT SCREEN

  Widget patientPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        sectionTitle('Patient Management'),
        const SizedBox(height: 15),
        ElevatedButton.icon(
          onPressed: addPatient,
          icon: const Icon(Icons.person_add),
          label: const Text('Add New Patient'),
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(14),
          ),
        ),
        const SizedBox(height: 15),
        ...patients.map((p) => patientTile(p)),
      ],
    );
  }

  Widget patientTile(Map<String, String> patient) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFD9F0F0),
          child: Icon(Icons.person, color: primaryColor),
        ),
        title: Text(
          patient['name']!,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Age: ${patient['age']} • ${patient['problem']}',
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
      ),
    );
  }

  // APPOINTMENT SCREEN

  Widget appointmentPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        sectionTitle('Appointment Management'),
        const SizedBox(height: 15),
        ElevatedButton.icon(
          onPressed: addAppointment,
          icon: const Icon(Icons.add),
          label: const Text('Add Appointment'),
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(14),
          ),
        ),
        const SizedBox(height: 15),
        ...appointments.map((a) => appointmentTile(a)),
      ],
    );
  }

  Widget appointmentTile(Map<String, String> appointment) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFD9F0F0),
          child: Icon(
            Icons.calendar_month,
            color: primaryColor,
          ),
        ),
        title: Text(appointment['name']!),
        subtitle: Text('Time: ${appointment['time']}'),
        trailing: Text(
          appointment['status']!,
          style: TextStyle(
            color: appointment['status'] == 'Confirmed'
                ? Colors.green
                : Colors.orange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // CHAT SCREEN

  Widget chatPage() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        sectionTitle('Patient Messages'),
        const SizedBox(height: 15),
        ...messages.map(
              (m) => Card(
            color: Colors.white,
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFD9F0F0),
                child: Icon(
                  Icons.person,
                  color: primaryColor,
                ),
              ),
              title: Text(m['name']!),
              subtitle: Text(m['message']!),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 16,
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: Text(m['name']!),
                    content: Text(m['message']!),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                        },
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  // PROFILE SCREEN

  Widget profilePage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 55,
          backgroundColor: Color(0xFFD9F0F0),
          child: Icon(
            Icons.person,
            size: 65,
            color: primaryColor,
          ),
        ),
        const SizedBox(height: 15),
        const Center(
          child: Text(
            'Dr. Doctor',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Center(
          child: Text(
            'General Physician',
            style: TextStyle(color: Colors.grey),
          ),
        ),
        const SizedBox(height: 25),
        profileTile(
          Icons.email,
          'Email',
          'doctor@careconnect.com',
        ),
        profileTile(
          Icons.phone,
          'Phone',
          '+91 9876543210',
        ),
        profileTile(
          Icons.local_hospital,
          'Hospital',
          'CareConnect Hospital',
        ),
        profileTile(
          Icons.location_on,
          'Address',
          'New Delhi, India',
        ),
        profileTile(
          Icons.medical_services,
          'Specialization',
          'General Medicine',
        ),
      ],
    );
  }

  Widget profileTile(
      IconData icon,
      String title,
      String value,
      ) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: Icon(icon, color: primaryColor),
        title: Text(title),
        subtitle: Text(value),
        trailing: const Icon(Icons.edit, size: 18),
      ),
    );
  }

  // COMMON SECTION TITLE

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // ADD PATIENT

  void addPatient() {
    final name = TextEditingController();
    final age = TextEditingController();
    final problem = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add New Patient'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'Patient Name',
                ),
              ),
              TextField(
                controller: age,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Age',
                ),
              ),
              TextField(
                controller: problem,
                decoration: const InputDecoration(
                  labelText: 'Problem',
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
            onPressed: () {
              if (name.text.trim().isEmpty) return;

              setState(() {
                patients.add({
                  'name': name.text.trim(),
                  'age': age.text.trim(),
                  'problem': problem.text.trim(),
                });
              });

              name.dispose();
              age.dispose();
              problem.dispose();

              Navigator.pop(dialogContext);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  // ADD APPOINTMENT

  void addAppointment() {
    final name = TextEditingController();
    final time = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Appointment'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'Patient Name',
                ),
              ),
              TextField(
                controller: time,
                decoration: const InputDecoration(
                  labelText: 'Appointment Time',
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
            onPressed: () {
              if (name.text.trim().isEmpty) return;

              setState(() {
                appointments.add({
                  'name': name.text.trim(),
                  'time': time.text.trim(),
                  'status': 'Pending',
                });
              });

              name.dispose();
              time.dispose();

              Navigator.pop(dialogContext);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// EMERGENCY INFORMATION PAGE
// =====================================================

class EmergencyInformationPage extends StatefulWidget {
  const EmergencyInformationPage({super.key});

  @override
  State<EmergencyInformationPage> createState() =>
      _EmergencyInformationPageState();
}

class _EmergencyInformationPageState
    extends State<EmergencyInformationPage> {
  static const Color primaryColor = Color(0xFF087F8C);
  static const Color backgroundColor = Color(0xFFF4F8FA);

  final List<Map<String, dynamic>> emergencyContacts = [
    {
      'name': 'Ambulance',
      'number': '108',
      'icon': Icons.local_hospital,
      'color': Colors.red,
    },
    {
      'name': 'Police',
      'number': '112',
      'icon': Icons.local_police,
      'color': Colors.blue,
    },
    {
      'name': 'Fire Brigade',
      'number': '101',
      'icon': Icons.local_fire_department,
      'color': Colors.orange,
    },
  ];

  final List<Map<String, String>> emergencyPatients = [
    {
      'name': 'Rahul Sharma',
      'condition': 'Severe Fever',
      'blood': 'B+',
      'phone': '9876543210',
      'status': 'Critical',
    },
    {
      'name': 'Priya Verma',
      'condition': 'Breathing Problem',
      'blood': 'O+',
      'phone': '9876543211',
      'status': 'Urgent',
    },
    {
      'name': 'Amit Kumar',
      'condition': 'High Blood Pressure',
      'blood': 'A+',
      'phone': '9876543212',
      'status': 'Under Observation',
    },
  ];

  void showEmergencyDetails(Map<String, String> patient) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text('Emergency Patient Details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Patient: ${patient['name']}'),
              const SizedBox(height: 10),
              Text('Condition: ${patient['condition']}'),
              const SizedBox(height: 10),
              Text('Blood Group: ${patient['blood']}'),
              const SizedBox(height: 10),
              Text('Phone: ${patient['phone']}'),
              const SizedBox(height: 10),
              Text('Status: ${patient['status']}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget buildEmergencyContact(Map<String, dynamic> contact) {
    final Color contactColor = contact['color'] as Color;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: contactColor.withOpacity(0.12),
          child: Icon(
            contact['icon'] as IconData,
            color: contactColor,
          ),
        ),
        title: Text(
          contact['name'] as String,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          contact['number'] as String,
          style: const TextStyle(fontSize: 16),
        ),
        trailing: const Icon(
          Icons.phone_in_talk,
          color: primaryColor,
        ),
      ),
    );
  }

  Widget buildPatientCard(Map<String, String> patient) {
    final status = patient['status'] ?? 'Unknown';

    final statusColor = status == 'Critical'
        ? Colors.red
        : status == 'Urgent'
        ? Colors.orange
        : Colors.blue;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFFE0F2F1),
                  child: Icon(
                    Icons.person,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    patient['name'] ?? '',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.12),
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
            const Divider(height: 24),
            Text('Condition: ${patient['condition']}'),
            const SizedBox(height: 7),
            Text('Blood Group: ${patient['blood']}'),
            const SizedBox(height: 7),
            Text('Phone: ${patient['phone']}'),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => showEmergencyDetails(patient),
                icon: const Icon(Icons.visibility),
                label: const Text('View Emergency Details'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Emergency Information',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF087F8C),
                      Color(0xFF13A6A0),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.health_and_safety,
                      color: Colors.white,
                      size: 38,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Emergency Medical Support',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Important emergency contacts and patient information.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Emergency Contacts',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...emergencyContacts.map(buildEmergencyContact),
              const SizedBox(height: 15),
              const Text(
                'Emergency Patients',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...emergencyPatients.map(buildPatientCard),
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.orange.shade200,
                  ),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.orange,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'This is demo information. In a real emergency, '
                            'contact local emergency services immediately. '
                            'Patient details shown here are sample data.',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
