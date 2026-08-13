import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/core/theme/app_colors.dart';
import 'package:watch_together/core/theme/app_spacing.dart';
import 'package:watch_together/core/widgets/app_button.dart';
import 'package:watch_together/core/widgets/app_text_field.dart';
import 'package:watch_together/features/home/presentation/cubit/home_cubit.dart';
import 'package:watch_together/features/home/presentation/cubit/home_state.dart';

class JoinRoomCard extends StatefulWidget {
  const JoinRoomCard({super.key});

  @override
  State<JoinRoomCard> createState() => _JoinRoomCardState();
}

class _JoinRoomCardState extends State<JoinRoomCard> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit(BuildContext context) {
    context.read<HomeCubit>().joinRoom(_controller.text);
  }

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
              'Join a room',
              style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
            ),
            const SizedBox(height: AppSpacing.xs),
            const Text(
              'Enter a room code or paste an invite link.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              hintText: 'Room code or link',
              controller: _controller,
              textInputAction: TextInputAction.go,
              onFieldSubmitted: (_) => _submit(context),
            ),
            const SizedBox(height: AppSpacing.sm),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return AppButton(
                  label: 'Join Room',
                  variant: AppButtonVariant.outlined,
                  expand: true,
                  isLoading: state is HomeSubmitting,
                  onPressed: () => _submit(context),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
