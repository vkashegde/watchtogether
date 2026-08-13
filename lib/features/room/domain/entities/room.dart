import 'package:equatable/equatable.dart';

enum RoomStatus { active, ended }

class Room extends Equatable {
  const Room({
    required this.id,
    required this.hostId,
    required this.createdAt,
    required this.status,
  });

  final String id;
  final String hostId;
  final DateTime createdAt;
  final RoomStatus status;

  @override
  List<Object?> get props => [id, hostId, createdAt, status];
}
