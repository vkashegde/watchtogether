import 'package:postgrest/postgrest.dart';
import 'package:watch_together/core/errors/failures.dart';
import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:watch_together/features/chat/domain/entities/message.dart';
import 'package:watch_together/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  const ChatRepositoryImpl(this._remoteDataSource);

  final ChatRemoteDataSource _remoteDataSource;

  @override
  Future<Result<List<Message>>> getMessages(String roomId, {int limit = 50}) async {
    try {
      final messages = await _remoteDataSource.getMessages(roomId, limit: limit);
      return Result.success(messages);
    } on PostgrestException catch (e) {
      return Result.failure(ServerFailure(e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> sendMessage({
    required String roomId,
    required String userId,
    required String text,
  }) async {
    try {
      await _remoteDataSource.sendMessage(roomId: roomId, userId: userId, text: text);
      return const Result.success(null);
    } on PostgrestException catch (e) {
      return Result.failure(ServerFailure(e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Stream<Message> watchNewMessages(String roomId) {
    return _remoteDataSource.watchNewMessages(roomId);
  }
}
