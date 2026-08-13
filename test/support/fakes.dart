import 'dart:async';

import 'package:watch_together/core/errors/failures.dart';
import 'package:watch_together/core/session/session_service.dart';
import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/reactions/domain/entities/reaction.dart';
import 'package:watch_together/features/reactions/domain/repositories/reactions_repository.dart';
import 'package:watch_together/features/room/domain/entities/participant.dart';
import 'package:watch_together/features/room/domain/entities/room.dart';
import 'package:watch_together/features/room/domain/repositories/room_repository.dart';

class FakeSessionService implements SessionService {
  FakeSessionService({this.userId = 'user-1'});

  final String userId;

  @override
  String? get currentUserId => userId;

  @override
  Future<Result<String>> ensureSignedIn() async => Result.success(userId);
}

class FakeRoomRepository implements RoomRepository {
  FakeRoomRepository({this.rooms = const {}});

  final Map<String, Room> rooms;
  bool createRoomShouldFail = false;

  @override
  Future<Result<Room>> createRoom({required String hostId}) async {
    if (createRoomShouldFail) {
      return const Result.failure(ServerFailure('create failed'));
    }
    return Result.success(
      Room(
        id: 'new-room',
        hostId: hostId,
        createdAt: DateTime.now(),
        status: RoomStatus.active,
      ),
    );
  }

  @override
  Future<Result<Room>> getRoom(String roomId) async {
    final room = rooms[roomId];
    if (room == null) {
      return const Result.failure(NotFoundFailure('Room not found.'));
    }
    return Result.success(room);
  }

  @override
  Future<Result<Participant>> joinRoom({
    required String roomId,
    required String userId,
    required String displayName,
  }) async {
    return Result.success(
      Participant(
        id: 'p-$userId',
        roomId: roomId,
        userId: userId,
        displayName: displayName,
        joinedAt: DateTime.now(),
      ),
    );
  }

  @override
  Stream<List<Participant>> watchParticipants(String roomId) => const Stream.empty();
}

class FakeReactionsRepository implements ReactionsRepository {
  final _controller = StreamController<Reaction>.broadcast();
  final List<String> sentEmojis = [];

  void emitReaction(Reaction reaction) => _controller.add(reaction);

  @override
  Future<Result<void>> sendReaction({
    required String roomId,
    required String userId,
    required String emoji,
  }) async {
    sentEmojis.add(emoji);
    return const Result.success(null);
  }

  @override
  Stream<Reaction> watchReactions(String roomId) => _controller.stream;

  Future<void> dispose() => _controller.close();
}
