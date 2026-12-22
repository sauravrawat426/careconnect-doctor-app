
import 'package:flutter/material.dart';

class DocumentManagementPage extends StatefulWidget {
  const DocumentManagementPage({super.key});

  @override
  State<DocumentManagementPage> createState() =>
      _DocumentManagementPageState();
}

class _DocumentManagementPageState
    extends State<DocumentManagementPage> {
  static const Color primaryColor = Color(0xFF087F8C);
  static const Color backgroundColor = Color(0xFFF4F8FA);

  final TextEditingController searchController = TextEditingController();

  String selectedCategory = 'All';

  final List<String> categories = [
    'All',
    'Medical Report',
    'Prescription',
    'Lab Report',
    'Insurance',
    'Other',
  ];

  final List<Map<String, String>> documents = [
    {
      'name': 'Patient Medical Report',
      'patient': 'Rahul Sharma',
      'category': 'Medical Report',
      'date': '22 Dec 2026',
      'status': 'Approved',
      'description': 'Patient general medical examination report.',
    },
    {
      'name': 'Prescription Document',
      'patient': 'Priya Singh',
      'category': 'Prescription',
      'date': '21 Dec 2026',
      'status': 'Pending',
      'description': 'Patient prescription record.',
    },
    {
      'name': 'Blood Test Report',
      'patient': 'Amit Kumar',
      'category': 'Lab Report',
      'date': '20 Dec 2026',
      'status': 'Approved',
      'description': 'Complete blood test report.',
    },
    {
      'name': 'Insurance Document',
      'patient': 'Neha Verma',
      'category': 'Insurance',
      'date': '18 Dec 2026',
      'status': 'Pending',
      'description': 'Patient insurance information.',
    },
  ];

  List<Map<String, String>> get filteredDocuments {
    final query = searchController.text.toLowerCase();

    return documents.where((document) {
      final matchesCategory = selectedCategory == 'All' ||
          document['category'] == selectedCategory;

      final matchesSearch =
          document['name']!.toLowerCase().contains(query) ||
              document['patient']!.toLowerCase().contains(query) ||
              document['category']!.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  IconData getDocumentIcon(String category) {
    switch (category) {
      case 'Medical Report':
        return Icons.medical_information;
      case 'Prescription':
        return Icons.medication;
      case 'Lab Report':
        return Icons.biotech;
      case 'Insurance':
        return Icons.health_and_safety;
      default:
        return Icons.insert_drive_file;
    }
  }

  Color getStatusColor(String status) {
    return status == 'Approved' ? Colors.green : Colors.orange;
  }

  void addDocument() {
    final nameController = TextEditingController();
    final patientController = TextEditingController();
    final descriptionController = TextEditingController();

    String category = 'Medical Report';
    String status = 'Pending';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Add New Document'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    inputField(nameController, 'Document Name'),
                    inputField(patientController, 'Patient Name'),
                    inputField(
                      descriptionController,
                      'Document Description',
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: category,
                      decoration: const InputDecoration(
                        labelText: 'Document Category',
                        border: OutlineInputBorder(),
                      ),
                      items: categories
                          .where((item) => item != 'All')
                          .map(
                            (item) => DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        ),
                      )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() => category = value);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: status,
                      decoration: const InputDecoration(
                        labelText: 'Document Status',
                        border: OutlineInputBorder(),
                      ),
                      items: ['Pending', 'Approved']
                          .map(
                            (item) => DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        ),
                      )
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() => status = value);
                        }
                      },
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
                    if (nameController.text.trim().isEmpty ||
                        patientController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Document name and patient name required',
                          ),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      documents.insert(0, {
                        'name': nameController.text.trim(),
                        'patient': patientController.text.trim(),
                        'category': category,
                        'date': DateTime.now().toString().substring(0, 10),
                        'status': status,
                        'description':
                        descriptionController.text.trim(),
                      });
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Save Document'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget inputField(
      TextEditingController controller,
      String label,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  void showDocumentDetails(Map<String, String> document) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Document Details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            detailRow('Name', document['name']!),
            detailRow('Patient', document['patient']!),
            detailRow('Category', document['category']!),
            detailRow('Date', document['date']!),
            detailRow('Status', document['status']!),
            const SizedBox(height: 12),
            const Text(
              'Description',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(document['description']!),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey),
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

  void deleteDocument(int index) {
    final document = filteredDocuments[index];
    final actualIndex = documents.indexOf(document);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Document?'),
        content: const Text(
          'Are you sure you want to delete this document record?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              setState(() {
                documents.removeAt(actualIndex);
              });
              Navigator.pop(dialogContext);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Widget statCard(String title, int count, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 10),
            Text(
              '$count',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget documentCard(Map<String, String> document, int index) {
    final color = getStatusColor(document['status']!);

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: primaryColor.withOpacity(0.1),
                child: Icon(
                  getDocumentIcon(document['category']!),
                  color: primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      document['name']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      document['patient']!,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'view') {
                    showDocumentDetails(document);
                  } else if (value == 'delete') {
                    deleteDocument(index);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'view',
                    child: Text('View Details'),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete'),
                  ),
                ],
              ),
            ],
          ),
          const Divider(height: 25),
          Row(
            children: [
              const Icon(
                Icons.folder_outlined,
                size: 17,
                color: Colors.grey,
              ),
              const SizedBox(width: 6),
              Expanded(child: Text(document['category']!)),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  document['status']!,
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                size: 15,
                color: Colors.grey,
              ),
              const SizedBox(width: 7),
              Text(
                document['date']!,
                style: const TextStyle(color: Colors.grey),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => showDocumentDetails(document),
                child: const Text('View Details'),
              ),
            ],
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
    final approved =
        documents.where((e) => e['status'] == 'Approved').length;
    final pending =
        documents.where((e) => e['status'] == 'Pending').length;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Document Management'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Document Dashboard',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Manage all patient medical documents.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                statCard(
                  'Total',
                  documents.length,
                  Icons.folder,
                  primaryColor,
                ),
                const SizedBox(width: 10),
                statCard(
                  'Approved',
                  approved,
                  Icons.check_circle,
                  Colors.green,
                ),
                const SizedBox(width: 10),
                statCard(
                  'Pending',
                  pending,
                  Icons.pending_actions,
                  Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search documents or patients...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Categories',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((category) {
                  final selected = selectedCategory == category;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      selectedColor: primaryColor.withOpacity(0.2),
                      onSelected: (_) {
                        setState(() => selectedCategory = category);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'All Documents',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: addDocument,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (filteredDocuments.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(25),
                  child: Text('No documents found'),
                ),
              )
            else
              ...filteredDocuments.asMap().entries.map(
                    (entry) => documentCard(entry.value, entry.key),
              ),
          ],
        ),
      ),
    );
  }
}

