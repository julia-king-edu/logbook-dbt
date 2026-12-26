import 'dart:convert';
import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../../l10n/app_localizations_extras.dart';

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
    Map<SkillCategory, List<String>>? dissociationActiveSkillIds,
    required this.customSkills,
    this.customSenseItems = const [],
    this.prosConsNotes = const {},
    this.runnerHighScore = 0,
    this.wiseMindAudioPath,
    this.wiseMindAudioName,
    this.wiseMindAudioVolume = 1.0,
    required this.skillskette,
    this.dissociationSkillskette = defaultDissociationSkillskette,
    required this.favoriteSenseItems,
    this.hidePredefinedSkills = false,
  }) : dissociationActiveSkillIds =
           dissociationActiveSkillIds ?? defaultDissociationActiveMap();

  /// IDs of active skills per category (High-Tension tab)
  final Map<SkillCategory, List<String>> activeSkillIds;

  /// IDs of active skills per category (Dissociation tab)
  final Map<SkillCategory, List<String>> dissociationActiveSkillIds;

  /// Custom skills added by the user
  final List<DbtSkill> customSkills;

  /// Custom sub-items added inside Starke Sinnesreize or Körperliche Aktivität
  final List<CustomSubSkillItem> customSenseItems;

  /// User-authored Pros & Cons matrix entries
  final Map<String, String> prosConsNotes;

  /// All-time high score for the Games distraction skill
  final int runnerHighScore;

  /// User-supplied local audio file path for Wise Mind Meditation
  final String? wiseMindAudioPath;

  /// Display filename for the user-supplied Wise Mind Meditation audio
  final String? wiseMindAudioName;

  /// Persisted playback volume (0.0..1.0) for Wise Mind Meditation
  final double wiseMindAudioVolume;

  /// The 5-slot Skillskette (general / high-stress chain pinned to emergency kit)
  final List<String> skillskette;

  /// The 5-slot anti-dissociation Skillskette (enabled when dissociation diary is active)
  final List<String> dissociationSkillskette;

  /// Favorited sub-items in the sensory stimuli skill
  final List<String> favoriteSenseItems;

  /// Whether pre-defined skills are hidden in the skills tab
  final bool hidePredefinedSkills;

  SkillLibraryState copyWith({
    Map<SkillCategory, List<String>>? activeSkillIds,
    Map<SkillCategory, List<String>>? dissociationActiveSkillIds,
    List<DbtSkill>? customSkills,
    List<CustomSubSkillItem>? customSenseItems,
    Map<String, String>? prosConsNotes,
    int? runnerHighScore,
    String? wiseMindAudioPath,
    String? wiseMindAudioName,
    double? wiseMindAudioVolume,
    bool clearWiseMindAudio = false,
    List<String>? skillskette,
    List<String>? dissociationSkillskette,
    List<String>? favoriteSenseItems,
    bool? hidePredefinedSkills,
  }) {
    return SkillLibraryState(
      activeSkillIds: activeSkillIds ?? this.activeSkillIds,
      dissociationActiveSkillIds:
          dissociationActiveSkillIds ?? this.dissociationActiveSkillIds,
      customSkills: customSkills ?? this.customSkills,
      customSenseItems: customSenseItems ?? this.customSenseItems,
      prosConsNotes: prosConsNotes ?? this.prosConsNotes,
      runnerHighScore: runnerHighScore ?? this.runnerHighScore,
      wiseMindAudioPath: clearWiseMindAudio
          ? null
          : (wiseMindAudioPath ?? this.wiseMindAudioPath),
      wiseMindAudioName: clearWiseMindAudio
          ? null
          : (wiseMindAudioName ?? this.wiseMindAudioName),
      wiseMindAudioVolume: wiseMindAudioVolume ?? this.wiseMindAudioVolume,
      skillskette: skillskette ?? this.skillskette,
      dissociationSkillskette:
          dissociationSkillskette ?? this.dissociationSkillskette,
      favoriteSenseItems: favoriteSenseItems ?? this.favoriteSenseItems,
      hidePredefinedSkills: hidePredefinedSkills ?? this.hidePredefinedSkills,
    );
  }

  static const defaultSkillskette = [
    'sensory_stimuli',
    'paced_breathing',
    'wallsits',
    'opposite_action',
    '',
  ];

  static const defaultDissociationSkillskette = [
    'sensory_stimuli',
    'pmr',
    'wallsits',
    'what_makes_difference',
    '',
  ];

  static const defaultCrisisSkills = [
    'sensory_stimuli',
    'paced_breathing',
    'wallsits',
  ];

  static const defaultStressToleranceSkills = [
    'stop_skill',
    'what_makes_difference',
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

  static const defaultDissociationCrisisSkills = [
    'sensory_stimuli',
    'pmr',
    'wallsits',
  ];

  static const defaultDissociationStressToleranceSkills = [
    'what_makes_difference',
    'problem_solution_analysis',
    'improve_moment',
  ];

  static const defaultDissociationEmotionSkills = [
    'check_facts',
    'half_smile',
    'emotion_wave',
  ];

  static const defaultDissociationMindfulnessSkills = [
    'wise_mind',
    'bodyscan',
  ];

  static Map<SkillCategory, List<String>> defaultDissociationActiveMap() => {
    SkillCategory.crisis: List.from(defaultDissociationCrisisSkills),
    SkillCategory.stressTolerance:
        List.from(defaultDissociationStressToleranceSkills),
    SkillCategory.emotion: List.from(defaultDissociationEmotionSkills),
    SkillCategory.mindfulness:
        List.from(defaultDissociationMindfulnessSkills),
  };

  static const defaultFavoriteSenseItems = [
    'eispack',
    'center_shock',
    'ammoniak',
    'heisser_stuhl',
    'treppenlaufen',
  ];

  factory SkillLibraryState.initial() {
    return SkillLibraryState(
      activeSkillIds: {
        SkillCategory.crisis: List.from(defaultCrisisSkills),
        SkillCategory.stressTolerance: List.from(defaultStressToleranceSkills),
        SkillCategory.emotion: List.from(defaultEmotionSkills),
        SkillCategory.mindfulness: List.from(defaultMindfulnessSkills),
      },
      dissociationActiveSkillIds: defaultDissociationActiveMap(),
      customSkills: [],
      skillskette: List.from(defaultSkillskette),
      dissociationSkillskette: List.from(defaultDissociationSkillskette),
      favoriteSenseItems: List.from(defaultFavoriteSenseItems),
      hidePredefinedSkills: false,
    );
  }

  Map<String, dynamic> toJson() => {
    'activeSkillIds': activeSkillIds.map(
      (key, value) => MapEntry(key.id, value),
    ),
    'dissociationActiveSkillIds': dissociationActiveSkillIds.map(
      (key, value) => MapEntry(key.id, value),
    ),
    'customSkills': customSkills.map((s) => s.toJson()).toList(),
    if (customSenseItems.isNotEmpty)
      'customSenseItems': customSenseItems.map((e) => e.toJson()).toList(),
    if (prosConsNotes.isNotEmpty) 'prosConsNotes': prosConsNotes,
    if (runnerHighScore > 0) 'runnerHighScore': runnerHighScore,
    if (wiseMindAudioPath != null && wiseMindAudioPath!.isNotEmpty)
      'wiseMindAudioPath': wiseMindAudioPath,
    if (wiseMindAudioName != null && wiseMindAudioName!.isNotEmpty)
      'wiseMindAudioName': wiseMindAudioName,
    if (wiseMindAudioVolume != 1.0)
      'wiseMindAudioVolume': wiseMindAudioVolume,
    'skillskette': skillskette,
    'dissociationSkillskette': dissociationSkillskette,
    'favoriteSenseItems': favoriteSenseItems,
    'hidePredefinedSkills': hidePredefinedSkills,
  };

  /// Extracts legacy check-in times from an older `skillsLibrary` JSON payload.
  static List<String>? extractLegacyCheckInTimes(Map<String, dynamic> json) {
    if (json['checkInTimes'] is List) {
      return (json['checkInTimes'] as List).map((e) => e.toString()).toList();
    }
    if (json['checkInHour'] != null) {
      final h = (json['checkInHour'] as num).toInt();
      final m = (json['checkInMinute'] as num?)?.toInt() ?? 0;
      return ['${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}'];
    }
    return null;
  }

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
      // Strip removed predefined skills from legacy databases.
      for (final cat in SkillCategory.values) {
        activeMap[cat]?.remove('willingness');
        activeMap[cat]?.remove('four_steps_new_way');
      }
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

    List<String> dissSkette = List.from(defaultDissociationSkillskette);
    if (json['dissociationSkillskette'] is List) {
      final list = (json['dissociationSkillskette'] as List)
          .map((e) => e.toString())
          .toList();
      if (list.length < 5) {
        dissSkette = [...list, ...List.filled(5 - list.length, '')];
      } else {
        dissSkette = list.take(5).toList();
      }
    }

    List<String> senseFavorites = List.from(defaultFavoriteSenseItems);
    if (json['favoriteSenseItems'] is List) {
      senseFavorites =
          (json['favoriteSenseItems'] as List).map((e) => e.toString()).toList();
    }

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

    final dissActiveMap = defaultDissociationActiveMap();
    if (json['dissociationActiveSkillIds'] is Map) {
      final map = json['dissociationActiveSkillIds'] as Map;
      for (final cat in SkillCategory.values) {
        if (map[cat.id] is List) {
          dissActiveMap[cat] =
              (map[cat.id] as List).map((e) => e.toString()).toList();
        }
      }
      for (final cat in SkillCategory.values) {
        dissActiveMap[cat]?.remove('willingness');
        dissActiveMap[cat]?.remove('four_steps_new_way');
      }
    }

    return SkillLibraryState(
      activeSkillIds: activeMap,
      dissociationActiveSkillIds: dissActiveMap,
      customSkills: customList,
      customSenseItems: customSenseList,
      prosConsNotes: prosConsMap,
      runnerHighScore: (json['runnerHighScore'] as num?)?.toInt() ?? 0,
      wiseMindAudioPath: json['wiseMindAudioPath'] as String?,
      wiseMindAudioName: json['wiseMindAudioName'] as String?,
      wiseMindAudioVolume:
          ((json['wiseMindAudioVolume'] as num?)?.toDouble() ?? 1.0)
              .clamp(0.0, 1.0),
      skillskette: skette
          .map(
            (id) => (id == 'willingness' || id == 'four_steps_new_way')
                ? ''
                : id,
          )
          .toList(),
      dissociationSkillskette: dissSkette
          .map(
            (id) => (id == 'willingness' || id == 'four_steps_new_way')
                ? ''
                : id,
          )
          .toList(),
      favoriteSenseItems: senseFavorites,
      hidePredefinedSkills: (json['hidePredefinedSkills'] as bool?) ?? false,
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
