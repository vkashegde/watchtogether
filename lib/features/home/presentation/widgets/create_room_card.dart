import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';
import 'package:watch_together/core/widgets/app_button.dart';
import 'package:watch_together/features/home/presentation/cubit/home_cubit.dart';
import 'package:watch_together/features/home/presentation/cubit/home_state.dart';

class CreateRoomCard extends StatelessWidget {
  const CreateRoomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Start a new room',
              style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
            ),
            const SizedBox(height: AppSpacing.xs),
            const Text(
              'Share your screen and invite others to watch along.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: AppSpacing.md),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return AppButton(
                  label: 'Create Room',
                  expand: true,
                  isLoading: state is HomeSubmitting,
                  onPressed: () => context.read<HomeCubit>().createRoom(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
