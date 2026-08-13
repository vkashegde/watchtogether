import 'package:flutter/material.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';

class ParticipantAvatar extends StatelessWidget {
  const ParticipantAvatar({required this.displayName, super.key, this.isHost = false});

  final String displayName;
  final bool isHost;

  @override
  Widget build(BuildContext context) {
    final initial = displayName.trim().isEmpty ? '?' : displayName.trim()[0].toUpperCase();
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primaryTint,
                child: Text(
                  initial,
                  style: const TextStyle(
                    color: AppColors.onPrimaryTint,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (isHost)
                const Positioned(
                  right: -2,
                  bottom: -2,
                  child: _HostBadge(),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          SizedBox(
            width: 64,
            child: Text(
              displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

class _HostBadge extends StatelessWidget {
  const _HostBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(
        color: AppColors.background,
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.star, size: 12, color: AppColors.warning),
    );
  }
}
