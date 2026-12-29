import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/app_colors.dart';
import 'chat_controller.dart';

class ChatScreen extends GetView<ChatController> {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 720;

        return Obx(() {
          final showThread = controller.conversationOpen.value;
          final threadOnly = !wide && showThread;

          return PopScope(
            canPop: !threadOnly,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop && threadOnly) {
                controller.closeConversation();
              }
            },
            child: Scaffold(
              backgroundColor: AppColors.pureWhite,
              appBar: AppBar(
                backgroundColor: AppColors.pureWhite,
                foregroundColor: AppColors.textBlack,
                surfaceTintColor: Colors.transparent,
                centerTitle: false,
                leading: threadOnly
                    ? BackButton(onPressed: controller.closeConversation)
                    : null,
                title: threadOnly
                    ? Row(
                        children: [
                          const _ChatAvatar(),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              controller.contactName,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      )
                    : const Text('Messages'),
                actions: threadOnly ? _buildThreadActions() : null,
              ),

              body: SafeArea(
                top: false,
                child: wide
                    ? Row(
                        children: [
                          SizedBox(width: 280, child: _buildConversations()),
                          const VerticalDivider(width: 1),
                          Expanded(
                            child: showThread
                                ? _buildThread(showHeader: true)
                                : const Center(
                                    child: Text('Select a conversation'),
                                  ),
                          ),
                        ],
                      )
                    : showThread
                    ? _buildThread(showHeader: false)
                    : _buildConversations(),
              ),
            ),
          );
        });
      },
    );
  }

  Widget _buildConversations() {
    return Obx(() {
      final lastMessage = controller.messages.lastOrNull;

      return ListView(
        padding: const EdgeInsets.all(12),
        children: [
          ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            selected: controller.conversationOpen.value,
            selectedTileColor: AppColors.purpleChipBg,
            leading: const _ChatAvatar(),
            title: Text(controller.contactName),
            subtitle: Text(
              lastMessage?.text ?? 'Start a conversation',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: controller.openConversation,
          ),
        ],
      );
    });
  }

  Widget _buildThread({required bool showHeader}) {
    return ColoredBox(
      color: AppColors.appBackground,
      child: Column(
        children: [
          if (showHeader)
            ListTile(
              tileColor: AppColors.pureWhite,
              leading: const _ChatAvatar(),
              title: Text(controller.contactName),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: _buildThreadActions(),
              ),
            ),
          Expanded(
            child: Obx(() {
              final messages = controller.messages.toList();

              return ListView.builder(
                reverse: true,
                padding: const EdgeInsets.all(16),
                itemCount: messages.length,
                itemBuilder: (context, index) {
                  return _MessageBubble(
                    message: messages[messages.length - 1 - index],
                  );
                },
              );
            }),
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
  const _ChatAvatar();

  @override
  Widget build(BuildContext context) {
    return const CircleAvatar(
      backgroundColor: AppColors.purpleChipBg,
      foregroundColor: AppColors.accentPurple,
      child: Text('V'),
    );
  }
}

List<Widget> _buildThreadActions() {
  return const [
    IconButton(
      tooltip: 'Search messages',
      onPressed: null,
      icon: Icon(Icons.search_rounded),
    ),
    IconButton(
      tooltip: 'Pinned messages',
      onPressed: null,
      icon: Icon(Icons.push_pin_outlined),
    ),
    IconButton(
      tooltip: 'Shared media',
      onPressed: null,
      icon: Icon(Icons.photo_library_outlined),
    ),
    IconButton(
      tooltip: 'More options',
      onPressed: null,
      icon: Icon(Icons.more_horiz_rounded),
    ),
  ];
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
