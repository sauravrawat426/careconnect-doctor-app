
import 'package:flutter/material.dart';

const Color staffPrimary = Color(0xFF087F8C);
const Color staffBackground = Color(0xFFF4F8FA);

class StaffManagementPage extends StatefulWidget {
  const StaffManagementPage({super.key});

  @override
  State<StaffManagementPage> createState() =>
      _StaffManagementPageState();
}

class _StaffManagementPageState extends State<StaffManagementPage> {
  final TextEditingController searchController =
  TextEditingController();

  final List<Map<String, dynamic>> staffList = [
    {
      'name': 'Amit Sharma',
      'role': 'Receptionist',
      'email': 'amit@gmail.com',
      'phone': '9876543210',
      'active': true,
    },
    {
      'name': 'Priya Verma',
      'role': 'Nurse',
      'email': 'priya@gmail.com',
      'phone': '9876543211',
      'active': true,
    },
    {
      'name': 'Rahul Singh',
      'role': 'Lab Technician',
      'email': 'rahul@gmail.com',
      'phone': '9876543212',
      'active': false,
    },
    {
      'name': 'Neha Gupta',
      'role': 'Accountant',
      'email': 'neha@gmail.com',
      'phone': '9876543213',
      'active': true,
    },
  ];

  String searchText = '';
  String selectedFilter = 'All';

  List<Map<String, dynamic>> get filteredStaff {
    return staffList.where((staff) {
      final matchesSearch =
          staff['name'].toString().toLowerCase().contains(
            searchText.toLowerCase(),
          ) ||
              staff['role'].toString().toLowerCase().contains(
                searchText.toLowerCase(),
              );

      final matchesFilter = selectedFilter == 'All' ||
          (selectedFilter == 'Active' && staff['active']) ||
          (selectedFilter == 'Inactive' && !staff['active']);

      return matchesSearch && matchesFilter;
    }).toList();
  }

  int get activeCount =>
      staffList.where((staff) => staff['active'] == true).length;

  void showAddStaffDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();
    String role = 'Receptionist';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add New Staff'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: role,
                      decoration: const InputDecoration(
                        labelText: 'Staff Role',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        'Receptionist',
                        'Nurse',
                        'Lab Technician',
                        'Accountant',
                        'Pharmacist',
                        'Other',
                      ].map((item) {
                        return DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setDialogState(() {
                          role = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email Address',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        prefixIcon: Icon(Icons.phone_outlined),
                        border: OutlineInputBorder(),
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
                    backgroundColor: staffPrimary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (nameController.text.trim().isEmpty ||
                        emailController.text.trim().isEmpty ||
                        phoneController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please fill all fields'),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      staffList.add({
                        'name': nameController.text.trim(),
                        'role': role,
                        'email': emailController.text.trim(),
                        'phone': phoneController.text.trim(),
                        'active': true,
                      });
                    });

                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Staff added successfully'),
                      ),
                    );
                  },
                  child: const Text('Add Staff'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void showStaffDetails(Map<String, dynamic> staff) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(staff['name']),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Role: ${staff['role']}'),
              const SizedBox(height: 10),
              Text('Email: ${staff['email']}'),
              const SizedBox(height: 10),
              Text('Phone: ${staff['phone']}'),
              const SizedBox(height: 10),
              Text(
                'Status: ${staff['active'] ? 'Active' : 'Inactive'}',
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

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final staff = filteredStaff;

    return Scaffold(
      backgroundColor: staffBackground,
      appBar: AppBar(
        title: const Text(
          'Staff Management',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: staffPrimary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: showAddStaffDialog,
        backgroundColor: staffPrimary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text('Add Staff'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _summaryCard(
                    'Total Staff',
                    '${staffList.length}',
                    Icons.groups,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _summaryCard(
                    'Active Staff',
                    '$activeCount',
                    Icons.verified_user,
                    Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            const Text(
              'Team Members',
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
                hintText: 'Search staff by name or role...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 14),

            Wrap(
              spacing: 8,
              children: ['All', 'Active', 'Inactive'].map((filter) {
                final selected = selectedFilter == filter;

                return ChoiceChip(
                  label: Text(filter),
                  selected: selected,
                  selectedColor: staffPrimary.withOpacity(0.18),
                  onSelected: (_) {
                    setState(() {
                      selectedFilter = filter;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            if (staff.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('No staff members found'),
                ),
              ),

            ...staff.map((member) {
              final isActive = member['active'] as bool;

              return Card(
                color: Colors.white,
                elevation: 1,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor:
                            staffPrimary.withOpacity(0.12),
                            child: Text(
                              member['name'][0].toUpperCase(),
                              style: const TextStyle(
                                color: staffPrimary,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  member['name'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  member['role'],
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'details') {
                                showStaffDetails(member);
                              } else if (value == 'toggle') {
                                setState(() {
                                  member['active'] = !isActive;
                                });
                              } else if (value == 'delete') {
                                setState(() {
                                  staffList.remove(member);
                                });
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
                                      ? 'Deactivate Staff'
                                      : 'Activate Staff',
                                ),
                              ),
                              const PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete Staff'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Divider(height: 1),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(
                            Icons.email_outlined,
                            size: 16,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              member['email'],
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                          Icon(
                            Icons.phone_outlined,
                            size: 16,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            member['phone'],
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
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
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () => showStaffDetails(member),
                            child: const Text('View Details'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 70),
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 25),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 23,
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
}

