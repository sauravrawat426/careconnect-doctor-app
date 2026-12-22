
import 'package:flutter/material.dart';

class PrivacyConsentPage extends StatefulWidget {
  const PrivacyConsentPage({super.key});

  @override
  State<PrivacyConsentPage> createState() =>
      _PrivacyConsentPageState();
}

class _PrivacyConsentPageState extends State<PrivacyConsentPage> {
  static const Color primaryColor = Color(0xFF087F8C);

  bool treatmentConsent = false;
  bool dataSharing = false;
  bool medicalRecords = false;
  bool privacyPolicy = false;
  bool communicationConsent = false;

  final TextEditingController patientNameController =
  TextEditingController();

  final TextEditingController patientIdController =
  TextEditingController();

  void saveConsent() {
    if (patientNameController.text.trim().isEmpty ||
        patientIdController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter patient name and ID'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Consent information saved in this demo!'),
        backgroundColor: primaryColor,
      ),
    );
  }

  Widget consentTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required IconData icon,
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

  @override
  void dispose() {
    patientNameController.dispose();
    patientIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FA),
      appBar: AppBar(
        title: const Text('Privacy & Consent'),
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
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.verified_user,
                      color: Colors.white, size: 35),
                  SizedBox(height: 12),
                  Text(
                    'Patient Privacy & Consent',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Manage patient permissions and consent preferences.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Patient Information',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: patientNameController,
              decoration: InputDecoration(
                labelText: 'Patient Name',
                prefixIcon: const Icon(Icons.person),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: patientIdController,
              decoration: InputDecoration(
                labelText: 'Patient ID',
                prefixIcon: const Icon(Icons.badge),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Consent Permissions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            consentTile(
              title: 'Treatment Consent',
              subtitle: 'Permission for proposed medical treatment.',
              value: treatmentConsent,
              icon: Icons.medical_services,
              onChanged: (v) =>
                  setState(() => treatmentConsent = v),
            ),

            consentTile(
              title: 'Data Sharing Permission',
              subtitle: 'Permission to share records with authorized providers.',
              value: dataSharing,
              icon: Icons.share,
              onChanged: (v) =>
                  setState(() => dataSharing = v),
            ),

            consentTile(
              title: 'Medical Records Access',
              subtitle: 'Permission for authorized staff to access records.',
              value: medicalRecords,
              icon: Icons.folder_shared,
              onChanged: (v) =>
                  setState(() => medicalRecords = v),
            ),

            consentTile(
              title: 'Privacy Policy Acknowledgement',
              subtitle: 'Patient acknowledges the privacy policy.',
              value: privacyPolicy,
              icon: Icons.policy,
              onChanged: (v) =>
                  setState(() => privacyPolicy = v),
            ),

            consentTile(
              title: 'Communication Consent',
              subtitle: 'Permission to receive appointment-related messages.',
              value: communicationConsent,
              icon: Icons.message,
              onChanged: (v) =>
                  setState(() => communicationConsent = v),
            ),

            const SizedBox(height: 16),

            Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.privacy_tip,
                  color: primaryColor,
                ),
                title: const Text(
                  'Privacy Policy',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Review how patient information is handled.',
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Privacy Policy'),
                      content: const SingleChildScrollView(
                        child: Text(
                          'Patient information should be collected '
                              'and used only for authorized healthcare purposes. '
                              'Access should be restricted to authorized users. '
                              'Patient consent and applicable legal requirements '
                              'must be respected.',
                        ),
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
            ),

            const SizedBox(height: 22),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: saveConsent,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Save Consent',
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

