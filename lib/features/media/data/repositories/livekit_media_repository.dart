import 'dart:async';

import 'package:livekit_client/livekit_client.dart' as lk;
import 'package:watch_together/core/config/env_config.dart';
import 'package:watch_together/features/media/data/exceptions/media_not_configured_exception.dart';
import 'package:watch_together/features/media/domain/entities/media_connection_state.dart';
import 'package:watch_together/features/media/domain/repositories/media_repository.dart';

/// The only file in this app that imports `livekit_client` — the concrete
/// `lk.Room` instance never escapes this class, so nothing above the data
/// layer can end up depending on a LiveKit type.
class LiveKitMediaRepository implements MediaRepository {
  lk.Room? _room;
  lk.EventsListener<lk.RoomEvent>? _roomListener;
  final _connectionStateController =
      StreamController<MediaConnectionState>.broadcast();
  final _isHostStreamingController = StreamController<bool>.broadcast();

  @override
  Stream<MediaConnectionState> get connectionState => _connectionStateController.stream;

  @override
  Stream<bool> get isHostStreaming => _isHostStreamingController.stream;

  @override
  Future<void> connectToRoom({
    required String roomId,
    required String identity,
    String? token,
  }) async {
    if (EnvConfig.liveKitUrl.isEmpty || token == null || token.isEmpty) {
      _connectionStateController.add(MediaConnectionState.unconfigured);
      throw const MediaNotConfiguredException();
    }

    _connectionStateController.add(MediaConnectionState.connecting);
    final room = lk.Room();
    _room = room;

    final listener = room.createListener();
    _roomListener = listener;
    listener
      ..on<lk.RoomConnectedEvent>(
        (_) => _connectionStateController.add(MediaConnectionState.connected),
      )
      ..on<lk.RoomDisconnectedEvent>(
        (_) => _connectionStateController.add(MediaConnectionState.disconnected),
      )
      ..on<lk.TrackSubscribedEvent>((_) => _isHostStreamingController.add(true))
      ..on<lk.TrackUnsubscribedEvent>((_) => _isHostStreamingController.add(false));

    try {
      await room.connect(EnvConfig.liveKitUrl, token);
    } catch (_) {
      _connectionStateController.add(MediaConnectionState.failed);
      rethrow;
    }
  }

  @override
  Future<void> disconnect() async {
    await _roomListener?.dispose();
    await _room?.disconnect();
    _roomListener = null;
    _room = null;
    _connectionStateController.add(MediaConnectionState.disconnected);
  }

  @override
  Future<void> publishHostStream() async {
    await _room?.localParticipant?.setScreenShareEnabled(true);
  }

  @override
  Future<void> stopHostStream() async {
    await _room?.localParticipant?.setScreenShareEnabled(false);
  }

  @override
  Future<void> setMuted(bool muted) async {
    await _room?.localParticipant?.setMicrophoneEnabled(!muted);
  }

  Future<void> dispose() async {
    await disconnect();
    await _connectionStateController.close();
    await _isHostStreamingController.close();
  }
}
