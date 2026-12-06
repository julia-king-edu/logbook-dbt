class TensionPoint {
  const TensionPoint({
    required this.hour,
    required this.tension,
    required this.loggedAt,
    this.occurredAt,
  });

  final int hour;
  final int tension;
  final DateTime loggedAt;
  final DateTime? occurredAt;
}
