class TensionPoint {
  const TensionPoint({
    required this.hour,
    required this.tension,
    required this.loggedAt,
  });

  final int hour;
  final int tension;
  final DateTime loggedAt;
}
