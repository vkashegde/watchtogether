import 'package:equatable/equatable.dart';

/// The five reactions supported by the room's reaction bar — matches the
/// database `check (emoji in (...))` constraint exactly.
const List<String> reactionEmojiOptions = ['❤️', '😂', '😮', '😭', '🔥'];

class Reaction extends Equatable {
  const Reaction({
    required this.id,
    required this.roomId,
    required this.userId,
    required this.emoji,
    required this.createdAt,
  });

  final String id;
  final String roomId;
  final String userId;
  final String emoji;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, roomId, userId, emoji, createdAt];
}
