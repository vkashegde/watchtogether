import 'package:postgrest/postgrest.dart';
import 'package:watch_together/core/errors/failures.dart';
import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/reactions/data/datasources/reactions_remote_datasource.dart';
import 'package:watch_together/features/reactions/domain/entities/reaction.dart';
import 'package:watch_together/features/reactions/domain/repositories/reactions_repository.dart';

class ReactionsRepositoryImpl implements ReactionsRepository {
  const ReactionsRepositoryImpl(this._remoteDataSource);

  final ReactionsRemoteDataSource _remoteDataSource;

  @override
  Future<Result<void>> sendReaction({
    required String roomId,
    required String userId,
    required String emoji,
  }) async {
    try {
      await _remoteDataSource.sendReaction(roomId: roomId, userId: userId, emoji: emoji);
      return const Result.success(null);
    } on PostgrestException catch (e) {
      return Result.failure(ServerFailure(e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Stream<Reaction> watchReactions(String roomId) {
    return _remoteDataSource.watchReactions(roomId);
  }
}
