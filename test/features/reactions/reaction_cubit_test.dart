import 'package:flutter_test/flutter_test.dart';
import 'package:watch_together/features/reactions/domain/entities/reaction.dart';
import 'package:watch_together/features/reactions/presentation/cubit/reaction_cubit.dart';

import '../../support/fakes.dart';

void main() {
  test('a realtime reaction is added, then auto-expires', () async {
    final repository = FakeReactionsRepository();
    final cubit = ReactionCubit(
      roomId: 'room-1',
      userId: 'user-1',
      reactionsRepository: repository,
    );

    // Let the constructor's stream subscription attach before emitting.
    await Future<void>.delayed(Duration.zero);

    repository.emitReaction(
      Reaction(
        id: 'r1',
        roomId: 'room-1',
        userId: 'user-2',
        emoji: '🔥',
        createdAt: DateTime.now(),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(cubit.state.floatingReactions, hasLength(1));
    expect(cubit.state.floatingReactions.single.emoji, '🔥');

    await Future<void>.delayed(const Duration(milliseconds: 2600));
    expect(cubit.state.floatingReactions, isEmpty);

    await cubit.close();
    await repository.dispose();
  });

  test('sendReaction forwards the emoji to the repository', () async {
    final repository = FakeReactionsRepository();
    final cubit = ReactionCubit(
      roomId: 'room-1',
      userId: 'user-1',
      reactionsRepository: repository,
    );

    await cubit.sendReaction('❤️');

    expect(repository.sentEmojis, ['❤️']);
    await cubit.close();
    await repository.dispose();
  });
}
