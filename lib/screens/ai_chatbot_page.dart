
import 'package:flutter/material.dart';

const Color aiPrimaryColor = Color(0xFF087F8C);
const Color aiBackgroundColor = Color(0xFFF4F8FA);

class AIChatbotPage extends StatefulWidget {
  const AIChatbotPage({super.key});

  @override
  State<AIChatbotPage> createState() => _AIChatbotPageState();
}

class _AIChatbotPageState extends State<AIChatbotPage> {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final List<Map<String, dynamic>> messages = [
    {
      'text': 'Hello Doctor! 👋\n\nI am CareConnect AI Assistant. How can I help you today?',
      'isUser': false,
    },
  ];

  final List<String> suggestions = [
    'Summarize patient history',
    'Explain lab report',
    'Create clinical notes',
    'Appointment assistance',
  ];

  String getAIReply(String message) {
    final text = message.toLowerCase();

    if (text.contains('appointment')) {
      return 'I can help organize appointment information. Please provide the patient name and appointment details.';
    } else if (text.contains('history')) {
      return 'Please provide the patient history or records you want summarized. I can help organize the information for your review.';
    } else if (text.contains('lab') || text.contains('report')) {
      return 'Please share the lab report details. I can help explain the listed values, but a qualified doctor should interpret the results clinically.';
    } else if (text.contains('clinical') || text.contains('notes')) {
      return 'I can help structure clinical notes. Please provide the consultation details, symptoms, examination findings and plan.';
    } else if (text.contains('prescription')) {
      return 'I can help organize prescription information. The treating doctor must verify and approve all medicines, doses and instructions.';
    } else {
      return 'Thank you for your message, Doctor. I am your CareConnect demo assistant. Please share more details so I can help organize the information.';
    }
  }

  void sendMessage([String? suggestedMessage]) {
    final message = (suggestedMessage ?? messageController.text).trim();

    if (message.isEmpty) return;

    setState(() {
      messages.add({
        'text': message,
        'isUser': true,
      });
    });

    messageController.clear();
    scrollToBottom();

    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;

      setState(() {
        messages.add({
          'text': getAIReply(message),
          'isUser': false,
        });
      });

      scrollToBottom();
    });
  }

  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;

      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void clearChat() {
    setState(() {
      messages.clear();
      messages.add({
        'text': 'Chat cleared. Hello Doctor! How can I help you?',
        'isUser': false,
      });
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
    return Scaffold(
      backgroundColor: aiBackgroundColor,
      appBar: AppBar(
        backgroundColor: aiPrimaryColor,
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.smart_toy, color: aiPrimaryColor),
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CareConnect AI',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Assistant',
                  style: TextStyle(fontSize: 11),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: clearChat,
            tooltip: 'Clear chat',
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: aiPrimaryColor.withOpacity(0.08),
            child: const Row(
              children: [
                Icon(Icons.verified_user, color: aiPrimaryColor, size: 18),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'AI suggestions should be reviewed by a qualified doctor.',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final bool isUser = message['isUser'] as bool;

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.78,
                    ),
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isUser ? aiPrimaryColor : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(isUser ? 16 : 4),
                        bottomRight: Radius.circular(isUser ? 4 : 16),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      message['text'] as String,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: isUser ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Text(
                    'Quick Suggestions',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 38,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    scrollDirection: Axis.horizontal,
                    itemCount: suggestions.length,
                    separatorBuilder: (_, __) =>
                    const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      return ActionChip(
                        label: Text(
                          suggestions[index],
                          style: const TextStyle(fontSize: 11),
                        ),
                        onPressed: () =>
                            sendMessage(suggestions[index]),
                        backgroundColor:
                        aiPrimaryColor.withOpacity(0.08),
                        side: BorderSide.none,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => sendMessage(),
                      minLines: 1,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'Ask anything, Doctor...',
                        filled: true,
                        fillColor: aiBackgroundColor,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: aiPrimaryColor,
                    child: IconButton(
                      onPressed: () => sendMessage(),
                      icon: const Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 20,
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

