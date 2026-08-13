import 'package:equatable/equatable.dart';

/// One in-flight floating-emoji animation. [horizontalOffset] (0..1, where
/// the widget maps it across the video area's width) is decided once, at
/// creation, so the rise-and-fade animation has a fixed lane instead of
/// jittering.
class FloatingReaction extends Equatable {
  const FloatingReaction({
    required this.id,
    required this.emoji,
    required this.horizontalOffset,
  });

  final String id;
  final String emoji;
  final double horizontalOffset;

  @override
  List<Object?> get props => [id, emoji, horizontalOffset];
}

class ReactionState extends Equatable {
  const ReactionState({this.floatingReactions = const []});

  final List<FloatingReaction> floatingReactions;

  @override
  List<Object?> get props => [floatingReactions];
}
