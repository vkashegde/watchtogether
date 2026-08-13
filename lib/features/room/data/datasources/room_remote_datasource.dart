import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:watch_together/features/room/data/models/participant_model.dart';
import 'package:watch_together/features/room/data/models/room_model.dart';

abstract interface class RoomRemoteDataSource {
  Future<RoomModel> createRoom({required String hostId});

  /// Returns `null` when no row matches — a missing room is an expected,
  /// user-facing outcome (a bad/expired link), not an exceptional one.
  Future<RoomModel?> getRoom(String roomId);

  Future<ParticipantModel> joinRoom({
    required String roomId,
    required String userId,
    required String displayName,
  });

  Stream<List<ParticipantModel>> watchParticipants(String roomId);
}

class RoomRemoteDataSourceImpl implements RoomRemoteDataSource {
  RoomRemoteDataSourceImpl(this._client);

  final SupabaseClient _client;

  @override
  Future<RoomModel> createRoom({required String hostId}) async {
    final row = await _client
        .from('rooms')
        .insert({'host_id': hostId})
        .select()
        .single();
    return RoomModel.fromJson(row);
  }

  @override
  Future<RoomModel?> getRoom(String roomId) async {
    final row = await _client.from('rooms').select().eq('id', roomId).maybeSingle();
    return row == null ? null : RoomModel.fromJson(row);
  }

  @override
  Future<ParticipantModel> joinRoom({
    required String roomId,
    required String userId,
    required String displayName,
  }) async {
    final row = await _client
        .from('participants')
        .upsert(
          {
            'room_id': roomId,
            'user_id': userId,
            'display_name': displayName,
          },
          onConflict: 'room_id,user_id',
        )
        .select()
        .single();
    return ParticipantModel.fromJson(row);
  }

  @override
  Stream<List<ParticipantModel>> watchParticipants(String roomId) {
    return _client
        .from('participants')
        .stream(primaryKey: ['id'])
        .eq('room_id', roomId)
        .order('joined_at')
        .map((rows) => rows.map(ParticipantModel.fromJson).toList());
  }
}
