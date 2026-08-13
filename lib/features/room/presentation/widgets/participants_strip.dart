import 'package:flutter/material.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';
import 'package:watch_together/features/room/domain/entities/participant.dart';
import 'package:watch_together/features/room/presentation/widgets/participant_avatar.dart';

class ParticipantsStrip extends StatelessWidget {
  const ParticipantsStrip({required this.participants, required this.hostId, super.key});

  final List<Participant> participants;
  final String hostId;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
          child: Text(
            'Participants — ${participants.length}',
            style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
          ),
        ),
        SizedBox(
          height: 76,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            children: [
              for (final participant in participants)
                ParticipantAvatar(
                  displayName: participant.displayName,
                  isHost: participant.userId == hostId,
                ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
