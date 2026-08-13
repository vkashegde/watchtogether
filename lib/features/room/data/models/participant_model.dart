import 'package:watch_together/features/room/domain/entities/participant.dart';

final class ParticipantModel extends Participant {
  const ParticipantModel({
    required super.id,
    required super.roomId,
    required super.userId,
    required super.displayName,
    required super.joinedAt,
  });

  factory ParticipantModel.fromJson(Map<String, dynamic> json) {
    return ParticipantModel(
      id: json['id'] as String,
      roomId: json['room_id'] as String,
      userId: json['user_id'] as String,
      displayName: json['display_name'] as String,
      joinedAt: DateTime.parse(json['joined_at'] as String),
    );
  }
}
