import 'package:equatable/equatable.dart';
import 'package:watch_together/features/room/domain/entities/participant.dart';
import 'package:watch_together/features/room/domain/entities/room.dart';

sealed class RoomState extends Equatable {
  const RoomState();

  @override
  List<Object?> get props => [];
}

final class RoomLoading extends RoomState {
  const RoomLoading();
}

/// The room id in the URL doesn't match any row — an expected outcome for
/// a stale/mistyped link, not an exceptional one.
final class RoomNotFound extends RoomState {
  const RoomNotFound();
}

final class RoomError extends RoomState {
  const RoomError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class RoomActive extends RoomState {
  const RoomActive({
    required this.room,
    required this.participants,
    required this.currentUserId,
    required this.isHost,
  });

  final Room room;
  final List<Participant> participants;
  final String currentUserId;
  final bool isHost;

  String displayNameOf(String userId) {
    for (final participant in participants) {
      if (participant.userId == userId) return participant.displayName;
    }
    return 'Guest';
  }

  @override
  List<Object?> get props => [room, participants, currentUserId, isHost];
}
