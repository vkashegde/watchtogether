import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/core/errors/failures.dart';
import 'package:watch_together/core/session/session_service.dart';
import 'package:watch_together/core/utils/guest_name_generator.dart';
import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/room/domain/entities/participant.dart';
import 'package:watch_together/features/room/domain/entities/room.dart';
import 'package:watch_together/features/room/domain/repositories/room_repository.dart';
import 'package:watch_together/features/room/presentation/cubit/room_state.dart';

/// Owns the whole "enter a room" flow, regardless of entry path (Create
/// Room, Join Room, or pasting a room link directly): sign in anonymously
/// if needed, validate the room exists, upsert this browser's own
/// participant row, then keep the participant list live via Realtime.
class RoomCubit extends Cubit<RoomState> {
  RoomCubit({
    required SessionService sessionService,
    required RoomRepository roomRepository,
  })  : _sessionService = sessionService,
        _roomRepository = roomRepository,
        super(const RoomLoading());

  final SessionService _sessionService;
  final RoomRepository _roomRepository;
  StreamSubscription<List<Participant>>? _participantsSubscription;

  Future<void> enterRoom(String roomId) async {
    emit(const RoomLoading());

    final userId = await _resolveUserId();
    if (userId == null) return;

    final roomResult = await _roomRepository.getRoom(roomId);
    final Room room;
    switch (roomResult) {
      case Success(:final data):
        room = data;
      case ResultError(:final failure):
        emit(failure is NotFoundFailure ? const RoomNotFound() : RoomError(failure.message));
        return;
    }

    final joinResult = await _roomRepository.joinRoom(
      roomId: roomId,
      userId: userId,
      displayName: generateGuestName(),
    );
    if (joinResult is ResultError<Participant>) {
      emit(RoomError(joinResult.failure.message));
      return;
    }

    unawaited(_participantsSubscription?.cancel());
    _participantsSubscription = _roomRepository.watchParticipants(roomId).listen(
      (participants) {
        emit(
          RoomActive(
            room: room,
            participants: participants,
            currentUserId: userId,
            isHost: room.hostId == userId,
          ),
        );
      },
      onError: (Object error) => emit(RoomError(error.toString())),
    );
  }

  Future<String?> _resolveUserId() async {
    final sessionResult = await _sessionService.ensureSignedIn();
    switch (sessionResult) {
      case Success(:final data):
        return data;
      case ResultError(:final failure):
        emit(RoomError(failure.message));
        return null;
    }
  }

  @override
  Future<void> close() {
    unawaited(_participantsSubscription?.cancel());
    return super.close();
  }
}
