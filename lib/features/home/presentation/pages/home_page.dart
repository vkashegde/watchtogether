import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:watch_together/core/di/injection_container.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';
import 'package:watch_together/features/home/presentation/cubit/home_cubit.dart';
import 'package:watch_together/features/home/presentation/cubit/home_state.dart';
import 'package:watch_together/features/home/presentation/widgets/app_logo.dart';
import 'package:watch_together/features/home/presentation/widgets/create_room_card.dart';
import 'package:watch_together/features/home/presentation/widgets/join_room_card.dart';
import 'package:watch_together/routing/route_paths.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeCubit>(),
      child: BlocListener<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state is HomeSuccess) {
            context.go(RoutePaths.roomPath(state.roomId));
          } else if (state is HomeFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const AppLogo(),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        'Watch together. Anywhere.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      const Text(
                        'Create a room, invite your people, and watch together in real time.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const CreateRoomCard(),
                      const SizedBox(height: AppSpacing.md),
                      const JoinRoomCard(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
