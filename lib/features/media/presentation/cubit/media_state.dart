import 'package:equatable/equatable.dart';
import 'package:watch_together/features/media/domain/entities/media_connection_state.dart';

class MediaState extends Equatable {
  const MediaState({
    this.connectionState = MediaConnectionState.unconfigured,
    this.isHostStreaming = false,
  });

  final MediaConnectionState connectionState;
  final bool isHostStreaming;

  MediaState copyWith({
    MediaConnectionState? connectionState,
    bool? isHostStreaming,
  }) {
    return MediaState(
      connectionState: connectionState ?? this.connectionState,
      isHostStreaming: isHostStreaming ?? this.isHostStreaming,
    );
  }

  @override
  List<Object?> get props => [connectionState, isHostStreaming];
}
