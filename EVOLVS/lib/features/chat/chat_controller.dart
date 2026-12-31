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

class ChatThread {
  ChatThread(
    this.name,
    this.photo,
    String preview,
    int minutesAgo, {
    this.online = false,
  }) {
    messages.add(
      ChatMessage(
        text: preview,
        sentAt: DateTime.now().subtract(Duration(minutes: minutesAgo)),
        isMine: false,
      ),
    );
  }

  final String name;
  final String photo;
  final bool online;
  final messages = <ChatMessage>[].obs;
  String draft = '';
}

class ChatController extends GetxController {
  final composer = TextEditingController();
  final search = TextEditingController();
  final query = ''.obs;
  final selected = Rxn<ChatThread>();

  final threads = [
    ChatThread(
        'Vaishali',
        '1573496359142-b8d87734a5a2',
        'Hey! How’s your project going?',
        5,
        online: true,
      )
      ..messages.add(
        ChatMessage(
          text: 'Going well. I’m working on the app now.',
          sentAt: DateTime.now().subtract(const Duration(minutes: 3)),
          isMine: true,
        ),
      ),
    ChatThread(
      'Arjun Mehta',
      '1507003211169-0a1dd7228f2d',
      'Want to review the prototype together?',
      18,
      online: true,
    ),
    ChatThread(
      'Mira Shah',
      '1534528741775-53994a69daeb',
      'I sent you the design notes.',
      65,
    ),
    ChatThread(
      'Kabir Rao',
      '1500648767791-00dcc994a43e',
      'That Flutter tip worked!',
      190,
    ),
    ChatThread(
      'Ananya Patel',
      '1580489944761-15a19d654956',
      'See you at the workshop tomorrow.',
      1440,
      online: true,
    ),
    ChatThread(
      'Rohan Das',
      '1506794778202-cad84cf45f1d',
      'Thanks for the feedback!',
      2880,
    ),
  ].obs;

  List<ChatThread> get filtered {
    final text = query.value.trim().toLowerCase();
    return threads
        .where(
          (thread) =>
              thread.name.toLowerCase().contains(text) ||
              thread.messages.last.text.toLowerCase().contains(text),
        )
        .toList();
  }

  void openConversation(ChatThread thread) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (thread == selected.value) return;
    selected.value?.draft = composer.text;
    composer.text = thread.draft;
    selected.value = thread;
  }

  void closeConversation() {
    FocusManager.instance.primaryFocus?.unfocus();
    selected.value?.draft = composer.text;
    composer.clear();
    selected.value = null;
  }

  void sendMessage() {
    final text = composer.text.trim();
    final thread = selected.value;
    if (text.isEmpty || thread == null) return;
    thread.messages.add(
      ChatMessage(text: text, sentAt: DateTime.now(), isMine: true),
    );
    composer.clear();
    thread.draft = '';
    threads.assignAll([thread, ...threads.where((item) => item != thread)]);
  }

  @override
  void onClose() {
    composer.dispose();
    search.dispose();
    super.onClose();
  }
}
