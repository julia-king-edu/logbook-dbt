import 'dart:convert';
import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

enum SkillCategory {
  crisis,
  stressTolerance,
  emotion,
  mindfulness;

  String get id => name;

  static SkillCategory fromId(String id) {
    return switch (id) {
      'stressTolerance' => SkillCategory.stressTolerance,
      'emotion' => SkillCategory.emotion,
      'mindfulness' => SkillCategory.mindfulness,
      _ => SkillCategory.crisis,
    };
  }
}

const List<IconData> kKnownSkillIcons = [
  Icons.flash_on_rounded,
  Icons.air_rounded,
  Icons.airline_seat_recline_normal_rounded,
  Icons.psychology_rounded,
  Icons.front_hand_rounded,
  Icons.fitness_center_rounded,
  Icons.visibility_rounded,
  Icons.auto_fix_high_rounded,
  Icons.swap_horiz_rounded,
  Icons.fact_check_outlined,
  Icons.tsunami_rounded,
  Icons.volunteer_activism_rounded,
  Icons.sentiment_satisfied_alt_rounded,
  Icons.turn_right_rounded,
  Icons.wb_sunny_rounded,
  Icons.psychology_alt_rounded,
  Icons.hub_rounded,
  Icons.visibility_outlined,
  Icons.edit_note_rounded,
  Icons.filter_1_rounded,
  Icons.accessibility_new_rounded,
  Icons.waves_rounded,
  Icons.nature_people_rounded,
  Icons.star_rounded,
  Icons.favorite_rounded,
  Icons.spa_rounded,
  Icons.self_improvement_rounded,
  Icons.directions_walk_rounded,
  Icons.music_note_rounded,
  Icons.coffee_rounded,
  Icons.book_rounded,
  Icons.menu_book_rounded,
  Icons.bedtime_rounded,
  Icons.pets_rounded,
  Icons.brush_rounded,
  Icons.palette_rounded,
  Icons.headphones_rounded,
  Icons.call_rounded,
  Icons.chat_bubble_outline_rounded,
  Icons.healing_rounded,
  Icons.nature_rounded,
  Icons.local_fire_department_rounded,
  Icons.water_drop_rounded,
  Icons.ac_unit_rounded,
];

IconData resolveSkillIcon(int? codePoint) {
  if (codePoint == null) return Icons.star_rounded;
  for (final icon in kKnownSkillIcons) {
    if (icon.codePoint == codePoint) return icon;
  }
  return Icons.star_rounded;
}

class DbtSkill {
  const DbtSkill({
    required this.id,
    required this.category,
    required this.name,
    required this.description,
    required this.iconData,
    this.isCustom = false,
  });

  final String id;
  final SkillCategory category;
  final String name;
  final String description;
  final IconData iconData;
  final bool isCustom;

  String localizedName(AppLocalizations l10n) {
    if (isCustom) return name;
    return l10n.skills.skillName(id);
  }

  String localizedDescription(AppLocalizations l10n) {
    if (isCustom) return description;
    return l10n.skills.skillDescription(id);
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'category': category.id,
    'name': name,
    'description': description,
    'iconCode': iconData.codePoint,
    'iconFontFamily': iconData.fontFamily,
    'isCustom': isCustom,
  };

  factory DbtSkill.fromJson(Map<String, dynamic> json) {
    return DbtSkill(
      id: json['id'] as String,
      category: SkillCategory.fromId(json['category'] as String),
      name: json['name'] as String,
      description: (json['description'] as String?) ?? '',
      iconData: resolveSkillIcon(json['iconCode'] as int?),
      isCustom: (json['isCustom'] as bool?) ?? false,
    );
  }
}

class CustomSubSkillItem {
  const CustomSubSkillItem({
    required this.id,
    required this.parentSkillId,
    required this.sense,
    required this.title,
    required this.description,
    this.timerSeconds,
  });

  final String id;
  final String parentSkillId; // 'sensory_stimuli' or 'wallsits'
  final String sense;
  final String title;
  final String description;
  final int? timerSeconds;

  Map<String, dynamic> toJson() => {
    'id': id,
    'parentSkillId': parentSkillId,
    'sense': sense,
    'title': title,
    'description': description,
    if (timerSeconds != null) 'timerSeconds': timerSeconds,
  };

  factory CustomSubSkillItem.fromJson(Map<String, dynamic> json) {
    return CustomSubSkillItem(
      id: (json['id'] as String?) ?? '',
      parentSkillId: (json['parentSkillId'] as String?) ?? 'sensory_stimuli',
      sense: (json['sense'] as String?) ?? 'spüren',
      title: (json['title'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      timerSeconds: (json['timerSeconds'] as num?)?.toInt(),
    );
  }
}

class SkillLibraryState {
  SkillLibraryState({
    required this.activeSkillIds,
    required this.customSkills,
    this.customSenseItems = const [],
    this.prosConsNotes = const {},
    this.runnerHighScore = 0,
    required this.skillskette,
    required this.favoriteSenseItems,
    this.hidePredefinedSkills = false,
    this.checkInHour = 20,
    this.checkInMinute = 0,
    this.checkInTimes = const ['20:00'],
  });

  /// IDs of active skills per category
  final Map<SkillCategory, List<String>> activeSkillIds;

  /// Custom skills added by the user
  final List<DbtSkill> customSkills;

  /// Custom sub-items added inside Starke Sinnesreize or Körperliche Aktivität
  final List<CustomSubSkillItem> customSenseItems;

  /// User-authored Pros & Cons matrix entries
  final Map<String, String> prosConsNotes;

  /// All-time high score for the Ablenkung mini runner game
  final int runnerHighScore;

  /// The 4-slot Skillskette (favorites pinned to emergency kit)
  final List<String> skillskette;

  /// Favorited sub-items in the sensory stimuli skill
  final List<String> favoriteSenseItems;

  /// Whether pre-defined skills are hidden in the skills tab
  final bool hidePredefinedSkills;

  /// Chosen hour for primary daily check-in (0..23)
  final int checkInHour;

  /// Chosen minute for primary daily check-in (0..59)
  final int checkInMinute;

  /// List of times for daily check-in reminders (e.g. ["09:00", "20:00"])
  final List<String> checkInTimes;

  SkillLibraryState copyWith({
    Map<SkillCategory, List<String>>? activeSkillIds,
    List<DbtSkill>? customSkills,
    List<CustomSubSkillItem>? customSenseItems,
    Map<String, String>? prosConsNotes,
    int? runnerHighScore,
    List<String>? skillskette,
    List<String>? favoriteSenseItems,
    bool? hidePredefinedSkills,
    int? checkInHour,
    int? checkInMinute,
    List<String>? checkInTimes,
  }) {
    return SkillLibraryState(
      activeSkillIds: activeSkillIds ?? this.activeSkillIds,
      customSkills: customSkills ?? this.customSkills,
      customSenseItems: customSenseItems ?? this.customSenseItems,
      prosConsNotes: prosConsNotes ?? this.prosConsNotes,
      runnerHighScore: runnerHighScore ?? this.runnerHighScore,
      skillskette: skillskette ?? this.skillskette,
      favoriteSenseItems: favoriteSenseItems ?? this.favoriteSenseItems,
      hidePredefinedSkills: hidePredefinedSkills ?? this.hidePredefinedSkills,
      checkInHour: checkInHour ?? this.checkInHour,
      checkInMinute: checkInMinute ?? this.checkInMinute,
      checkInTimes: checkInTimes ?? this.checkInTimes,
    );
  }

  static const defaultSkillskette = [
    'sensory_stimuli',
    'paced_breathing',
    'wallsits',
    'opposite_action',
    '',
  ];

  static const defaultCrisisSkills = [
    'sensory_stimuli',
    'paced_breathing',
    'wallsits',
  ];

  static const defaultStressToleranceSkills = [
    'stop_skill',
    'improve_moment',
    'pros_cons',
  ];

  static const defaultEmotionSkills = [
    'opposite_action',
    'check_facts',
    'emotion_wave',
  ];

  static const defaultMindfulnessSkills = [
    'wise_mind',
    'connection_tether',
    'just_notice',
  ];

  static const defaultFavoriteSenseItems = [
    'eispack',
    'center_shock',
    'ammoniak',
  ];

  factory SkillLibraryState.initial() {
    return SkillLibraryState(
      activeSkillIds: {
        SkillCategory.crisis: List.from(defaultCrisisSkills),
        SkillCategory.stressTolerance: List.from(defaultStressToleranceSkills),
        SkillCategory.emotion: List.from(defaultEmotionSkills),
        SkillCategory.mindfulness: List.from(defaultMindfulnessSkills),
      },
      customSkills: [],
      skillskette: List.from(defaultSkillskette),
      favoriteSenseItems: List.from(defaultFavoriteSenseItems),
      hidePredefinedSkills: false,
      checkInHour: 20,
      checkInMinute: 0,
      checkInTimes: const ['20:00'],
    );
  }

  Map<String, dynamic> toJson() => {
    'activeSkillIds': activeSkillIds.map(
      (key, value) => MapEntry(key.id, value),
    ),
    'customSkills': customSkills.map((s) => s.toJson()).toList(),
    if (customSenseItems.isNotEmpty)
      'customSenseItems': customSenseItems.map((e) => e.toJson()).toList(),
    if (prosConsNotes.isNotEmpty) 'prosConsNotes': prosConsNotes,
    if (runnerHighScore > 0) 'runnerHighScore': runnerHighScore,
    'skillskette': skillskette,
    'favoriteSenseItems': favoriteSenseItems,
    'hidePredefinedSkills': hidePredefinedSkills,
    'checkInHour': checkInHour,
    'checkInMinute': checkInMinute,
    'checkInTimes': checkInTimes,
  };

  factory SkillLibraryState.fromJson(Map<String, dynamic> json) {
    final activeMap = <SkillCategory, List<String>>{
      SkillCategory.crisis: List.from(defaultCrisisSkills),
      SkillCategory.stressTolerance: List.from(defaultStressToleranceSkills),
      SkillCategory.emotion: List.from(defaultEmotionSkills),
      SkillCategory.mindfulness: List.from(defaultMindfulnessSkills),
    };

    if (json['activeSkillIds'] is Map) {
      final map = json['activeSkillIds'] as Map;
      for (final cat in SkillCategory.values) {
        if (map[cat.id] is List) {
          activeMap[cat] = (map[cat.id] as List).map((e) => e.toString()).toList();
        }
      }
      activeMap[SkillCategory.crisis]?.remove('improve_moment');
      activeMap[SkillCategory.stressTolerance]?.remove('grounding_54321');
      activeMap[SkillCategory.stressTolerance]?.remove('pmr');
    }

    final customList = <DbtSkill>[];
    if (json['customSkills'] is List) {
      for (final item in json['customSkills'] as List) {
        if (item is Map<String, dynamic>) {
          customList.add(DbtSkill.fromJson(item));
        }
      }
    }

    List<String> skette = List.from(defaultSkillskette);
    if (json['skillskette'] is List) {
      final list = (json['skillskette'] as List).map((e) => e.toString()).toList();
      if (list.length == 4) {
        skette = [...list, ''];
      } else if (list.length >= 5) {
        skette = list.take(5).toList();
      }
    }

    List<String> senseFavorites = List.from(defaultFavoriteSenseItems);
    if (json['favoriteSenseItems'] is List) {
      senseFavorites =
          (json['favoriteSenseItems'] as List).map((e) => e.toString()).toList();
    }

    List<String> times = const ['20:00'];
    if (json['checkInTimes'] is List) {
      times = (json['checkInTimes'] as List).map((e) => e.toString()).toList();
    } else if (json['checkInHour'] != null) {
      final h = (json['checkInHour'] as num).toInt();
      final m = (json['checkInMinute'] as num?)?.toInt() ?? 0;
      times = ['${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}'];
    }

    final resolvedHour = times.isNotEmpty
        ? (int.tryParse(times.first.split(':').first) ?? 20)
        : (json['checkInHour'] as num?)?.toInt() ?? 20;
    final resolvedMinute = times.isNotEmpty && times.first.contains(':')
        ? (int.tryParse(times.first.split(':')[1]) ?? 0)
        : (json['checkInMinute'] as num?)?.toInt() ?? 0;

    final customSenseList = <CustomSubSkillItem>[];
    if (json['customSenseItems'] is List) {
      for (final item in json['customSenseItems'] as List) {
        if (item is Map) {
          customSenseList.add(
            CustomSubSkillItem.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }

    final prosConsMap = <String, String>{};
    if (json['prosConsNotes'] is Map) {
      (json['prosConsNotes'] as Map).forEach((k, v) {
        prosConsMap[k.toString()] = v?.toString() ?? '';
      });
    }

    return SkillLibraryState(
      activeSkillIds: activeMap,
      customSkills: customList,
      customSenseItems: customSenseList,
      prosConsNotes: prosConsMap,
      runnerHighScore: (json['runnerHighScore'] as num?)?.toInt() ?? 0,
      skillskette: skette,
      favoriteSenseItems: senseFavorites,
      hidePredefinedSkills: (json['hidePredefinedSkills'] as bool?) ?? false,
      checkInHour: resolvedHour,
      checkInMinute: resolvedMinute,
      checkInTimes: times,
    );
  }

  String encodeJson() => jsonEncode(toJson());

  factory SkillLibraryState.decodeJson(String? raw) {
    if (raw == null || raw.trim().isEmpty || raw == '{}') {
      return SkillLibraryState.initial();
    }
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return SkillLibraryState.fromJson(map);
    } catch (_) {
      return SkillLibraryState.initial();
    }
  }
}
