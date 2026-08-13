import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:watch_together/features/reactions/data/models/reaction_model.dart';

abstract interface class ReactionsRemoteDataSource {
  Future<void> sendReaction({
    required String roomId,
    required String userId,
    required String emoji,
  });

  Stream<ReactionModel> watchReactions(String roomId);
}

class ReactionsRemoteDataSourceImpl implements ReactionsRemoteDataSource {
  ReactionsRemoteDataSourceImpl(this._client);

  final SupabaseClient _client;

  @override
  Future<void> sendReaction({
    required String roomId,
    required String userId,
    required String emoji,
  }) {
    return _client.from('reactions').insert({
      'room_id': roomId,
      'user_id': userId,
      'emoji': emoji,
    });
  }

  @override
  Stream<ReactionModel> watchReactions(String roomId) {
    late final StreamController<ReactionModel> controller;
    RealtimeChannel? channel;

    void start() {
      channel = _client
          .channel('reactions:room_id=$roomId')
          .onPostgresChanges(
            event: PostgresChangeEvent.insert,
            schema: 'public',
            table: 'reactions',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'room_id',
              value: roomId,
            ),
            callback: (payload) => controller.add(ReactionModel.fromJson(payload.newRecord)),
          )
          .subscribe();
    }

    controller = StreamController<ReactionModel>.broadcast(
      onListen: start,
      onCancel: () {
        channel?.unsubscribe();
        controller.close();
      },
    );
    return controller.stream;
  }
}
