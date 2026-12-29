import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatMessage {
  const ChatMessage({
    required this.text,
    required this.sentAt,
    required this.isMine,
  });

  final String text;
  final DateTime sentAt;
  final bool isMine;
}

class ChatController extends GetxController {
  final contactName = 'Vaishali';
  final composer = TextEditingController();

  final conversationOpen = false.obs;
  final messages = <ChatMessage>[
    ChatMessage(
      text: 'Hey! How’s your project going?',
      sentAt: DateTime.now().subtract(const Duration(minutes: 5)),
      isMine: false,
    ),
    ChatMessage(
      text: 'Going well. I’m working on the app now.',
      sentAt: DateTime.now().subtract(const Duration(minutes: 3)),
      isMine: true,
    ),
  ].obs;

  void openConversation() => conversationOpen.value = true;

  void closeConversation() {
    composer.clear();
    conversationOpen.value = false;
  }

  void sendMessage() {
    final text = composer.text.trim();
    if (text.isEmpty) return;

    messages.add(
      ChatMessage(text: text, sentAt: DateTime.now(), isMine: true),
    );
    composer.clear();
  }

  @override
  void onClose() {
    composer.dispose();
    super.onClose();
  }
}