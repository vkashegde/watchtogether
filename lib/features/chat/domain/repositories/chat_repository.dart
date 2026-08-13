import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/chat/domain/entities/message.dart';

abstract class ChatRepository {
  Future<Result<List<Message>>> getMessages(String roomId, {int limit = 50});

  Future<Result<void>> sendMessage({
    required String roomId,
    required String userId,
    required String text,
  });

  /// INSERT-only realtime stream — messages in this app are never edited
  /// or deleted, so append-only is the whole story.
  Stream<Message> watchNewMessages(String roomId);
}
