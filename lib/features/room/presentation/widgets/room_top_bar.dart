import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';

class RoomTopBar extends StatelessWidget {
  const RoomTopBar({required this.roomId, super.key});

  final String roomId;

  @override
  Widget build(BuildContext context) {
    final inviteLink = '${Uri.base.origin}/room/$roomId';

    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          const Icon(Icons.play_circle_fill_rounded, color: AppColors.primary, size: 24),
          const SizedBox(width: AppSpacing.sm),
          const Text(
            'WatchTogether',
            style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary),
          ),
          const Spacer(),
          Text(
            roomId.split('-').first,
            style: const TextStyle(color: AppColors.textTertiary, fontSize: 12),
          ),
          const SizedBox(width: AppSpacing.sm),
          OutlinedButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: inviteLink));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Invite link copied')),
                );
              }
            },
            icon: const Icon(Icons.link, size: 16),
            label: const Text('Copy invite'),
          ),
        ],
      ),
    );
  }
}
