import 'dart:async';
import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/features/reactions/domain/entities/reaction.dart';
import 'package:watch_together/features/reactions/domain/repositories/reactions_repository.dart';
import 'package:watch_together/features/reactions/presentation/cubit/reaction_state.dart';

/// The floating-reaction animation is entirely cubit-owned: every insert
/// from Realtime (including the sender's own — there's no local-optimistic
/// special case, one code path handles everyone identically) adds an
/// entry and self-schedules its own removal, so widgets only ever render
/// `state.floatingReactions` and never manage a timer themselves.
class ReactionCubit extends Cubit<ReactionState> {
  ReactionCubit({
    required String roomId,
    required String userId,
    required ReactionsRepository reactionsRepository,
  })  : _roomId = roomId,
        _userId = userId,
        _reactionsRepository = reactionsRepository,
        super(const ReactionState()) {
    _subscription = _reactionsRepository.watchReactions(roomId).listen(_onReaction);
  }

  static const _floatDuration = Duration(milliseconds: 2500);

  final String _roomId;
  final String _userId;
  final ReactionsRepository _reactionsRepository;
  final Random _random = Random();
  StreamSubscription<Reaction>? _subscription;

  Future<void> sendReaction(String emoji) {
    return _reactionsRepository.sendReaction(roomId: _roomId, userId: _userId, emoji: emoji);
  }

  void _onReaction(Reaction reaction) {
    final entry = FloatingReaction(
      id: reaction.id,
      emoji: reaction.emoji,
      horizontalOffset: _random.nextDouble(),
    );
    emit(ReactionState(floatingReactions: [...state.floatingReactions, entry]));
    unawaited(Future.delayed(_floatDuration, () => _removeFloatingReaction(entry.id)));
  }

  void _removeFloatingReaction(String id) {
    if (isClosed) return;
    emit(
      ReactionState(
        floatingReactions: state.floatingReactions.where((r) => r.id != id).toList(),
      ),
    );
  }

  @override
  Future<void> close() {
    unawaited(_subscription?.cancel());
    return super.close();
  }
}
