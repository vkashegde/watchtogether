import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/features/reactions/presentation/cubit/reaction_cubit.dart';
import 'package:watch_together/features/reactions/presentation/cubit/reaction_state.dart';

/// Renders [ReactionState.floatingReactions] as rising, fading emoji over
/// the video area. Purely presentational — the cubit owns the list and
/// the timing; this widget just animates whatever it's handed and stops
/// existing the instant the cubit drops an entry.
class ReactionOverlay extends StatelessWidget {
  const ReactionOverlay({super.key});

  static const _floatDuration = Duration(milliseconds: 2500);
  static const _riseDistance = 160.0;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return BlocBuilder<ReactionCubit, ReactionState>(
            builder: (context, state) {
              return Stack(
                children: [
                  for (final reaction in state.floatingReactions)
                    Positioned(
                      key: ValueKey(reaction.id),
                      left: reaction.horizontalOffset * (constraints.maxWidth - 40),
                      bottom: 24,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: _floatDuration,
                        curve: Curves.easeOut,
                        builder: (context, t, child) {
                          return Opacity(
                            opacity: 1 - t,
                            child: Transform.translate(
                              offset: Offset(0, -t * _riseDistance),
                              child: child,
                            ),
                          );
                        },
                        child: Text(
                          reaction.emoji,
                          style: const TextStyle(fontSize: 32),
                        ),
                      ),
                    ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
