
import 'package:flutter/material.dart';

class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});

  @override
  State<SecurityPage> createState() => _SecurityPageState();
}

class _SecurityPageState extends State<SecurityPage> {
  static const Color primaryColor = Color(0xFF087F8C);

  bool twoFactor = true;
  bool biometric = false;
  bool loginAlerts = true;
  bool autoLogout = true;
  bool sessionProtection = true;

  Widget securitySwitch({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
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

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void changePassword() {
    final oldPassword = TextEditingController();
    final newPassword = TextEditingController();
    final confirmPassword = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Change Password'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: oldPassword,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Current Password',
                  ),
                ),
                TextField(
                  controller: newPassword,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'New Password',
                  ),
                ),
                TextField(
                  controller: confirmPassword,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Confirm New Password',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                oldPassword.dispose();
                newPassword.dispose();
                confirmPassword.dispose();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (oldPassword.text.isEmpty ||
                    newPassword.text.isEmpty ||
                    confirmPassword.text.isEmpty) {
                  showMessage('Please fill all password fields');
                  return;
                }

                if (newPassword.text.length < 8) {
                  showMessage('Password must be at least 8 characters');
                  return;
                }

                if (newPassword.text != confirmPassword.text) {
                  showMessage('New passwords do not match');
                  return;
                }

                Navigator.pop(dialogContext);
                oldPassword.dispose();
                newPassword.dispose();
                confirmPassword.dispose();

                showMessage(
                  'Demo only: Connect authentication backend to change password.',
                );
              },
              child: const Text('Update Password'),
            ),
          ],
        );
      },
    );
  }

  Widget securityAction({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: Icon(icon, color: primaryColor),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FA),
      appBar: AppBar(
        title: const Text('Security'),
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
                    Icons.shield_outlined,
                    color: Colors.white,
                    size: 42,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Account Security Center',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Protect your account and patient information.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Security Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _statusCard(
                    '2-Step Verification',
                    twoFactor ? 'Enabled' : 'Disabled',
                    Icons.verified_user,
                    twoFactor,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _statusCard(
                    'Login Alerts',
                    loginAlerts ? 'Enabled' : 'Disabled',
                    Icons.notifications_active,
                    loginAlerts,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22),

            const Text(
              'Login Protection',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            securitySwitch(
              title: 'Two-Factor Authentication',
              subtitle: 'Require a second verification step during login.',
              icon: Icons.security,
              value: twoFactor,
              onChanged: (v) => setState(() => twoFactor = v),
            ),

            securitySwitch(
              title: 'Biometric Login',
              subtitle: 'Use fingerprint or face authentication.',
              icon: Icons.fingerprint,
              value: biometric,
              onChanged: (v) => setState(() => biometric = v),
            ),

            securitySwitch(
              title: 'Login Alerts',
              subtitle: 'Receive alerts about account login activity.',
              icon: Icons.notifications_active,
              value: loginAlerts,
              onChanged: (v) => setState(() => loginAlerts = v),
            ),

            securitySwitch(
              title: 'Automatic Logout',
              subtitle: 'Enable automatic logout after inactivity.',
              icon: Icons.timer,
              value: autoLogout,
              onChanged: (v) => setState(() => autoLogout = v),
            ),

            securitySwitch(
              title: 'Session Protection',
              subtitle: 'Protect active account sessions.',
              icon: Icons.lock_clock,
              value: sessionProtection,
              onChanged: (v) => setState(() => sessionProtection = v),
            ),

            const SizedBox(height: 20),

            const Text(
              'Account Security',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            securityAction(
              title: 'Change Password',
              subtitle: 'Update your account password.',
              icon: Icons.password,
              onTap: changePassword,
            ),

            securityAction(
              title: 'Active Sessions',
              subtitle: 'View devices where your account is signed in.',
              icon: Icons.devices,
              onTap: () {
                showMessage(
                  'Connect authentication backend to view active sessions.',
                );
              },
            ),

            securityAction(
              title: 'Security Activity',
              subtitle: 'Review account security events.',
              icon: Icons.history,
              onTap: () {
                showMessage(
                  'Security activity history will appear here.',
                );
              },
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber, color: Colors.orange),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Never share your password or patient login details. '
                          'Use authorized accounts only.',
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

  Widget _statusCard(
      String title,
      String status,
      IconData icon,
      bool enabled,
      ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primaryColor, size: 28),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            status,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: enabled ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}

