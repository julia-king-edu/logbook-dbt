class DayCycleConfig {
  DayCycleConfig({this.startHour = 4});

  int startHour;

  String get startLabel => '${startHour.toString().padLeft(2, '0')}:00';

  String get endLabel =>
      '${((startHour + 23) % 24).toString().padLeft(2, '0')}:59';
}

class LogbookConfig {
  LogbookConfig({DayCycleConfig? cycle}) : cycle = cycle ?? DayCycleConfig();

  final DayCycleConfig cycle;
  final List<String> targetBehaviors = ['Self-harm urges'];
  final List<String> skills = ['Pause and breathe'];
  bool hydrationTracked = false;
  int sleepHours = 7;
}
