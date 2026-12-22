
import 'package:flutter/material.dart';

class SystemSettingsPage extends StatefulWidget {
  const SystemSettingsPage({super.key});

  @override
  State<SystemSettingsPage> createState() =>
      _SystemSettingsPageState();
}

class _SystemSettingsPageState extends State<SystemSettingsPage> {
  static const Color primaryColor = Color(0xFF087F8C);

  bool notifications = true;
  bool emailAlerts = true;
  bool appointmentAlerts = true;
  bool soundEnabled = true;
  bool darkMode = false;
  bool autoSave = true;
  bool privacyProtection = true;

  String selectedLanguage = 'English';
  String selectedTheme = 'System Default';
  String selectedTimeZone = 'India (IST)';

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget settingsSwitch({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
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
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12),
        ),
      ),
    );
  }

  Widget settingsDropdown({
    required String title,
    required String subtitle,
    required IconData icon,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: primaryColor),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: DropdownButton<String>(
          value: value,
          underline: const SizedBox(),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: const TextStyle(fontSize: 12),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget settingsAction({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: primaryColor),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
        onTap: onTap,
      ),
    );
  }

  void showAboutApp() {
    showAboutDialog(
      context: context,
      applicationName: 'CareConnect Doctor',
      applicationVersion: '1.0.0',
      applicationLegalese: 'CareConnect Healthcare Application',
      children: const [
        SizedBox(height: 12),
        Text(
          'A doctor management application for patient records, '
              'appointments and healthcare workflows.',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FA),
      appBar: AppBar(
        title: const Text('System Settings'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              showMessage('Settings are currently demo settings.');
            },
            icon: const Icon(Icons.info_outline),
          ),
        ],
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
                    Icons.settings_suggest,
                    color: Colors.white,
                    size: 42,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Application Settings',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Customize your CareConnect Doctor experience.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'General Preferences',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            settingsDropdown(
              title: 'App Language',
              subtitle: 'Choose application language',
              icon: Icons.language,
              value: selectedLanguage,
              items: ['English', 'Hindi'],
              onChanged: (value) {
                if (value != null) {
                  setState(() => selectedLanguage = value);
                }
              },
            ),

            settingsDropdown(
              title: 'Theme',
              subtitle: 'Choose application theme preference',
              icon: Icons.palette,
              value: selectedTheme,
              items: ['System Default', 'Light', 'Dark'],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedTheme = value;
                    darkMode = value == 'Dark';
                  });
                }
              },
            ),

            settingsDropdown(
              title: 'Time Zone',
              subtitle: 'Select your local time zone',
              icon: Icons.access_time,
              value: selectedTimeZone,
              items: [
                'India (IST)',
                'UTC',
                'UK (GMT)',
                'USA (EST)',
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => selectedTimeZone = value);
                }
              },
            ),

            const SizedBox(height: 18),

            const Text(
              'Notification Settings',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            settingsSwitch(
              title: 'Push Notifications',
              subtitle: 'Receive application notifications.',
              icon: Icons.notifications_active,
              value: notifications,
              onChanged: (v) =>
                  setState(() => notifications = v),
            ),

            settingsSwitch(
              title: 'Email Alerts',
              subtitle: 'Receive important alerts by email.',
              icon: Icons.email,
              value: emailAlerts,
              onChanged: (v) =>
                  setState(() => emailAlerts = v),
            ),

            settingsSwitch(
              title: 'Appointment Alerts',
              subtitle: 'Receive appointment updates and reminders.',
              icon: Icons.calendar_month,
              value: appointmentAlerts,
              onChanged: (v) =>
                  setState(() => appointmentAlerts = v),
            ),

            settingsSwitch(
              title: 'Sound',
              subtitle: 'Enable notification sounds.',
              icon: Icons.volume_up,
              value: soundEnabled,
              onChanged: (v) =>
                  setState(() => soundEnabled = v),
            ),

            const SizedBox(height: 18),

            const Text(
              'Application Preferences',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            settingsSwitch(
              title: 'Dark Mode',
              subtitle: 'Select dark appearance preference.',
              icon: Icons.dark_mode,
              value: darkMode,
              onChanged: (v) {
                setState(() {
                  darkMode = v;
                  selectedTheme = v ? 'Dark' : 'Light';
                });
              },
            ),

            settingsSwitch(
              title: 'Auto Save',
              subtitle: 'Enable automatic saving preference.',
              icon: Icons.save,
              value: autoSave,
              onChanged: (v) =>
                  setState(() => autoSave = v),
            ),

            settingsSwitch(
              title: 'Privacy Protection',
              subtitle: 'Enable privacy protection preference.',
              icon: Icons.privacy_tip,
              value: privacyProtection,
              onChanged: (v) =>
                  setState(() => privacyProtection = v),
            ),

            const SizedBox(height: 18),

            const Text(
              'System Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            settingsAction(
              title: 'About CareConnect',
              subtitle: 'Application information and version',
              icon: Icons.info_outline,
              onTap: showAboutApp,
            ),

            settingsAction(
              title: 'Help & Support',
              subtitle: 'Get assistance with the application',
              icon: Icons.help_outline,
              onTap: () {
                showMessage('Help & Support page will be connected next.');
              },
            ),

            settingsAction(
              title: 'Reset Preferences',
              subtitle: 'Restore default settings',
              icon: Icons.restart_alt,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (dialogContext) => AlertDialog(
                    title: const Text('Reset Settings?'),
                    content: const Text(
                      'Do you want to restore default preferences?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(dialogContext),
                        child: const Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            notifications = true;
                            emailAlerts = true;
                            appointmentAlerts = true;
                            soundEnabled = true;
                            darkMode = false;
                            autoSave = true;
                            privacyProtection = true;
                            selectedLanguage = 'English';
                            selectedTheme = 'System Default';
                            selectedTimeZone = 'India (IST)';
                          });

                          Navigator.pop(dialogContext);
                          showMessage('Default preferences restored.');
                        },
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {
                  showMessage(
                    'Demo settings updated successfully.',
                  );
                },
                icon: const Icon(Icons.save),
                label: const Text(
                  'Save Settings',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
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

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

