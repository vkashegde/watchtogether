import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/features/media/domain/entities/media_connection_state.dart';
import 'package:watch_together/features/media/domain/repositories/media_repository.dart';
import 'package:watch_together/features/media/presentation/cubit/media_state.dart';

class MediaCubit extends Cubit<MediaState> {
  MediaCubit({
    required String roomId,
    required String identity,
    required MediaRepository mediaRepository,
  })  : _roomId = roomId,
        _identity = identity,
        _mediaRepository = mediaRepository,
        super(const MediaState()) {
    _connectionSubscription = _mediaRepository.connectionState.listen(
      (connectionState) => emit(state.copyWith(connectionState: connectionState)),
    );
    _streamingSubscription = _mediaRepository.isHostStreaming.listen(
      (isStreaming) => emit(state.copyWith(isHostStreaming: isStreaming)),
    );
    unawaited(_attemptConnect());
  }

  final String _roomId;
  final String _identity;
  final MediaRepository _mediaRepository;
  StreamSubscription<MediaConnectionState>? _connectionSubscription;
  StreamSubscription<bool>? _streamingSubscription;

  /// Attempted eagerly on room entry so the video area reflects reality
  /// (configured vs. not) without the user having to press anything.
  /// Without a token-minting endpoint this always resolves to
  /// [MediaConnectionState.unconfigured] — the repository's
  /// `connectionState` stream already carries that outcome before it
  /// throws, so there's nothing further for this catch block to do.
  Future<void> _attemptConnect() async {
    try {
      await _mediaRepository.connectToRoom(roomId: _roomId, identity: _identity);
    } catch (_) {
      // Outcome already reflected via the connectionState stream.
    }
  }

  Future<void> shareScreen() => _mediaRepository.publishHostStream();

  Future<void> stopSharing() => _mediaRepository.stopHostStream();

  Future<void> setMuted(bool muted) => _mediaRepository.setMuted(muted);

  @override
  Future<void> close() {
    unawaited(_connectionSubscription?.cancel());
    unawaited(_streamingSubscription?.cancel());
    unawaited(_mediaRepository.disconnect());
    return super.close();
  }
}
