import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:watch_together/core/di/injection_container.dart';
import 'package:watch_together/core/theme/app_theme.dart';
import 'package:watch_together/features/home/presentation/cubit/home_cubit.dart';
import 'package:watch_together/features/home/presentation/pages/home_page.dart';

import '../../support/fakes.dart';

void main() {
  setUp(() {
    sl.registerFactory<HomeCubit>(
      () => HomeCubit(
        sessionService: FakeSessionService(),
        roomRepository: FakeRoomRepository(),
      ),
    );
  });

  tearDown(sl.reset);

  testWidgets('renders the logo, tagline, and both entry actions', (tester) async {
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const HomePage()));

    expect(find.text('WatchTogether'), findsOneWidget);
    expect(find.text('Watch together. Anywhere.'), findsOneWidget);
    expect(find.text('Create Room'), findsOneWidget);
    expect(find.text('Join Room'), findsOneWidget);
  });
}
