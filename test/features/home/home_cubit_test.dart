import 'package:flutter_test/flutter_test.dart';
import 'package:watch_together/features/home/presentation/cubit/home_cubit.dart';
import 'package:watch_together/features/home/presentation/cubit/home_state.dart';
import 'package:watch_together/features/room/domain/entities/room.dart';

import '../../support/fakes.dart';

void main() {
  group('HomeCubit.createRoom', () {
    test('emits submitting then success with the new room id', () async {
      final cubit = HomeCubit(
        sessionService: FakeSessionService(),
        roomRepository: FakeRoomRepository(),
      );
      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([isA<HomeSubmitting>(), isA<HomeSuccess>()]),
      );

      await cubit.createRoom();

      await expectation;
      await cubit.close();
    });

    test('emits failure when the repository call fails', () async {
      final repository = FakeRoomRepository()..createRoomShouldFail = true;
      final cubit = HomeCubit(sessionService: FakeSessionService(), roomRepository: repository);
      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([isA<HomeSubmitting>(), isA<HomeFailure>()]),
      );

      await cubit.createRoom();

      await expectation;
      await cubit.close();
    });
  });

  group('HomeCubit.joinRoom', () {
    test('emits success when the room exists, parsing a pasted link', () async {
      final room = Room(
        id: 'room-1',
        hostId: 'host',
        createdAt: DateTime.now(),
        status: RoomStatus.active,
      );
      final cubit = HomeCubit(
        sessionService: FakeSessionService(),
        roomRepository: FakeRoomRepository(rooms: {'room-1': room}),
      );
      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([isA<HomeSubmitting>(), isA<HomeSuccess>()]),
      );

      await cubit.joinRoom('https://watchtogether.app/room/room-1');

      await expectation;
      await cubit.close();
    });

    test('emits failure when the room does not exist', () async {
      final cubit = HomeCubit(
        sessionService: FakeSessionService(),
        roomRepository: FakeRoomRepository(),
      );
      final expectation = expectLater(
        cubit.stream,
        emitsInOrder([isA<HomeSubmitting>(), isA<HomeFailure>()]),
      );

      await cubit.joinRoom('does-not-exist');

      await expectation;
      await cubit.close();
    });

    test('emits failure immediately for blank input, without submitting', () async {
      final cubit = HomeCubit(
        sessionService: FakeSessionService(),
        roomRepository: FakeRoomRepository(),
      );
      final expectation = expectLater(cubit.stream, emits(isA<HomeFailure>()));

      await cubit.joinRoom('   ');

      await expectation;
      await cubit.close();
    });
  });
}
