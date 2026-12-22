
import 'package:flutter/material.dart';

const Color clinicPrimary = Color(0xFF087F8C);
const Color clinicBackground = Color(0xFFF4F8FA);

class MultiClinicManagementPage extends StatefulWidget {
  const MultiClinicManagementPage({super.key});

  @override
  State<MultiClinicManagementPage> createState() =>
      _MultiClinicManagementPageState();
}

class _MultiClinicManagementPageState
    extends State<MultiClinicManagementPage> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> clinics = [
    {
      'name': 'CareConnect Main Clinic',
      'address': 'Sector 18, Noida, Uttar Pradesh',
      'phone': '9876543210',
      'email': 'main@careconnect.com',
      'manager': 'Amit Sharma',
      'doctors': 8,
      'patients': 450,
      'active': true,
      'type': 'Main Branch',
    },
    {
      'name': 'CareConnect City Clinic',
      'address': 'Connaught Place, New Delhi',
      'phone': '9876543211',
      'email': 'city@careconnect.com',
      'manager': 'Priya Verma',
      'doctors': 5,
      'patients': 280,
      'active': true,
      'type': 'Branch Clinic',
    },
    {
      'name': 'CareConnect Health Centre',
      'address': 'Gurugram, Haryana',
      'phone': '9876543212',
      'email': 'health@careconnect.com',
      'manager': 'Rahul Singh',
      'doctors': 3,
      'patients': 120,
      'active': false,
      'type': 'Branch Clinic',
    },
  ];

  String searchText = '';
  String selectedFilter = 'All';

  List<Map<String, dynamic>> get filteredClinics {
    return clinics.where((clinic) {
      final matchesSearch =
          clinic['name'].toString().toLowerCase().contains(
            searchText.toLowerCase(),
          ) ||
              clinic['address'].toString().toLowerCase().contains(
                searchText.toLowerCase(),
              );

      final matchesFilter = selectedFilter == 'All' ||
          (selectedFilter == 'Active' && clinic['active'] == true) ||
          (selectedFilter == 'Inactive' && clinic['active'] == false);

      return matchesSearch && matchesFilter;
    }).toList();
  }

  int get activeCount =>
      clinics.where((clinic) => clinic['active'] == true).length;

  int get totalDoctors =>
      clinics.fold(0, (sum, clinic) => sum + (clinic['doctors'] as int));

  int get totalPatients =>
      clinics.fold(0, (sum, clinic) => sum + (clinic['patients'] as int));

  void showAddClinicDialog() {
    final nameController = TextEditingController();
    final addressController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    final managerController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add New Clinic'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dialogField(nameController, 'Clinic Name', Icons.local_hospital),
                const SizedBox(height: 12),
                _dialogField(addressController, 'Clinic Address', Icons.location_on),
                const SizedBox(height: 12),
                _dialogField(
                  phoneController,
                  'Phone Number',
                  Icons.phone,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                _dialogField(
                  emailController,
                  'Email Address',
                  Icons.email,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                _dialogField(managerController, 'Clinic Manager', Icons.person),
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
                backgroundColor: clinicPrimary,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    addressController.text.trim().isEmpty ||
                    phoneController.text.trim().isEmpty ||
                    emailController.text.trim().isEmpty ||
                    managerController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please fill all fields'),
                    ),
                  );
                  return;
                }

                setState(() {
                  clinics.add({
                    'name': nameController.text.trim(),
                    'address': addressController.text.trim(),
                    'phone': phoneController.text.trim(),
                    'email': emailController.text.trim(),
                    'manager': managerController.text.trim(),
                    'doctors': 0,
                    'patients': 0,
                    'active': true,
                    'type': 'Branch Clinic',
                  });
                });

                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Clinic added successfully'),
                  ),
                );
              },
              child: const Text('Add Clinic'),
            ),
          ],
        );
      },
    );
  }

  Widget _dialogField(
      TextEditingController controller,
      String label,
      IconData icon, {
        TextInputType keyboardType = TextInputType.text,
      }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }

  void showClinicDetails(Map<String, dynamic> clinic) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(clinic['name']),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _detailRow('Branch Type', clinic['type']),
              _detailRow('Address', clinic['address']),
              _detailRow('Manager', clinic['manager']),
              _detailRow('Phone', clinic['phone']),
              _detailRow('Email', clinic['email']),
              _detailRow('Doctors', '${clinic['doctors']}'),
              _detailRow('Patients', '${clinic['patients']}'),
              _detailRow(
                'Status',
                clinic['active'] ? 'Active' : 'Inactive',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  void deleteClinic(Map<String, dynamic> clinic) {
    if (clinic['type'] == 'Main Branch') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Main clinic cannot be deleted'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Clinic?'),
        content: Text('Are you sure you want to delete ${clinic['name']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                clinics.remove(clinic);
              });
              Navigator.pop(dialogContext);
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final clinicList = filteredClinics;

    return Scaffold(
      backgroundColor: clinicBackground,
      appBar: AppBar(
        backgroundColor: clinicPrimary,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Multi-Clinic Management',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: showAddClinicDialog,
        backgroundColor: clinicPrimary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_business),
        label: const Text('Add Clinic'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.55,
              children: [
                _summaryCard(
                  'Total Clinics',
                  '${clinics.length}',
                  Icons.apartment,
                  Colors.blue,
                ),
                _summaryCard(
                  'Active Clinics',
                  '$activeCount',
                  Icons.verified,
                  Colors.green,
                ),
                _summaryCard(
                  'Total Doctors',
                  '$totalDoctors',
                  Icons.medical_services,
                  Colors.purple,
                ),
                _summaryCard(
                  'Total Patients',
                  '$totalPatients',
                  Icons.people,
                  Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 22),

            const Text(
              'Clinic Branches',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF183B45),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search clinic or location...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 8,
              children: ['All', 'Active', 'Inactive'].map((filter) {
                return ChoiceChip(
                  label: Text(filter),
                  selected: selectedFilter == filter,
                  selectedColor: clinicPrimary.withOpacity(0.18),
                  onSelected: (_) {
                    setState(() {
                      selectedFilter = filter;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            if (clinicList.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text('No clinics found'),
                ),
              ),

            ...clinicList.map((clinic) {
              final isActive = clinic['active'] as bool;

              return Card(
                color: Colors.white,
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 48,
                            width: 48,
                            decoration: BoxDecoration(
                              color: clinicPrimary.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Icon(
                              Icons.local_hospital,
                              color: clinicPrimary,
                              size: 27,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  clinic['name'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  clinic['type'],
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'details') {
                                showClinicDetails(clinic);
                              } else if (value == 'toggle') {
                                setState(() {
                                  clinic['active'] = !isActive;
                                });
                              } else if (value == 'delete') {
                                deleteClinic(clinic);
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: 'details',
                                child: Text('View Details'),
                              ),
                              PopupMenuItem(
                                value: 'toggle',
                                child: Text(
                                  isActive
                                      ? 'Deactivate Clinic'
                                      : 'Activate Clinic',
                                ),
                              ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete Clinic'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 17,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              clinic['address'],
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _clinicCount(
                            Icons.medical_services_outlined,
                            '${clinic['doctors']} Doctors',
                          ),
                          const SizedBox(width: 15),
                          _clinicCount(
                            Icons.people_outline,
                            '${clinic['patients']} Patients',
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? Colors.green.withOpacity(0.10)
                                  : Colors.red.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isActive ? 'Active' : 'Inactive',
                              style: TextStyle(
                                color: isActive
                                    ? Colors.green.shade700
                                    : Colors.red.shade700,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () => showClinicDetails(clinic),
                            child: const Text('View Details'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 75),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _clinicCount(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: clinicPrimary),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}

