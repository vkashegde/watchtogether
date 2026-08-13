import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/room/domain/entities/participant.dart';
import 'package:watch_together/features/room/domain/entities/room.dart';

abstract class RoomRepository {
  Future<Result<Room>> createRoom({required String hostId});

  Future<Result<Room>> getRoom(String roomId);

  Future<Result<Participant>> joinRoom({
    required String roomId,
    required String userId,
    required String displayName,
  });

  Stream<List<Participant>> watchParticipants(String roomId);
}
