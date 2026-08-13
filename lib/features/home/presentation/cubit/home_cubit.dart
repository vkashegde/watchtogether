import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/core/session/session_service.dart';
import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/home/presentation/cubit/home_state.dart';
import 'package:watch_together/features/room/domain/repositories/room_repository.dart';

/// "Home" isn't a bounded domain of its own — it's a thin entry point
/// over the room feature, so this cubit depends on [RoomRepository]
/// directly rather than a home-specific repository that would just
/// forward to it.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required SessionService sessionService,
    required RoomRepository roomRepository,
  })  : _sessionService = sessionService,
        _roomRepository = roomRepository,
        super(const HomeInitial());

  final SessionService _sessionService;
  final RoomRepository _roomRepository;

  Future<void> createRoom() async {
    emit(const HomeSubmitting());

    final sessionResult = await _sessionService.ensureSignedIn();
    final String hostId;
    switch (sessionResult) {
      case Success(:final data):
        hostId = data;
      case ResultError(:final failure):
        emit(HomeFailure(failure.message));
        return;
    }

    final roomResult = await _roomRepository.createRoom(hostId: hostId);
    switch (roomResult) {
      case Success(:final data):
        emit(HomeSuccess(data.id));
      case ResultError(:final failure):
        emit(HomeFailure(failure.message));
    }
  }

  Future<void> joinRoom(String input) async {
    final roomId = _parseRoomId(input);
    if (roomId == null) {
      emit(const HomeFailure('Enter a room code or link.'));
      return;
    }

    emit(const HomeSubmitting());
    final roomResult = await _roomRepository.getRoom(roomId);
    switch (roomResult) {
      case Success():
        emit(HomeSuccess(roomId));
      case ResultError(:final failure):
        emit(HomeFailure(failure.message));
    }
  }

  /// Accepts either a bare room id or a pasted room URL — the last
  /// `/`-segment is the room id either way.
  static String? _parseRoomId(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;
    final segments = trimmed.split('/');
    final last = segments.last;
    return last.isEmpty ? null : last;
  }
}
