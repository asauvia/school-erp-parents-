import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_radius.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}

class ChatbotPage extends StatefulWidget {
  const ChatbotPage({super.key});

  @override
  State<ChatbotPage> createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  final List<String> _quickQueries = [
    "How can I apply for leave?",
    "When are the final exams?",
    "Where do I view fee invoices?",
    "How to edit my profile details?",
  ];

  @override
  void initState() {
    super.initState();
    // Welcome message
    _messages.add(
      ChatMessage(
        text: "Hello! I am your School ERP Assistant. How can I help you today?",
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSendMessage(String text) {
    if (text.trim().isEmpty) return;
    _controller.clear();

    setState(() {
      _messages.add(
        ChatMessage(
          text: text,
          isUser: true,
          timestamp: DateTime.now(),
        ),
      );
      _isTyping = true;
    });
    _scrollToBottom();

    // Simulate AI response
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      String responseText = "";
      final query = text.toLowerCase();

      if (query.contains("leave")) {
        responseText = "To apply for leave, click the 'Apply Leave' shortcut on your dashboard or select it from the sidebar. Choose the start date, end date, provide your reason, and click submit.";
      } else if (query.contains("exam") || query.contains("timetable")) {
        responseText = "You can view exam schedules by clicking the 'Exams & Timetable' card on the dashboard. It lists all upcoming dates, timings, and exam room allocations.";
      } else if (query.contains("fee") || query.contains("invoice") || query.contains("pay")) {
        responseText = "Navigate to 'Fees & Payments' from the dashboard to check outstanding fees, download invoices, or complete transaction payments via secured methods.";
      } else if (query.contains("profile") || query.contains("address")) {
        responseText = "Go to 'My Profile' on the dashboard. You can review your register phone number, update your residential address, and adjust portal preferences.";
      } else {
        responseText = "I'm here to help with attendance, homework, exams, leave applications, or fees. Feel free to ask about any of these subjects!";
      }

      setState(() {
        _messages.add(
          ChatMessage(
            text: responseText,
            isUser: false,
            timestamp: DateTime.now(),
          ),
        );
        _isTyping = false;
      });
      _scrollToBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.support_agent_rounded, color: Colors.white, size: 22),
            ),
            const SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('School ERP Chatbot'),
                Text(
                  _isTyping ? 'Typing...' : 'Online Assistant',
                  style: AppTextStyles.caption.copyWith(
                    color: _isTyping ? AppColors.secondary.withOpacity(0.9) : Colors.greenAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return Align(
                    alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      constraints: BoxConstraints(
                        maxWidth: MediaQuery.of(context).size.width * 0.75,
                      ),
                      decoration: BoxDecoration(
                        color: message.isUser
                            ? AppColors.primary
                            : AppColors.backgroundLight,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: message.isUser ? const Radius.circular(16) : Radius.zero,
                          bottomRight: message.isUser ? Radius.zero : const Radius.circular(16),
                        ),
                        border: message.isUser
                            ? null
                            : Border.all(color: AppColors.borderLight),
                      ),
                      child: Text(
                        message.text,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: message.isUser ? Colors.white : AppColors.textPrimaryLight,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (_isTyping)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xs),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Chatbot is generating response...',
                    style: AppTextStyles.caption.copyWith(fontStyle: FontStyle.italic),
                  ),
                ),
              ),
            // Quick suggestions list
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                itemCount: _quickQueries.length,
                itemBuilder: (context, index) {
                  final query = _quickQueries[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ActionChip(
                      backgroundColor: AppColors.primary.withOpacity(0.05),
                      label: Text(
                        query,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: () => _handleSendMessage(query),
                    ),
                  );
                },
              ),
            ),
            // Input bar
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        hintText: 'Type your query here...',
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      onSubmitted: _handleSendMessage,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  FloatingActionButton(
                    mini: true,
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    onPressed: () => _handleSendMessage(_controller.text),
                    child: const Icon(Icons.send_rounded, size: 20),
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
