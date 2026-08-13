import 'package:equatable/equatable.dart';

class Participant extends Equatable {
  const Participant({
    required this.id,
    required this.roomId,
    required this.userId,
    required this.displayName,
    required this.joinedAt,
  });

  final String id;
  final String roomId;
  final String userId;
  final String displayName;
  final DateTime joinedAt;

  @override
  List<Object?> get props => [id, roomId, userId, displayName, joinedAt];
}
