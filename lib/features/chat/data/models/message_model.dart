import 'package:watch_together/features/chat/domain/entities/message.dart';

final class MessageModel extends Message {
  const MessageModel({
    required super.id,
    required super.roomId,
    required super.userId,
    required super.message,
    required super.createdAt,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] as String,
      roomId: json['room_id'] as String,
      userId: json['user_id'] as String,
      message: json['message'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
