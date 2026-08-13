import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_together/core/di/injection_container.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';
import 'package:watch_together/core/widgets/app_button.dart';
import 'package:watch_together/features/room/presentation/cubit/room_cubit.dart';
import 'package:watch_together/features/room/presentation/cubit/room_state.dart';
import 'package:watch_together/features/room/presentation/widgets/room_active_view.dart';
import 'package:watch_together/routing/route_paths.dart';

class RoomPage extends StatefulWidget {
  const RoomPage({required this.roomId, super.key});

  final String roomId;

  @override
  State<RoomPage> createState() => _RoomPageState();
}

class _RoomPageState extends State<RoomPage> {
  late final RoomCubit _roomCubit = sl<RoomCubit>()..enterRoom(widget.roomId);

  @override
  void dispose() {
    _roomCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _roomCubit,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: BlocBuilder<RoomCubit, RoomState>(
            builder: (context, state) {
              return switch (state) {
                RoomLoading() => const Center(child: CircularProgressIndicator()),
                RoomNotFound() => const _RoomMessage(
                    icon: Icons.link_off,
                    title: 'This room doesn\'t exist',
                    subtitle: 'The link may be mistyped or the room may have ended.',
                  ),
                RoomError(:final message) => _RoomMessage(
                    icon: Icons.error_outline,
                    title: 'Something went wrong',
                    subtitle: message,
                  ),
                RoomActive() => RoomActiveView(state: state),
              };
            },
          ),
        ),
      ),
    );
  }
}

class _RoomMessage extends StatelessWidget {
  const _RoomMessage({required this.icon, required this.title, required this.subtitle});

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: AppColors.textTertiary),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Back to home',
              onPressed: () => context.go(RoutePaths.home),
            ),
          ],
        ),
      ),
    );
  }
}
