
import 'package:flutter/material.dart';

const Color messagePrimary = Color(0xFF087F8C);
const Color messageBackground = Color(0xFFF4F8FA);

class PatientMessagingPage extends StatefulWidget {
  const PatientMessagingPage({super.key});

  @override
  State<PatientMessagingPage> createState() =>
      _PatientMessagingPageState();
}

class _PatientMessagingPageState extends State<PatientMessagingPage> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> patients = [
    {
      'name': 'Rahul Sharma',
      'message': 'Thank you Doctor.',
      'time': '10:30 AM',
      'online': true,
      'unread': 2,
      'messages': [
        {'text': 'Hello Doctor', 'isMe': false, 'time': '10:20 AM'},
        {'text': 'Hello Rahul, how are you?', 'isMe': true, 'time': '10:25 AM'},
        {'text': 'I am feeling better now.', 'isMe': false, 'time': '10:28 AM'},
        {'text': 'Thank you Doctor.', 'isMe': false, 'time': '10:30 AM'},
      ],
    },
    {
      'name': 'Priya Verma',
      'message': 'I need an appointment.',
      'time': '09:45 AM',
      'online': false,
      'unread': 1,
      'messages': [
        {'text': 'Good morning Doctor.', 'isMe': false, 'time': '09:30 AM'},
        {'text': 'Good morning Priya.', 'isMe': true, 'time': '09:35 AM'},
        {'text': 'I need an appointment.', 'isMe': false, 'time': '09:45 AM'},
      ],
    },
    {
      'name': 'Amit Kumar',
      'message': 'Report sent successfully.',
      'time': 'Yesterday',
      'online': true,
      'unread': 0,
      'messages': [
        {'text': 'Doctor, I have sent my report.', 'isMe': false, 'time': 'Yesterday'},
        {'text': 'Thank you Amit.', 'isMe': true, 'time': 'Yesterday'},
      ],
    },
    {
      'name': 'Neha Singh',
      'message': 'Okay Doctor.',
      'time': 'Yesterday',
      'online': false,
      'unread': 0,
      'messages': [
        {'text': 'Please visit for follow-up.', 'isMe': true, 'time': 'Yesterday'},
        {'text': 'Okay Doctor.', 'isMe': false, 'time': 'Yesterday'},
      ],
    },
  ];

  List<Map<String, dynamic>> get filteredPatients {
    final query = searchController.text.toLowerCase();

    return patients.where((patient) {
      return patient['name'].toString().toLowerCase().contains(query);
    }).toList();
  }

  void openChat(Map<String, dynamic> patient) {
    setState(() {
      patient['unread'] = 0;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PatientChatScreen(patient: patient),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = patients.fold<int>(
      0,
          (sum, patient) => sum + (patient['unread'] as int),
    );

    return Scaffold(
      backgroundColor: messageBackground,
      appBar: AppBar(
        title: const Text('Patient Messaging'),
        backgroundColor: messagePrimary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$unreadCount unread messages'),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              color: messagePrimary,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(22),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Messages',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Communicate with your patients',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: 'Search patients...',
                      prefixIcon: Icon(Icons.search),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Conversations',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${patients.length} Patients',
                  style: const TextStyle(
                    color: messagePrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: filteredPatients.isEmpty
                ? const Center(child: Text('No patients found'))
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: filteredPatients.length,
              itemBuilder: (context, index) {
                final patient = filteredPatients[index];
                final unread = patient['unread'] as int;

                return Card(
                  color: Colors.white,
                  elevation: 1,
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: Stack(
                      children: [
                        const CircleAvatar(
                          radius: 25,
                          backgroundColor: Color(0xFFE0F2F1),
                          child: Icon(
                            Icons.person,
                            color: messagePrimary,
                          ),
                        ),
                        if (patient['online'] == true)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    title: Text(
                      patient['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                        patient['message'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          patient['time'],
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (unread > 0)
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: messagePrimary,
                            child: Text(
                              '$unread',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                      ],
                    ),
                    onTap: () => openChat(patient),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class PatientChatScreen extends StatefulWidget {
  final Map<String, dynamic> patient;

  const PatientChatScreen({
    super.key,
    required this.patient,
  });

  @override
  State<PatientChatScreen> createState() => _PatientChatScreenState();
}

class _PatientChatScreenState extends State<PatientChatScreen> {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  void sendMessage() {
    final text = messageController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      widget.patient['messages'].add({
        'text': text,
        'isMe': true,
        'time': TimeOfDay.now().format(context),
      });

      widget.patient['message'] = text;
      widget.patient['time'] = 'Now';
    });

    messageController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = widget.patient['messages'] as List;

    return Scaffold(
      backgroundColor: messageBackground,
      appBar: AppBar(
        backgroundColor: messagePrimary,
        foregroundColor: Colors.white,
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: messagePrimary),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.patient['name'],
                    style: const TextStyle(fontSize: 16),
                  ),
                  const Text(
                    'Patient Conversation',
                    style: TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(15),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final isMe = message['isMe'] as bool;

                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      color: isMe ? messagePrimary : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          message['text'],
                          style: TextStyle(
                            color: isMe ? Colors.white : Colors.black87,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          message['time'],
                          style: TextStyle(
                            fontSize: 10,
                            color: isMe ? Colors.white70 : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          SafeArea(
            top: false,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Write a message...',
                        filled: true,
                        fillColor: messageBackground,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: messagePrimary,
                    child: IconButton(
                      onPressed: sendMessage,
                      icon: const Icon(
                        Icons.send,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

