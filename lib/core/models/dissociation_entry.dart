import 'daily_log.dart';

/// Represents a logged dissociation episode on the Curve grid and its
/// optional 5-step analysis.
class DissociationEntry {
  const DissociationEntry({
    required this.dayKey,
    required this.hour,
    required this.occurredAt,
    this.active = true,
    this.linkedHighTension = false,
    this.symptoms = '',
    this.intensity,
    this.triggers = '',
    this.vulnerability = '',
    this.earlyWarnings = '',
    this.skillsTried = '',
    this.skillsHelpful,
    this.consequences = '',
  });

  final int dayKey;
  final int hour;
  final DateTime occurredAt;
  final bool active;
  final bool linkedHighTension;
  final String symptoms;
  final int? intensity;
  final String triggers;
  final String vulnerability;
  final String earlyWarnings;
  final String skillsTried;
  final GoalStatus? skillsHelpful;
  final String consequences;

  bool get hasAnalysis =>
      symptoms.trim().isNotEmpty ||
      intensity != null ||
      triggers.trim().isNotEmpty ||
      vulnerability.trim().isNotEmpty ||
      earlyWarnings.trim().isNotEmpty ||
      skillsTried.trim().isNotEmpty ||
      skillsHelpful != null ||
      consequences.trim().isNotEmpty;

  static const _unset = Object();

  DissociationEntry copyWith({
    int? dayKey,
    int? hour,
    DateTime? occurredAt,
    bool? active,
    bool? linkedHighTension,
    String? symptoms,
    Object? intensity = _unset,
    String? triggers,
    String? vulnerability,
    String? earlyWarnings,
    String? skillsTried,
    Object? skillsHelpful = _unset,
    String? consequences,
  }) {
    return DissociationEntry(
      dayKey: dayKey ?? this.dayKey,
      hour: hour ?? this.hour,
      occurredAt: occurredAt ?? this.occurredAt,
      active: active ?? this.active,
      linkedHighTension: linkedHighTension ?? this.linkedHighTension,
      symptoms: symptoms ?? this.symptoms,
      intensity: identical(intensity, _unset)
          ? this.intensity
          : intensity as int?,
      triggers: triggers ?? this.triggers,
      vulnerability: vulnerability ?? this.vulnerability,
      earlyWarnings: earlyWarnings ?? this.earlyWarnings,
      skillsTried: skillsTried ?? this.skillsTried,
      skillsHelpful: identical(skillsHelpful, _unset)
          ? this.skillsHelpful
          : skillsHelpful as GoalStatus?,
      consequences: consequences ?? this.consequences,
    );
  }
}
