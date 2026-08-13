import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:watch_together/core/utils/guest_name_generator.dart';

void main() {
  test('generates a "Guest ####" style name', () {
    final name = generateGuestName();
    expect(RegExp(r'^Guest \d{4}$').hasMatch(name), isTrue);
  });

  test('is deterministic given a seeded Random', () {
    expect(generateGuestName(random: Random(1)), generateGuestName(random: Random(1)));
  });
}
