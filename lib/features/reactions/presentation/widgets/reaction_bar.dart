import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';
import 'package:watch_together/features/reactions/domain/entities/reaction.dart';
import 'package:watch_together/features/reactions/presentation/cubit/reaction_cubit.dart';

/// The five quick-react buttons, pinned near the bottom of the video area.
class ReactionBar extends StatelessWidget {
  const ReactionBar({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surfaceOverlay.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final emoji in reactionEmojiOptions)
              _ReactionButton(
                emoji: emoji,
                onTap: () => context.read<ReactionCubit>().sendReaction(emoji),
              ),
          ],
        ),
      ),
    );
  }
}

class _ReactionButton extends StatelessWidget {
  const _ReactionButton({required this.emoji, required this.onTap});

  final String emoji;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xs),
        child: Text(emoji, style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}
