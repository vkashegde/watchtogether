import 'package:watch_together/features/reactions/domain/entities/reaction.dart';

final class ReactionModel extends Reaction {
  const ReactionModel({
    required super.id,
    required super.roomId,
    required super.userId,
    required super.emoji,
    required super.createdAt,
  });

  factory ReactionModel.fromJson(Map<String, dynamic> json) {
    return ReactionModel(
      id: json['id'] as String,
      roomId: json['room_id'] as String,
      userId: json['user_id'] as String,
      emoji: json['emoji'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
