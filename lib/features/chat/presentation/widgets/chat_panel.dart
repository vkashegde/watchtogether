import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';
import 'package:watch_together/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:watch_together/features/chat/presentation/cubit/chat_state.dart';
import 'package:watch_together/features/chat/presentation/widgets/chat_composer.dart';
import 'package:watch_together/features/chat/presentation/widgets/chat_message_bubble.dart';
import 'package:watch_together/features/room/presentation/cubit/room_cubit.dart';
import 'package:watch_together/features/room/presentation/cubit/room_state.dart';

/// The room's chat column. Resolves each message's author name via
/// [RoomCubit]'s participant list rather than duplicating `display_name`
/// onto every message row — [Message] itself only ever carries `userId`,
/// matching the product's data model exactly.
class ChatPanel extends StatelessWidget {
  const ChatPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Chat',
              style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
            ),
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: BlocBuilder<ChatCubit, ChatState>(
            builder: (context, chatState) {
              if (chatState.isLoading) {
                return const Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              }
              if (chatState.messages.isEmpty) {
                return const Center(
                  child: Text(
                    'No messages yet',
                    style: TextStyle(color: AppColors.textTertiary, fontSize: 13),
                  ),
                );
              }
              final roomState = context.watch<RoomCubit>().state;
              final currentUserId = roomState is RoomActive ? roomState.currentUserId : null;
              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                itemCount: chatState.messages.length,
                itemBuilder: (context, index) {
                  final message = chatState.messages[index];
                  final authorName = roomState is RoomActive
                      ? roomState.displayNameOf(message.userId)
                      : 'Guest';
                  return ChatMessageBubble(
                    message: message,
                    authorName: authorName,
                    isOwn: message.userId == currentUserId,
                  );
                },
              );
            },
          ),
        ),
        const ChatComposer(),
      ],
    );
  }
}
