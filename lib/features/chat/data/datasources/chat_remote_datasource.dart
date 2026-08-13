import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:watch_together/features/chat/data/models/message_model.dart';

abstract interface class ChatRemoteDataSource {
  Future<List<MessageModel>> getMessages(String roomId, {int limit = 50});

  Future<void> sendMessage({
    required String roomId,
    required String userId,
    required String text,
  });

  Stream<MessageModel> watchNewMessages(String roomId);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  ChatRemoteDataSourceImpl(this._client);

  final SupabaseClient _client;

  @override
  Future<List<MessageModel>> getMessages(String roomId, {int limit = 50}) async {
    final rows = await _client
        .from('messages')
        .select()
        .eq('room_id', roomId)
        .order('created_at')
        .limit(limit);
    return rows.map(MessageModel.fromJson).toList();
  }

  @override
  Future<void> sendMessage({
    required String roomId,
    required String userId,
    required String text,
  }) {
    return _client.from('messages').insert({
      'room_id': roomId,
      'user_id': userId,
      'message': text,
    });
  }

  @override
  Stream<MessageModel> watchNewMessages(String roomId) {
    late final StreamController<MessageModel> controller;
    RealtimeChannel? channel;

    void start() {
      channel = _client
          .channel('messages:room_id=$roomId')
          .onPostgresChanges(
            event: PostgresChangeEvent.insert,
            schema: 'public',
            table: 'messages',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'room_id',
              value: roomId,
            ),
            callback: (payload) => controller.add(MessageModel.fromJson(payload.newRecord)),
          )
          .subscribe();
    }

    controller = StreamController<MessageModel>.broadcast(
      onListen: start,
      onCancel: () {
        channel?.unsubscribe();
        controller.close();
      },
    );
    return controller.stream;
  }
}
