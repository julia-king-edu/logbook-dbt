class DailyProtocolLog {
  const DailyProtocolLog({
    required this.dayKey,
    this.distress = 0,
    this.selfCompassion = 0,
    this.dissociation = 0,
    this.suicidalIdeation = 0,
    this.pleasantEvents = const [],
    this.difficultEvents = const [],
  });

  final int dayKey;
  final int distress;
  final int selfCompassion;
  final int dissociation;
  final int suicidalIdeation;
  final List<String> pleasantEvents;
  final List<String> difficultEvents;
}
