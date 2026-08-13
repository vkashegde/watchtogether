import 'package:equatable/equatable.dart';

class Message extends Equatable {
  const Message({
    required this.id,
    required this.roomId,
    required this.userId,
    required this.message,
    required this.createdAt,
  });

  final String id;
  final String roomId;
  final String userId;
  final String message;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, roomId, userId, message, createdAt];
}
