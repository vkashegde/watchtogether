import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/reactions/domain/entities/reaction.dart';

abstract class ReactionsRepository {
  Future<Result<void>> sendReaction({
    required String roomId,
    required String userId,
    required String emoji,
  });

  /// INSERT-only realtime stream — reactions are fire-and-forget events,
  /// never queried for history and never persistently counted.
  Stream<Reaction> watchReactions(String roomId);
}
