import 'dart:math';

/// Produces a default display name for anonymous participants, e.g.
/// `"Guest 4821"`. Kept as a free function (not a class) since it's pure
/// and stateless — no reason to give it a fake "service" ceremony.
String generateGuestName({Random? random}) {
  final rng = random ?? Random();
  final number = 1000 + rng.nextInt(9000);
  return 'Guest $number';
}
