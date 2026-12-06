class CrisisAnalysis {
  const CrisisAnalysis({
    required this.crisisKey,
    required this.dayKey,
    required this.hour,
    required this.tension,
    this.occurredAt,
    this.situation = '',
    this.thoughts = '',
    this.feelings = '',
    this.behavior = '',
    this.consequences = '',
  });

  final String crisisKey;
  final int dayKey;
  final int hour;
  final int tension;
  final DateTime? occurredAt;
  final String situation;
  final String thoughts;
  final String feelings;
  final String behavior;
  final String consequences;

  List<String> get answers => [
    situation,
    thoughts,
    feelings,
    behavior,
    consequences,
  ];
}
