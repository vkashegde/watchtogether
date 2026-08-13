import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';
import 'package:watch_together/features/media/domain/entities/media_connection_state.dart';
import 'package:watch_together/features/media/presentation/cubit/media_cubit.dart';
import 'package:watch_together/features/media/presentation/cubit/media_state.dart';

/// The dominant panel of the room screen. Never renders an actual video
/// frame — there's no LiveKit Cloud token-minting endpoint in this phase
/// (see [MediaCubit]) — so this is purely state-driven placeholders, plus
/// the host's screen-share control.
class RoomVideoArea extends StatelessWidget {
  const RoomVideoArea({required this.isHost, super.key});

  final bool isHost;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: BlocBuilder<MediaCubit, MediaState>(
        builder: (context, state) {
          return Stack(
            alignment: Alignment.center,
            children: [
              _StatusPlaceholder(state: state),
              if (isHost)
                Positioned(
                  right: AppSpacing.md,
                  bottom: AppSpacing.md,
                  child: _ShareScreenButton(state: state),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _StatusPlaceholder extends StatelessWidget {
  const _StatusPlaceholder({required this.state});

  final MediaState state;

  @override
  Widget build(BuildContext context) {
    final (icon, title, subtitle) = switch (state.connectionState) {
      MediaConnectionState.unconfigured => (
          Icons.videocam_off_outlined,
          'Screen sharing isn\'t configured yet',
          'Add LiveKit credentials to enable live video in a future phase.',
        ),
      MediaConnectionState.connecting => (
          Icons.sync,
          'Connecting to media...',
          null,
        ),
      MediaConnectionState.failed => (
          Icons.error_outline,
          'Couldn\'t connect to media',
          'Check your LiveKit configuration and try again.',
        ),
      MediaConnectionState.disconnected => (
          Icons.videocam_off_outlined,
          'Not connected',
          null,
        ),
      MediaConnectionState.connected when state.isHostStreaming => (
          Icons.live_tv_outlined,
          'Host is sharing',
          null,
        ),
      MediaConnectionState.connected => (
          Icons.hourglass_empty,
          'Waiting for the host to start sharing',
          null,
        ),
    };

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 40, color: AppColors.textTertiary),
        const SizedBox(height: AppSpacing.sm),
        Text(
          title,
          style: const TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textTertiary, fontSize: 12),
            ),
          ),
        ],
      ],
    );
  }
}

class _ShareScreenButton extends StatelessWidget {
  const _ShareScreenButton({required this.state});

  final MediaState state;

  @override
  Widget build(BuildContext context) {
    final isConnected = state.connectionState == MediaConnectionState.connected;
    final button = OutlinedButton.icon(
      onPressed: isConnected
          ? () => context.read<MediaCubit>().shareScreen()
          : null,
      icon: const Icon(Icons.screen_share_outlined, size: 18),
      label: const Text('Share your screen'),
    );
    if (isConnected) return button;
    return Tooltip(
      message: 'Media isn\'t configured yet',
      child: button,
    );
  }
}
