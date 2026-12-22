
import 'package:flutter/material.dart';

class BackupRecoveryPage extends StatefulWidget {
  const BackupRecoveryPage({super.key});

  @override
  State<BackupRecoveryPage> createState() =>
      _BackupRecoveryPageState();
}

class _BackupRecoveryPageState extends State<BackupRecoveryPage> {
  static const Color primaryColor = Color(0xFF087F8C);

  bool automaticBackup = true;
  bool includePatientRecords = true;
  bool includeAppointments = true;
  bool includePrescriptions = true;
  bool includeReports = true;

  String backupStatus = 'Ready';
  String lastBackup = 'Not backed up yet';

  final List<Map<String, String>> backupHistory = [];

  void createBackup() {
    if (!includePatientRecords &&
        !includeAppointments &&
        !includePrescriptions &&
        !includeReports) {
      showMessage('Please select at least one data category.');
      return;
    }

    setState(() {
      backupStatus = 'Demo backup completed';
      lastBackup = 'Just now';

      backupHistory.insert(0, {
        'name': 'CareConnect Backup',
        'date': DateTime.now().toString().substring(0, 16),
        'status': 'Demo Completed',
      });
    });

    showMessage(
      'Demo backup created. Connect secure storage for real backup.',
    );
  }

  void restoreBackup(String backupName) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Restore Backup?'),
        content: Text(
          'Do you want to restore "$backupName"? '
              'This demo does not modify any patient data.',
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
              Navigator.pop(dialogContext);
              showMessage(
                'Demo only: Connect secure recovery service to restore data.',
              );
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget backupOption(
      String title,
      String subtitle,
      IconData icon,
      bool value,
      ValueChanged<bool> onChanged,
      ) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeThumbColor: primaryColor,
        secondary: Icon(icon, color: primaryColor),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12),
        ),
      ),
    );
  }

  Widget infoCard(
      String title,
      String value,
      IconData icon,
      ) {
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
            Icon(icon, color: primaryColor, size: 28),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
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
      backgroundColor: const Color(0xFFF4F8FA),
      appBar: AppBar(
        title: const Text('Backup & Recovery'),
        backgroundColor: primaryColor,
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
                color: primaryColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.cloud_sync,
                    color: Colors.white,
                    size: 42,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Backup & Recovery Center',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Protect your clinic data and manage recovery.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Backup Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                infoCard(
                  'Backup Status',
                  backupStatus,
                  Icons.cloud_done,
                ),
                const SizedBox(width: 10),
                infoCard(
                  'Last Backup',
                  lastBackup,
                  Icons.access_time,
                ),
              ],
            ),

            const SizedBox(height: 22),

            const Text(
              'Backup Settings',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            backupOption(
              'Automatic Backup',
              'Enable scheduled backups.',
              Icons.autorenew,
              automaticBackup,
                  (v) => setState(() => automaticBackup = v),
            ),

            const SizedBox(height: 12),

            const Text(
              'Select Data to Backup',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            backupOption(
              'Patient Records',
              'Patient details and medical records.',
              Icons.people,
              includePatientRecords,
                  (v) => setState(() => includePatientRecords = v),
            ),

            backupOption(
              'Appointments',
              'Appointment and scheduling data.',
              Icons.calendar_month,
              includeAppointments,
                  (v) => setState(() => includeAppointments = v),
            ),

            backupOption(
              'Prescriptions',
              'Prescription and medication records.',
              Icons.medication,
              includePrescriptions,
                  (v) => setState(() => includePrescriptions = v),
            ),

            backupOption(
              'Reports & Documents',
              'Medical reports and documents.',
              Icons.folder,
              includeReports,
                  (v) => setState(() => includeReports = v),
            ),

            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: createBackup,
                icon: const Icon(Icons.cloud_upload),
                label: const Text(
                  'Create Backup Now',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Backup History',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            if (backupHistory.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.cloud_off,
                      size: 38,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 8),
                    Text('No backup history available'),
                  ],
                ),
              )
            else
              ...backupHistory.map(
                    (backup) => Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: const Icon(
                      Icons.backup,
                      color: primaryColor,
                    ),
                    title: Text(backup['name']!),
                    subtitle: Text(
                      '${backup['date']}\n${backup['status']}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.restore,
                        color: primaryColor,
                      ),
                      onPressed: () =>
                          restoreBackup(backup['name']!),
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.warning_amber,
                    color: Colors.orange,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Patient information is sensitive. Use encrypted '
                          'storage, access controls and verified recovery '
                          'procedures for real backups.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

