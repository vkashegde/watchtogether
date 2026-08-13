import 'package:postgrest/postgrest.dart';
import 'package:watch_together/core/errors/failures.dart';
import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/room/data/datasources/room_remote_datasource.dart';
import 'package:watch_together/features/room/domain/entities/participant.dart';
import 'package:watch_together/features/room/domain/entities/room.dart';
import 'package:watch_together/features/room/domain/repositories/room_repository.dart';

class RoomRepositoryImpl implements RoomRepository {
  const RoomRepositoryImpl(this._remoteDataSource);

  final RoomRemoteDataSource _remoteDataSource;

  @override
  Future<Result<Room>> createRoom({required String hostId}) async {
    try {
      final room = await _remoteDataSource.createRoom(hostId: hostId);
      return Result.success(room);
    } on PostgrestException catch (e) {
      return Result.failure(ServerFailure(e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Result<Room>> getRoom(String roomId) async {
    try {
      final room = await _remoteDataSource.getRoom(roomId);
      if (room == null) {
        return const Result.failure(NotFoundFailure('Room not found.'));
      }
      return Result.success(room);
    } on PostgrestException catch (e) {
      return Result.failure(ServerFailure(e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Result<Participant>> joinRoom({
    required String roomId,
    required String userId,
    required String displayName,
  }) async {
    try {
      final participant = await _remoteDataSource.joinRoom(
        roomId: roomId,
        userId: userId,
        displayName: displayName,
      );
      return Result.success(participant);
    } on PostgrestException catch (e) {
      return Result.failure(ServerFailure(e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Stream<List<Participant>> watchParticipants(String roomId) {
    return _remoteDataSource.watchParticipants(roomId);
  }
}
