import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import 'chat_controller.dart';

class ChatScreen extends GetView<ChatController> {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, bounds) {
          final wide = bounds.maxWidth >= 760;
          return Obx(() {
            final thread = controller.selected.value;
            return PopScope(
              canPop: thread == null,
              onPopInvokedWithResult: (popped, _) {
                if (!popped && thread != null) controller.closeConversation();
              },
              child: Material(
                color: Colors.white,
                child: wide
                    ? Row(
                        children: [
                          SizedBox(width: 350, child: _inbox(context)),
                          const VerticalDivider(width: 1),
                          Expanded(
                            child: thread == null
                                ? const Center(
                                    child: Text('Select a conversation'),
                                  )
                                : _thread(thread),
                          ),
                        ],
                      )
                    : thread == null
                    ? _inbox(context)
                    : _thread(thread),
              ),
            );
          });
        },
      ),
    );
  }

  Widget _inbox(BuildContext context) {
    final results = controller.filtered;
    return ListView(
      key: const PageStorageKey('chatInbox'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF5452CC),
                AppColors.accentPurple,
                Color(0xFFAA58E9),
              ],
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
          ),
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller.search,
                        onChanged: (text) => controller.query.value = text,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        cursorColor: Colors.white,
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0x32FFFFFF),
                          hintText: 'Search messages',
                          hintStyle: const TextStyle(color: Colors.white),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: Colors.white,
                          ),
                          suffixIcon: controller.query.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'Clear search',
                                  onPressed: () {
                                    controller.search.clear();
                                    controller.query.value = '';
                                  },
                                  icon: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                  ),
                                ),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      tooltip: 'Choose a contact',
                      onPressed: () => _chooseContact(context),
                      icon: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ],
                ),
              ),
              if (controller.query.isEmpty) ...[
                const Padding(
                  padding: EdgeInsets.fromLTRB(22, 24, 20, 20),
                  child: Text(
                    'Let’s Stay\nConnected',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 36,
                      height: 1.02,
                      letterSpacing: -1.4,
                    ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      _shortcut(
                        'Add',
                        const Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                        () => _chooseContact(context),
                      ),
                      for (final person in results)
                        _shortcut(
                          person.name.split(' ').first,
                          _ChatAvatar(person, radius: 28),
                          () => controller.openConversation(person),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (results.isEmpty)
          const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: Text('No conversations found')),
          ),
        for (final person in results) _row(context, person),
      ],
    );
  }

  Widget _shortcut(String label, Widget avatar, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        width: 78,
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white12,
                border: Border.all(color: Colors.white70, width: 2),
              ),
              child: avatar,
            ),
            const SizedBox(height: 7),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _chooseContact(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final person = await showModalBottomSheet<ChatThread>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(18, 0, 18, 12),
              child: Text(
                'New message',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),
            for (final item in controller.threads)
              ListTile(
                leading: _ChatAvatar(item),
                title: Text(item.name),
                onTap: () => Navigator.pop(context, item),
              ),
          ],
        ),
      ),
    );
    if (context.mounted && person != null) controller.openConversation(person);
  }

  Widget _row(BuildContext context, ChatThread thread) {
    final last = thread.messages.last;
    final now = DateTime.now();
    final local = MaterialLocalizations.of(context);
    final time = now.difference(last.sentAt).inMinutes < 1
        ? 'Now'
        : DateUtils.isSameDay(now, last.sentAt)
        ? local.formatTimeOfDay(TimeOfDay.fromDateTime(last.sentAt))
        : DateUtils.isSameDay(
            DateTime(now.year, now.month, now.day - 1),
            last.sentAt,
          )
        ? 'Yesterday'
        : local.formatShortMonthDay(last.sentAt);
    return ListTile(
      selected: controller.selected.value == thread,
      selectedTileColor: AppColors.purpleChipBg,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: _ChatAvatar(thread, radius: 25, status: true),
      title: Row(
        children: [
          Expanded(
            child: Text(
              thread.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
          ),
          Text(
            time,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
          ),
        ],
      ),
      subtitle: Text(
        '${last.isMine ? "You: " : ""}${last.text}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
      ),
      onTap: () => controller.openConversation(thread),
    );
  }

  Widget _thread(ChatThread thread) {
    final messages = thread.messages.toList();
    return ColoredBox(
      key: ObjectKey(thread),
      color: AppColors.appBackground,
      child: Column(
        children: [
          ColoredBox(
            color: Colors.white,
            child: Row(
              children: [
                BackButton(onPressed: controller.closeConversation),
                _ChatAvatar(thread, status: true),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    thread.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (action) =>
                      Get.snackbar(action, 'API is not connected yet.'),
                  itemBuilder: (_) => [
                    for (final (icon, label) in const [
                      (Icons.search, 'Search messages'),
                      (Icons.push_pin_outlined, 'Pinned messages'),
                      (Icons.photo_library_outlined, 'Shared media'),
                    ])
                      PopupMenuItem(
                        value: label,
                        child: Row(
                          children: [
                            Icon(icon),
                            const SizedBox(width: 10),
                            Text(label),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (_, index) => _MessageBubble(
                message: messages[messages.length - 1 - index],
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(6),
            child: Text(
              'API is not connected yet. Messages stay on this device for this session.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: AppColors.textMuted),
            ),
          ),
          _buildComposer(),
        ],
      ),
    );
  }

  Widget _buildComposer() {
    return ColoredBox(
      color: AppColors.pureWhite,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller.composer,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => controller.sendMessage(),
                decoration: InputDecoration(
                  hintText: 'Write a message…',
                  filled: true,
                  fillColor: AppColors.appBackground,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              tooltip: 'Send message',
              style: IconButton.styleFrom(
                backgroundColor: AppColors.accentPurple,
                foregroundColor: AppColors.pureWhite,
              ),
              onPressed: controller.sendMessage,
              icon: const Icon(Icons.send_rounded),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatAvatar extends StatelessWidget {
  const _ChatAvatar(this.thread, {this.radius = 19, this.status = false});
  final ChatThread thread;
  final double radius;
  final bool status;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: AppColors.purpleChipBg,
          foregroundImage: NetworkImage(
            'https://images.unsplash.com/photo-${thread.photo}?w=150&h=150&fit=crop&crop=faces',
          ),
          onForegroundImageError: (_, _) {},
          child: Text(
            thread.name[0],
            style: const TextStyle(color: AppColors.accentPurple),
          ),
        ),
        if (status && thread.online)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: const Color(0xFF26C584),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final time = MaterialLocalizations.of(context)
        .formatTimeOfDay(TimeOfDay.fromDateTime(message.sentAt));

    return Align(
      alignment: message.isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Column(
            crossAxisAlignment: message.isMine
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: message.isMine
                      ? AppColors.accentPurple
                      : AppColors.pureWhite,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(
                      color: message.isMine
                          ? AppColors.pureWhite
                          : AppColors.textBlack,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                time,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
