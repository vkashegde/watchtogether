import 'package:watch_together/features/room/domain/entities/room.dart';

final class RoomModel extends Room {
  const RoomModel({
    required super.id,
    required super.hostId,
    required super.createdAt,
    required super.status,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'] as String,
      hostId: json['host_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      status: RoomStatus.values.byName(json['status'] as String),
    );
  }
}
