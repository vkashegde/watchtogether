import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/core/di/injection_container.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';
import 'package:watch_together/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:watch_together/features/chat/presentation/widgets/chat_panel.dart';
import 'package:watch_together/features/media/presentation/cubit/media_cubit.dart';
import 'package:watch_together/features/media/presentation/widgets/room_video_area.dart';
import 'package:watch_together/features/reactions/presentation/cubit/reaction_cubit.dart';
import 'package:watch_together/features/reactions/presentation/widgets/reaction_bar.dart';
import 'package:watch_together/features/reactions/presentation/widgets/reaction_overlay.dart';
import 'package:watch_together/features/room/presentation/cubit/room_state.dart';
import 'package:watch_together/features/room/presentation/widgets/participants_strip.dart';
import 'package:watch_together/features/room/presentation/widgets/room_top_bar.dart';

/// Renders once per room visit — [MultiBlocProvider]'s children stay
/// mounted across [RoomCubit] rebuilds (new participant lists, etc.), so
/// Chat/Reaction/Media get created exactly once per room, not once per
/// state emission.
class RoomActiveView extends StatelessWidget {
  const RoomActiveView({required this.state, super.key});

  static const _wideBreakpoint = 900.0;
  static const _sidePanelWidth = 320.0;

  final RoomActive state;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ChatCubit>(
          create: (_) => sl<ChatCubit>(param1: state.room.id, param2: state.currentUserId),
        ),
        BlocProvider<ReactionCubit>(
          create: (_) => sl<ReactionCubit>(param1: state.room.id, param2: state.currentUserId),
        ),
        BlocProvider<MediaCubit>(
          create: (_) => sl<MediaCubit>(param1: state.room.id, param2: state.currentUserId),
        ),
      ],
      child: Column(
        children: [
          RoomTopBar(roomId: state.room.id),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= _wideBreakpoint;
                return isWide ? _WideLayout(state: state) : _NarrowLayout(state: state);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _WideLayout extends StatelessWidget {
  const _WideLayout({required this.state});

  final RoomActive state;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _VideoStack(isHost: state.isHost)),
        Container(
          width: RoomActiveView._sidePanelWidth,
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(left: BorderSide(color: AppColors.border)),
          ),
          child: _SidePanel(state: state),
        ),
      ],
    );
  }
}

class _NarrowLayout extends StatelessWidget {
  const _NarrowLayout({required this.state});

  final RoomActive state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 3, child: _VideoStack(isHost: state.isHost)),
        Expanded(
          flex: 2,
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: _SidePanel(state: state),
          ),
        ),
      ],
    );
  }
}

class _VideoStack extends StatelessWidget {
  const _VideoStack({required this.isHost});

  final bool isHost;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Stack(
        children: [
          Positioned.fill(child: RoomVideoArea(isHost: isHost)),
          const Positioned.fill(child: ReactionOverlay()),
          const Positioned(
            left: 0,
            right: 0,
            bottom: AppSpacing.md,
            child: Center(child: ReactionBar()),
          ),
        ],
      ),
    );
  }
}

class _SidePanel extends StatelessWidget {
  const _SidePanel({required this.state});

  final RoomActive state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ParticipantsStrip(participants: state.participants, hostId: state.room.hostId),
        const Expanded(child: ChatPanel()),
      ],
    );
  }
}
