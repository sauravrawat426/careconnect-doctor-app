
import 'package:flutter/material.dart';

const Color notificationPrimaryColor = Color(0xFF087F8C);
const Color notificationBackgroundColor = Color(0xFFF4F8FA);

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final TextEditingController searchController = TextEditingController();

  String selectedCategory = 'All';
  String selectedStatus = 'All';

  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'New Appointment Booked',
      'message': 'Rahul Sharma has booked an appointment.',
      'category': 'Appointment',
      'time': '10 minutes ago',
      'date': '22 Dec 2026',
      'icon': Icons.calendar_month,
      'color': Colors.blue,
      'read': false,
    },
    {
      'title': 'Patient Registered',
      'message': 'A new patient Priya Verma has registered.',
      'category': 'Patient',
      'time': '30 minutes ago',
      'date': '22 Dec 2026',
      'icon': Icons.person_add,
      'color': Colors.green,
      'read': false,
    },
    {
      'title': 'Prescription Created',
      'message': 'Prescription RX-1001 has been created.',
      'category': 'Prescription',
      'time': '1 hour ago',
      'date': '22 Dec 2026',
      'icon': Icons.medication,
      'color': Colors.purple,
      'read': true,
    },
    {
      'title': 'Lab Report Available',
      'message': 'Rahul Sharma CBC test report is available.',
      'category': 'Lab Report',
      'time': '2 hours ago',
      'date': '22 Dec 2026',
      'icon': Icons.science,
      'color': Colors.teal,
      'read': false,
    },
    {
      'title': 'Payment Received',
      'message': 'Payment of Rs. 1,500 received successfully.',
      'category': 'Payment',
      'time': '3 hours ago',
      'date': '22 Dec 2026',
      'icon': Icons.payments,
      'color': Colors.green,
      'read': true,
    },
    {
      'title': 'Emergency Patient Alert',
      'message': 'An emergency patient requires attention.',
      'category': 'Emergency',
      'time': '4 hours ago',
      'date': '22 Dec 2026',
      'icon': Icons.emergency,
      'color': Colors.red,
      'read': false,
    },
    {
      'title': 'Follow-up Reminder',
      'message': 'Amit Kumar follow-up is scheduled tomorrow.',
      'category': 'Follow-up',
      'time': 'Yesterday',
      'date': '21 Dec 2026',
      'icon': Icons.notifications_active,
      'color': Colors.orange,
      'read': false,
    },
    {
      'title': 'Appointment Cancelled',
      'message': 'Neha Singh cancelled her appointment.',
      'category': 'Appointment',
      'time': 'Yesterday',
      'date': '21 Dec 2026',
      'icon': Icons.event_busy,
      'color': Colors.red,
      'read': true,
    },
    {
      'title': 'New Consultation Request',
      'message': 'A new consultation request is waiting.',
      'category': 'Consultation',
      'time': 'Yesterday',
      'date': '21 Dec 2026',
      'icon': Icons.video_call,
      'color': Colors.indigo,
      'read': false,
    },
    {
      'title': 'Patient Message Received',
      'message': 'You have received a new patient message.',
      'category': 'Message',
      'time': '2 days ago',
      'date': '20 Dec 2026',
      'icon': Icons.chat,
      'color': Colors.blue,
      'read': true,
    },
    {
      'title': 'Insurance Claim Update',
      'message': 'Insurance claim status has been updated.',
      'category': 'Insurance',
      'time': '2 days ago',
      'date': '20 Dec 2026',
      'icon': Icons.health_and_safety,
      'color': Colors.deepOrange,
      'read': false,
    },
    {
      'title': 'System Security Alert',
      'message': 'Please review your account security activity.',
      'category': 'Security',
      'time': '3 days ago',
      'date': '19 Dec 2026',
      'icon': Icons.security,
      'color': Colors.brown,
      'read': true,
    },
  ];

  int get unreadCount =>
      notifications.where((item) => item['read'] == false).length;

  List<String> get categories => [
    'All',
    'Appointment',
    'Patient',
    'Prescription',
    'Lab Report',
    'Payment',
    'Emergency',
    'Follow-up',
    'Consultation',
    'Message',
    'Insurance',
    'Security',
  ];

  List<Map<String, dynamic>> get filteredNotifications {
    final query = searchController.text.toLowerCase();

    return notifications.where((item) {
      final matchesSearch =
          item['title'].toString().toLowerCase().contains(query) ||
              item['message'].toString().toLowerCase().contains(query) ||
              item['category'].toString().toLowerCase().contains(query);

      final matchesCategory = selectedCategory == 'All' ||
          item['category'] == selectedCategory;

      final matchesStatus = selectedStatus == 'All' ||
          (selectedStatus == 'Unread' && item['read'] == false) ||
          (selectedStatus == 'Read' && item['read'] == true);

      return matchesSearch && matchesCategory && matchesStatus;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: notificationBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: notificationPrimaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Mark all as read',
            onPressed: markAllAsRead,
            icon: const Icon(Icons.done_all),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'read') {
                markAllAsRead();
              } else if (value == 'clear') {
                clearAllNotifications();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'read',
                child: Text('Mark All as Read'),
              ),
              PopupMenuItem(
                value: 'clear',
                child: Text('Clear All Notifications'),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _overviewBanner(),

              const SizedBox(height: 20),

              const Text(
                'Notification Overview',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _summaryCard(
                      'Total',
                      notifications.length.toString(),
                      Icons.notifications,
                      notificationPrimaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _summaryCard(
                      'Unread',
                      unreadCount.toString(),
                      Icons.mark_email_unread,
                      Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _summaryCard(
                      'Read',
                      (notifications.length - unreadCount).toString(),
                      Icons.drafts,
                      Colors.green,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'All Notifications',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '$unreadCount unread',
                    style: const TextStyle(
                      color: notificationPrimaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              TextField(
                controller: searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search notifications...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Notification Type',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 8),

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
                        selectedColor: notificationPrimaryColor,
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : Colors.black87,
                          fontSize: 12,
                        ),
                        onSelected: (_) {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 14),

              const Text(
                'Read Status',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 8),

              Wrap(
                spacing: 8,
                children: ['All', 'Unread', 'Read'].map((status) {
                  final selected = selectedStatus == status;

                  return ChoiceChip(
                    label: Text(status),
                    selected: selected,
                    selectedColor: notificationPrimaryColor,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : Colors.black87,
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedStatus = status;
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 18),

              if (filteredNotifications.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Column(
                      children: [
                        Icon(
                          Icons.notifications_off_outlined,
                          size: 45,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 10),
                        Text('No notifications found.'),
                      ],
                    ),
                  ),
                )
              else
                ...filteredNotifications.map(
                      (item) => _notificationCard(item),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _overviewBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F2F1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.notifications_active,
            color: notificationPrimaryColor,
            size: 38,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Stay Updated!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: notificationPrimaryColor,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'You have $unreadCount unread notifications.',
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(
      String title,
      String count,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            count,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _notificationCard(Map<String, dynamic> item) {
    final bool isRead = item['read'] == true;
    final Color color = item['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isRead ? Colors.white : const Color(0xFFEAF6F5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isRead ? Colors.transparent : notificationPrimaryColor.withOpacity(0.2),
        ),
      ),
      child: InkWell(
        onTap: () => showNotificationDetails(item),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.12),
              child: Icon(item['icon'] as IconData, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item['title'],
                          style: TextStyle(
                            fontWeight: isRead
                                ? FontWeight.w600
                                : FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      if (!isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: notificationPrimaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item['message'],
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 13,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item['time'],
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item['category'],
                        style: const TextStyle(
                          color: notificationPrimaryColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  Wrap(
                    spacing: 5,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            item['read'] = true;
                          });
                        },
                        child: Text(
                          isRead ? 'Read' : 'Mark as Read',
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                      TextButton(
                        onPressed: () => deleteNotification(item),
                        child: const Text(
                          'Delete',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void markAllAsRead() {
    setState(() {
      for (final item in notifications) {
        item['read'] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications marked as read')),
    );
  }

  void deleteNotification(Map<String, dynamic> item) {
    setState(() {
      notifications.remove(item);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Notification deleted')),
    );
  }

  void clearAllNotifications() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear All Notifications?'),
        content: const Text(
          'Are you sure you want to delete all notifications?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                notifications.clear();
              });
              Navigator.pop(dialogContext);
            },
            child: const Text(
              'Clear All',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void showNotificationDetails(Map<String, dynamic> item) {
    setState(() {
      item['read'] = true;
    });

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(item['title']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item['message']),
            const SizedBox(height: 15),
            Text('Category: ${item['category']}'),
            const SizedBox(height: 8),
            Text('Date: ${item['date']}'),
            const SizedBox(height: 8),
            Text('Time: ${item['time']}'),
            const SizedBox(height: 12),
            const Text(
              'This is a sample notification for the demo app.',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'Close',
              style: TextStyle(color: notificationPrimaryColor),
            ),
          ),
        ],
      ),
    );
  }
}

