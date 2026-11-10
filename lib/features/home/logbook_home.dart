import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/log_item_config.dart';
import '../../core/models/logbook_config.dart';
import '../../l10n/app_localizations.dart';
import '../backup/logbook_backup_service.dart';
import '../crisis/emergency_skill_kit.dart';
import '../daily_protocol/daily_protocol_screen.dart';
import '../notifications/local_check_in_service.dart';
import '../review/review_screen.dart';
import '../skills/skills_screen.dart';
import '../tension_curve/tension_curve_screen.dart';

class LogbookHome extends StatefulWidget {
  const LogbookHome({
    super.key,
    required this.database,
    this.onLanguageChanged,
    this.onThemeChanged,
  });

  final LogbookDatabase database;
  final ValueChanged<String?>? onLanguageChanged;
  final ValueChanged<String>? onThemeChanged;

  @override
  State<LogbookHome> createState() => _LogbookHomeState();
}

class _LogbookHomeState extends State<LogbookHome> {
  final LogbookConfig config = LogbookConfig();
  int selectedTab = 0;
  DateTime selectedDate = DateTime.now();
  bool isLoading = true;
  bool isAddingBehavior = false;
  bool isAddingSkill = false;
  final behaviorController = TextEditingController();
  final skillController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final saved = await widget.database.loadConfig();
    if (!mounted) return;
    setState(() {
      config.cycle.startHour = saved.cycle.startHour;
      config.targetBehaviors
        ..clear()
        ..addAll(saved.targetBehaviors);
      config.skills
        ..clear()
        ..addAll(saved.skills);
      config.hydrationTracked = saved.hydrationTracked;
      config.sleepHours = saved.sleepHours;
      config.crisisPopupWindowMinutes = saved.crisisPopupWindowMinutes;
      config.showCrisisContacts = saved.showCrisisContacts;
      config.languageCode = saved.languageCode;
      config.themeMode = saved.themeMode;
      isLoading = false;
    });
  }

  Future<void> _saveConfig() => widget.database.saveConfig(config);

  @override
  void dispose() {
    behaviorController.dispose();
    skillController.dispose();
    super.dispose();
  }

  Future<void> showCycleEditor(AppLocalizations l10n) async {
    var selectedHour = config.cycle.startHour;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: LogbookColors.deepTeal,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: LogbookInsets.dialog,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dayCycleTitle,
                style: const TextStyle(
                  fontSize: LogbookFontSizes.textTitle,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: LogbookGaps.small),
              Text(
                l10n.dayCycleSubtitle,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: LogbookGaps.large),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${selectedHour.toString().padLeft(2, '0')}:00 - ${selectedHour.toString().padLeft(2, '0')}:00',
                    style: TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: LogbookFontSizes.textHuge,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Icon(Icons.schedule_rounded, color: LogbookColors.aqua),
                ],
              ),
              Slider(
                value: selectedHour.toDouble(),
                min: 0,
                max: 12,
                divisions: 12,
                activeColor: LogbookColors.aqua,
                inactiveColor: LogbookColors.panelLight,
                onChanged: (value) =>
                    setSheetState(() => selectedHour = value.round()),
              ),
              const SizedBox(height: LogbookGaps.small),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () async {
                    config.cycle.startHour = selectedHour;
                    await _saveConfig();
                    if (context.mounted) Navigator.pop(context);
                    if (mounted) setState(() {});
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: LogbookColors.aqua,
                    foregroundColor: LogbookColors.ink,
                    padding: LogbookInsets.cardTight,
                  ),
                  child: Text(
                    l10n.saveDayCycle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> addItem({required bool behavior}) async {
    final l10n = AppLocalizations.of(context);
    final controller = behavior ? behaviorController : skillController;
    final value = controller.text.trim();
    if (value.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.nameCannotBeBlankOrDuplicate)),
      );
      return;
    }

    final existingActive = behavior ? config.targetBehaviors : config.skills;
    final existingArchived =
        behavior ? config.archivedTargetBehaviors : config.archivedSkills;

    if (existingActive.any(
      (e) => e.trim().toLowerCase() == value.toLowerCase(),
    )) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.nameCannotBeBlankOrDuplicate)),
      );
      return;
    }

    final archivedIndex = existingArchived.indexWhere(
      (e) => e.trim().toLowerCase() == value.toLowerCase(),
    );

    setState(() {
      if (archivedIndex != -1) {
        final restored = existingArchived.removeAt(archivedIndex);
        existingActive.add(restored);
      } else {
        existingActive.add(value);
      }
      controller.clear();
      if (behavior) {
        isAddingBehavior = false;
      } else {
        isAddingSkill = false;
      }
    });
    await _saveConfig();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: isLoading
            ? Center(
                child: CircularProgressIndicator(color: LogbookColors.aqua),
              )
            : IndexedStack(
                index: selectedTab,
                children: [
                  DailyProtocolScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                  ),
                  TensionCurveScreen(
                    config: config,
                    database: widget.database,
                    date: selectedDate,
                    onDateChanged: (date) =>
                        setState(() => selectedDate = date),
                    isActive: selectedTab == 1,
                  ),
                  SkillsScreen(
                    config: config,
                    database: widget.database,
                  ),
                  ReviewScreen(config: config, database: widget.database),
                  _buildSettings(l10n),
                ],
              ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        backgroundColor: LogbookColors.deepTeal,
        indicatorColor: LogbookColors.panelLight,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.waves_rounded),
            selectedIcon: Icon(
              Icons.waves_rounded,
              color: LogbookColors.aqua,
            ),
            label: l10n.navLog,
          ),
          NavigationDestination(
            icon: const Icon(Icons.show_chart_rounded),
            selectedIcon: Icon(
              Icons.show_chart_rounded,
              color: LogbookColors.aqua,
            ),
            label: l10n.navCurve,
          ),
          NavigationDestination(
            icon: const Icon(Icons.psychology_alt_outlined),
            selectedIcon: Icon(
              Icons.psychology_alt_rounded,
              color: LogbookColors.aqua,
            ),
            label: l10n.navSkills,
          ),
          NavigationDestination(
            icon: const Icon(Icons.analytics_outlined),
            selectedIcon: Icon(
              Icons.analytics_outlined,
              color: LogbookColors.aqua,
            ),
            label: l10n.navReview,
          ),
          NavigationDestination(
            icon: const Icon(Icons.tune_rounded),
            selectedIcon: Icon(
              Icons.tune_rounded,
              color: LogbookColors.aqua,
            ),
            label: l10n.navSetup,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showEmergencySkillKit(
          context,
          showContacts: config.showCrisisContacts,
          config: config,
          database: widget.database,
        ),
        backgroundColor: LogbookColors.coral,
        foregroundColor: LogbookColors.ink,
        tooltip: l10n.openEmergencyKit,
        child: const Icon(Icons.favorite_rounded),
      ),
    );
  }

  Widget _cycleCard(AppLocalizations l10n) => Container(
    padding: LogbookInsets.cardTight,
    decoration: BoxDecoration(
      color: LogbookColors.panel,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: LogbookColors.aqua.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(LogbookRadii.medium),
          ),
          child: Icon(
            Icons.bedtime_rounded,
            color: LogbookColors.aqua,
            size: 20,
          ),
        ),
        const SizedBox(width: LogbookGaps.small),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dayCycleTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${config.cycle.startLabel} - ${config.cycle.endLabel}',
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: () => showCycleEditor(l10n),
          child: Text(
            l10n.edit,
            style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
          ),
        ),
      ],
    ),
  );

  Widget _languageCard(AppLocalizations l10n) {
    final currentLanguage = config.languageCode ?? 'system';
    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.languageSection,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textLarge,
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          Row(
            children: [
              Icon(Icons.language_rounded, color: LogbookColors.aqua),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: DropdownButton<String>(
                  value: currentLanguage,
                  isExpanded: true,
                  dropdownColor: LogbookColors.panel,
                  underline: const SizedBox.shrink(),
                  items: [
                    DropdownMenuItem(
                      value: 'system',
                      child: Text(
                        l10n.languageSystem,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'en',
                      child: Text(
                        l10n.languageEn,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'de',
                      child: Text(
                        l10n.languageDe,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                  ],
                  onChanged: (value) async {
                    if (value == null) return;
                    setState(() {
                      config.languageCode = value == 'system' ? null : value;
                    });
                    await _saveConfig();
                    widget.onLanguageChanged?.call(config.languageCode);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _themeCard(AppLocalizations l10n) {
    final currentTheme = switch (config.themeMode) {
      'system_regular' || 'system' || 'follow_system_regular' => 'system_regular',
      'system_material_you' ||
      'material_you_system' ||
      'follow_system_material_you' => 'system_material_you',
      'light' => 'light',
      'material_you_light' || 'materialYouLight' => 'material_you_light',
      'material_you_dark' || 'materialYouDark' => 'material_you_dark',
      _ => 'dark',
    };
    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.themeSection,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textLarge,
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          Row(
            children: [
              Icon(Icons.palette_outlined, color: LogbookColors.aqua),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: DropdownButton<String>(
                  value: currentTheme,
                  isExpanded: true,
                  dropdownColor: LogbookColors.panel,
                  underline: const SizedBox.shrink(),
                  items: [
                    DropdownMenuItem(
                      value: 'system_regular',
                      child: Text(
                        l10n.themeSystemRegular,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'system_material_you',
                      child: Text(
                        l10n.themeSystemMaterialYou,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'dark',
                      child: Text(
                        l10n.themeDark,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'light',
                      child: Text(
                        l10n.themeLight,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'material_you_dark',
                      child: Text(
                        l10n.themeMaterialYouDark,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'material_you_light',
                      child: Text(
                        l10n.themeMaterialYouLight,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textMedium,
                        ),
                      ),
                    ),
                  ],
                  onChanged: (value) async {
                    if (value == null) return;
                    setState(() {
                      config.themeMode = value;
                    });
                    await _saveConfig();
                    widget.onThemeChanged?.call(value);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSettings(AppLocalizations l10n) => ListView(
    padding: LogbookInsets.screen,
    children: [
      _themeCard(l10n),
      const SizedBox(height: LogbookGaps.section),
      _languageCard(l10n),
      const SizedBox(height: LogbookGaps.section),
      _cycleCard(l10n),
      const SizedBox(height: LogbookGaps.section),
      _setupGroup(
        l10n.targetBehaviorsTitle,
        config.targetBehaviors,
        true,
        l10n,
      ),
      const SizedBox(height: LogbookGaps.section),
      _setupGroup(l10n.skillsTitle, config.skills, false, l10n),
      const SizedBox(height: LogbookGaps.section),
      _layoutCard(l10n),
      const SizedBox(height: LogbookGaps.section),
      _safetySettings(l10n),
      const SizedBox(height: LogbookGaps.section),
      _weekFourActions(l10n),
      const SizedBox(height: LogbookGaps.section),
      Container(
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.aqua.withValues(alpha: .08),
          borderRadius: BorderRadius.circular(LogbookRadii.card),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.lock_outline_rounded, color: LogbookColors.aqua),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                '${l10n.privateByDesignTitle}\n${l10n.privateByDesignBody}',
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textSmall,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _layoutCard(AppLocalizations l10n) => Container(
    padding: LogbookInsets.card,
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.dashboard_customize_outlined,
              color: LogbookColors.aqua,
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.layoutCustomizationTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: LogbookFontSizes.textLarge,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.small),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => showLayoutCustomizer(l10n),
                icon: const Icon(Icons.tune_rounded, size: 16),
                label: Text(
                  l10n.customizeLayoutButton,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: LogbookColors.panelLight,
                  foregroundColor: LogbookColors.mint,
                ),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            TextButton.icon(
              onPressed: () => resetLayoutToDefaults(l10n),
              icon: const Icon(Icons.refresh_rounded, size: 16),
              label: Text(
                l10n.resetLayoutButton,
                style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
              ),
              style: TextButton.styleFrom(
                foregroundColor: LogbookColors.coral,
              ),
            ),
          ],
        ),
      ],
    ),
  );

  Future<void> showLayoutCustomizer(AppLocalizations l10n) async {
    const sectionKeys = [
      'whatHappened',
      'symptoms',
      'newWays',
      'problemBehavior',
      'dailyProtocol',
    ];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: LogbookColors.ink,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => DraggableScrollableSheet(
          initialChildSize: .85,
          minChildSize: .5,
          maxChildSize: .95,
          expand: false,
          builder: (context, scrollController) => Padding(
            padding: LogbookInsets.screenModal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        l10n.layoutCustomizationTitle,
                        style: const TextStyle(
                          fontSize: LogbookFontSizes.textHuge,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: LogbookGaps.medium),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    children: [
                      for (final secKey in sectionKeys) ...[
                        _buildSectionHeaderAndItems(
                          secKey: secKey,
                          l10n: l10n,
                          setSheetState: setSheetState,
                        ),
                        const SizedBox(height: LogbookGaps.large),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  (String, IconData) _sectionInfo(String secKey, AppLocalizations l10n) {
    switch (secKey) {
      case 'whatHappened':
        return (l10n.whatHappenedHeader, Icons.event_note_outlined);
      case 'symptoms':
        return (l10n.symptomsHeader, Icons.monitor_heart_outlined);
      case 'newWays':
        return (l10n.newWaysHeader, Icons.auto_awesome_outlined);
      case 'problemBehavior':
        return (l10n.problemBehaviorHeader, Icons.shield_outlined);
      case 'dailyProtocol':
      default:
        return (l10n.dailyProtocolSectionHeader, Icons.checklist_rounded);
    }
  }

  Widget _buildSectionHeaderAndItems({
    required String secKey,
    required AppLocalizations l10n,
    required StateSetter setSheetState,
  }) {
    final (secTitle, secIcon) = _sectionInfo(secKey, l10n);
    final activeItems = config.layoutItems
        .where((e) => e.section == secKey && !e.archived)
        .toList();
    final archivedItems = config.layoutItems
        .where((e) => e.section == secKey && e.archived)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(secIcon, color: LogbookColors.aqua, size: 20),
                  const SizedBox(width: LogbookGaps.small),
                  Expanded(
                    child: Text(
                      secTitle,
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: LogbookFontSizes.textLarge,
                        color: LogbookColors.aqua,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            FilledButton.tonalIcon(
              onPressed: () =>
                  _addCustomItemToSection(secKey, l10n, setSheetState),
              icon: const Icon(Icons.add, size: 16),
              label: Text(
                l10n.addField,
                style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: LogbookColors.panelLight,
                foregroundColor: LogbookColors.aqua,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                visualDensity: VisualDensity.compact,
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.small),
        if (activeItems.isEmpty)
          Container(
            padding: LogbookInsets.cardTight,
            decoration: BoxDecoration(
              color: LogbookColors.panel.withValues(alpha: .5),
              borderRadius: BorderRadius.circular(LogbookRadii.medium),
            ),
            child: Text(
              l10n.noItems,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
          )
        else
          for (var i = 0; i < activeItems.length; i++) ...[
            _buildCustomizerItemRow(
              item: activeItems[i],
              indexInSection: i,
              totalInSection: activeItems.length,
              secKey: secKey,
              l10n: l10n,
              setSheetState: setSheetState,
            ),
            const SizedBox(height: LogbookGaps.tiny),
          ],
        if (archivedItems.isNotEmpty) ...[
          const SizedBox(height: LogbookGaps.small),
          Text(
            l10n.archivedHeader,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: LogbookGaps.tiny),
          for (final arch in archivedItems) ...[
            _buildArchivedCustomizerItemRow(
              item: arch,
              l10n: l10n,
              setSheetState: setSheetState,
            ),
            const SizedBox(height: LogbookGaps.tiny),
          ],
        ],
      ],
    );
  }

  Widget _buildCustomizerItemRow({
    required LogItemConfig item,
    required int indexInSection,
    required int totalInSection,
    required String secKey,
    required AppLocalizations l10n,
    required StateSetter setSheetState,
  }) {
    final isCustom =
        !LogItemConfig.defaultLayout().any((def) => def.id == item.id);
    final globalIndex = config.layoutItems.indexOf(item);

    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.panel,
        borderRadius: BorderRadius.circular(LogbookRadii.medium),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: indexInSection > 0
                    ? () => _moveItemInSection(secKey, item, -1, setSheetState)
                    : null,
                child: Icon(
                  Icons.arrow_drop_up_rounded,
                  size: 20,
                  color:
                      indexInSection > 0
                          ? LogbookColors.aqua
                          : LogbookColors.muted.withValues(alpha: .3),
                ),
              ),
              InkWell(
                onTap: indexInSection < totalInSection - 1
                    ? () => _moveItemInSection(secKey, item, 1, setSheetState)
                    : null,
                child: Icon(
                  Icons.arrow_drop_down_rounded,
                  size: 20,
                  color: indexInSection < totalInSection - 1
                      ? LogbookColors.aqua
                      : LogbookColors.muted.withValues(alpha: .3),
                ),
              ),
            ],
          ),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _itemTitle(item, l10n),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _itemSubtitle(item, l10n),
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: item.enabled,
            activeThumbColor: LogbookColors.aqua,
            onChanged: (val) async {
              setSheetState(() {
                config.layoutItems[globalIndex] = item.copyWith(enabled: val);
              });
              await _saveConfig();
              if (mounted) setState(() {});
            },
          ),
          if (isCustom)
            IconButton(
              icon: Icon(
                Icons.archive_outlined,
                color: LogbookColors.muted,
                size: 20,
              ),
              tooltip: l10n.archive,
              onPressed: () async {
                setSheetState(() {
                  config.layoutItems[globalIndex] =
                      item.copyWith(archived: true);
                });
                await _saveConfig();
                if (mounted) setState(() {});
              },
            ),
        ],
      ),
    );
  }

  Widget _buildArchivedCustomizerItemRow({
    required LogItemConfig item,
    required AppLocalizations l10n,
    required StateSetter setSheetState,
  }) {
    final globalIndex = config.layoutItems.indexOf(item);
    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.panel.withValues(alpha: .5),
        borderRadius: BorderRadius.circular(LogbookRadii.medium),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _itemTitle(item, l10n),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: LogbookFontSizes.textMedium,
                    color: LogbookColors.muted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _itemSubtitle(item, l10n),
                  style: TextStyle(
                    color: LogbookColors.muted,
                    fontSize: LogbookFontSizes.textTiny,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.unarchive_outlined,
              color: LogbookColors.aqua,
              size: 20,
            ),
            tooltip: l10n.unarchive,
            onPressed: () async {
              setSheetState(() {
                config.layoutItems[globalIndex] =
                    item.copyWith(archived: false);
              });
              await _saveConfig();
              if (mounted) setState(() {});
            },
          ),
        ],
      ),
    );
  }

  String _itemSubtitle(LogItemConfig item, AppLocalizations l10n) {
    switch (item.type) {
      case LogItemType.scale:
        return '${l10n.typeScale} (${item.min}–${item.max})';
      case LogItemType.toggle:
        return l10n.typeToggle;
      case LogItemType.number:
        return item.unit.isNotEmpty
            ? '${l10n.typeNumber} (${item.unit})'
            : l10n.typeNumber;
      case LogItemType.text:
        return l10n.typeText;
      case LogItemType.entityGroup:
        return 'Group';
    }
  }

  Future<void> _moveItemInSection(
    String secKey,
    LogItemConfig item,
    int delta,
    StateSetter setSheetState,
  ) async {
    final itemsInSection = config.layoutItems
        .where((e) => e.section == secKey && !e.archived)
        .toList();
    final curSecIdx = itemsInSection.indexOf(item);
    final targetSecIdx = curSecIdx + delta;
    if (targetSecIdx < 0 || targetSecIdx >= itemsInSection.length) return;

    final otherItem = itemsInSection[targetSecIdx];
    final globalIdxA = config.layoutItems.indexOf(item);
    final globalIdxB = config.layoutItems.indexOf(otherItem);

    setSheetState(() {
      config.layoutItems[globalIdxA] = otherItem;
      config.layoutItems[globalIdxB] = item;
    });
    await _saveConfig();
    if (mounted) setState(() {});
  }

  Future<void> _addCustomItemToSection(
    String section,
    AppLocalizations l10n,
    StateSetter setSheetState,
  ) async {
    final newItem = await showDialog<LogItemConfig>(
      context: context,
      builder: (context) => _AddCustomItemWizardDialog(
        section: section,
        existingItems: config.layoutItems,
        l10n: l10n,
      ),
    );

    if (newItem == null) return;

    // Insert at bottom of this section
    int lastSecIdx = -1;
    for (var i = 0; i < config.layoutItems.length; i++) {
      if (config.layoutItems[i].section == section) {
        lastSecIdx = i;
      }
    }

    setSheetState(() {
      if (lastSecIdx >= 0) {
        config.layoutItems.insert(lastSecIdx + 1, newItem);
      } else {
        config.layoutItems.add(newItem);
      }
    });

    await _saveConfig();
    if (mounted) setState(() {});
  }

  Future<void> resetLayoutToDefaults(AppLocalizations l10n) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: LogbookColors.panel,
        title: Text(l10n.resetLayoutButton),
        content: Text(l10n.resetLayoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(
              backgroundColor: LogbookColors.coral,
              foregroundColor: LogbookColors.ink,
            ),
            child: Text(l10n.resetLayoutButton),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        config.layoutItems
          ..clear()
          ..addAll(LogItemConfig.defaultLayout());
      });
      await _saveConfig();
    }
  }

  String _itemTitle(LogItemConfig item, AppLocalizations l10n) =>
      item.localizedTitle(l10n);

  Widget _weekFourActions(AppLocalizations l10n) => Container(
    padding: LogbookInsets.card,
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.privacyRhythmTitle,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: LogbookFontSizes.textLarge,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _exportBackup(l10n),
                icon: const Icon(Icons.upload_file_rounded),
                label: Text(
                  l10n.exportBackup,
                  style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                ),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _importBackup(l10n),
                icon: const Icon(Icons.download_rounded),
                label: Text(
                  l10n.restoreBackup,
                  style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: LogbookGaps.small),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () => _scheduleCheckIn(l10n),
            icon: const Icon(Icons.notifications_active_outlined),
            label: Text(
              l10n.scheduleCheckIn,
              style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: LogbookColors.panelLight,
              foregroundColor: LogbookColors.mint,
            ),
          ),
        ),
      ],
    ),
  );

  Future<String?> _backupPassword(AppLocalizations l10n) async {
    final controller = TextEditingController();
    final password = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.backupPasswordTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          obscureText: true,
          onSubmitted: (_) => Navigator.pop(context, controller.text),
          decoration: InputDecoration(
            hintText: l10n.backupPasswordHint,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: Text(l10n.continueAction),
          ),
        ],
      ),
    );
    controller.dispose();
    return password?.isEmpty == true ? null : password;
  }

  Future<void> _exportBackup(AppLocalizations l10n) async {
    final password = await _backupPassword(l10n);
    if (password == null) return;
    try {
      final path = await LogbookBackupService.exportBackup(
        database: widget.database,
        password: password,
      );
      if (mounted && path != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.backupSaved(path))),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.backupFailed(error.toString()))),
        );
      }
    }
  }

  Future<void> _importBackup(AppLocalizations l10n) async {
    final password = await _backupPassword(l10n);
    if (password == null) return;
    try {
      await LogbookBackupService.importBackup(
        database: widget.database,
        password: password,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.backupRestored),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.backupRestoreFailed),
          ),
        );
      }
    }
  }

  Future<void> _scheduleCheckIn(AppLocalizations l10n) async {
    try {
      await LocalCheckInService.instance.initialize();
      final scheduled = await LocalCheckInService.instance
          .scheduleDailyCheckIn();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            scheduled
                ? l10n.checkInScheduled
                : l10n.notificationsUnavailableLinux,
          ),
        ),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.notificationsUnavailable),
          ),
        );
      }
    }
  }

  Widget _safetySettings(AppLocalizations l10n) => Container(
    padding: LogbookInsets.card,
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.crisisSafetySection,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: LogbookFontSizes.textLarge,
          ),
        ),
        const SizedBox(height: LogbookGaps.small),
        Row(
          children: [
            Icon(Icons.timer_outlined, color: LogbookColors.aqua),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.popupRecencyWindow,
                style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
              ),
            ),
            DropdownButton<int>(
              value: config.crisisPopupWindowMinutes,
              dropdownColor: LogbookColors.panel,
              items: [30, 60, 90, 120, 150, 180]
                  .map(
                    (minutes) => DropdownMenuItem(
                      value: minutes,
                      child: Text(
                        '$minutes ${l10n.minutesUnit}',
                        style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) async {
                if (value == null) return;
                setState(() => config.crisisPopupWindowMinutes = value);
                await _saveConfig();
              },
            ),
          ],
        ),
        Divider(color: LogbookColors.panelLight, height: LogbookGaps.large),
        Row(
          children: [
            Icon(Icons.phone_in_talk_outlined, color: LogbookColors.aqua),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Text(
                l10n.showContactsSwitch,
                style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
              ),
            ),
            Switch(
              value: config.showCrisisContacts,
              activeThumbColor: LogbookColors.aqua,
              onChanged: (value) async {
                setState(() => config.showCrisisContacts = value);
                await _saveConfig();
              },
            ),
          ],
        ),
      ],
    ),
  );

  Widget _setupGroup(
    String title,
    List<String> items,
    bool behavior,
    AppLocalizations l10n,
  ) {
    final archivedList =
        behavior ? config.archivedTargetBehaviors : config.archivedSkills;

    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
        borderRadius: BorderRadius.circular(LogbookRadii.card),
        border: Border.all(color: LogbookColors.panelLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textLarge,
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          Wrap(
            spacing: LogbookGaps.small,
            runSpacing: LogbookGaps.small,
            children: [
              ...items.map(
                (item) => InputChip(
                  label: Text(
                    item,
                    style:
                        const TextStyle(fontSize: LogbookFontSizes.textSmall),
                  ),
                  deleteIcon: const Icon(Icons.archive_outlined, size: 16),
                  deleteIconColor: LogbookColors.muted,
                  deleteButtonTooltipMessage: l10n.archive,
                  onDeleted: () async {
                    setState(() {
                      items.remove(item);
                      if (!archivedList.contains(item)) {
                        archivedList.add(item);
                      }
                    });
                    await _saveConfig();
                  },
                  backgroundColor: LogbookColors.panel,
                ),
              ),
              ActionChip(
                label: Text(
                  l10n.add,
                  style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                ),
                avatar: const Icon(Icons.add, size: 16),
                onPressed: () => setState(
                  () =>
                      behavior ? isAddingBehavior = true : isAddingSkill = true,
                ),
              ),
            ],
          ),
          if (archivedList.isNotEmpty) ...[
            const SizedBox(height: LogbookGaps.small),
            Text(
              l10n.archivedHeader,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: LogbookGaps.tiny),
            Wrap(
              spacing: LogbookGaps.small,
              runSpacing: LogbookGaps.small,
              children: [
                for (final arch in archivedList)
                  InputChip(
                    label: Text(
                      arch,
                      style: TextStyle(
                        fontSize: LogbookFontSizes.textSmall,
                        color: LogbookColors.muted,
                      ),
                    ),
                    deleteIcon:
                        const Icon(Icons.unarchive_outlined, size: 16),
                    deleteIconColor: LogbookColors.aqua,
                    deleteButtonTooltipMessage: l10n.unarchive,
                    onDeleted: () async {
                      setState(() {
                        archivedList.remove(arch);
                        if (!items.contains(arch)) {
                          items.add(arch);
                        }
                      });
                      await _saveConfig();
                    },
                    backgroundColor: LogbookColors.panel.withValues(alpha: .5),
                  ),
              ],
            ),
          ],
          if ((behavior && isAddingBehavior) || (!behavior && isAddingSkill))
            Padding(
              padding: const EdgeInsets.only(top: LogbookPaddings.padSmall),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller:
                          behavior ? behaviorController : skillController,
                      autofocus: true,
                      decoration: InputDecoration(
                        hintText: behavior ? l10n.hintBehavior : l10n.hintSkill,
                        hintStyle: const TextStyle(
                            fontSize: LogbookFontSizes.textSmall),
                        isDense: true,
                        filled: true,
                        fillColor: LogbookColors.ink,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(LogbookRadii.medium),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => addItem(behavior: behavior),
                    icon: Icon(
                      Icons.check_rounded,
                      color: LogbookColors.aqua,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _AddCustomItemWizardDialog extends StatefulWidget {
  const _AddCustomItemWizardDialog({
    required this.section,
    required this.existingItems,
    required this.l10n,
  });

  final String section;
  final List<LogItemConfig> existingItems;
  final AppLocalizations l10n;

  @override
  State<_AddCustomItemWizardDialog> createState() =>
      _AddCustomItemWizardDialogState();
}

class _AddCustomItemWizardDialogState
    extends State<_AddCustomItemWizardDialog> {
  int _step = 0; // 0: Title & Type, 1: Min/Max/Interpretation, 2: Values & Meanings

  final TextEditingController _titleController = TextEditingController();
  LogItemType _selectedType = LogItemType.scale;

  int _min = 0;
  int _max = 5;
  String _interpretation = 'negative'; // 'positive', 'negative', 'neutral', 'custom'

  final Map<int, TextEditingController> _meaningControllers = {};
  final Map<int, String> _valueColors = {};

  @override
  void dispose() {
    _titleController.dispose();
    for (final c in _meaningControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  bool _isTitleInvalid() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return true;
    final lower = title.toLowerCase();
    return widget.existingItems.any((item) {
      final t = (item.customTitle ?? item.localizedTitle(widget.l10n))
          .trim()
          .toLowerCase();
      return t == lower;
    });
  }

  void _initValuesStep() {
    for (var v = _min; v <= _max; v++) {
      _meaningControllers[v] ??= TextEditingController();
      _valueColors[v] ??= LogItemConfig.plannedColorName(
        interpretation: _interpretation,
        value: v,
        min: _min,
        max: _max,
      );
    }
  }

  void _finish() {
    final title = _titleController.text.trim();
    if (title.isEmpty || _isTitleInvalid()) return;

    final id = 'custom_${DateTime.now().millisecondsSinceEpoch}';
    final labels = <int, String>{};
    for (var v = _min; v <= _max; v++) {
      final t = _meaningControllers[v]?.text.trim();
      if (t != null && t.isNotEmpty) {
        labels[v] = t;
      }
    }

    final item = LogItemConfig(
      id: id,
      section: widget.section,
      type: _selectedType,
      customTitle: title,
      min: _selectedType == LogItemType.scale ? _min : 0,
      max: _selectedType == LogItemType.scale ? _max : 5,
      interpretation:
          _selectedType == LogItemType.scale ? _interpretation : 'neutral',
      valueLabels: labels,
      valueColors: _selectedType == LogItemType.scale ? _valueColors : const {},
      enabled: true,
    );
    Navigator.pop(context, item);
  }

  Future<void> _pickColorForValue(int value) async {
    final options = [
      (
        'positiveGreen',
        widget.l10n.colorPositiveGreen,
        LogbookColors.positiveGreen,
      ),
      ('default', widget.l10n.colorDefault, LogbookColors.aqua),
      ('amber', widget.l10n.colorAmber, LogbookColors.amber),
      ('coral', widget.l10n.colorCoral, LogbookColors.coral),
    ];

    final chosen = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        backgroundColor: LogbookColors.panel,
        title: Text('${widget.l10n.interpretationLabel}: $value'),
        children: [
          for (final (key, label, color) in options)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, key),
              child: Row(
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text(
                    label,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
        ],
      ),
    );

    if (chosen != null) {
      setState(() {
        _valueColors[value] = chosen;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (_step) {
      case 1:
        return _buildStep1ScaleParams();
      case 2:
        return _buildStep2Values();
      case 0:
      default:
        return _buildStep0TitleAndType();
    }
  }

  Widget _buildStep0TitleAndType() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        widget.l10n.addField,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _titleController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: widget.l10n.fieldTitle,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          Text(
            widget.l10n.fieldType,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
          DropdownButton<LogItemType>(
            value: _selectedType,
            isExpanded: true,
            dropdownColor: LogbookColors.panel,
            items: [
              DropdownMenuItem(
                value: LogItemType.scale,
                child: Text(
                  widget.l10n.typeScale,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: LogItemType.toggle,
                child: Text(
                  widget.l10n.typeToggle,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: LogItemType.number,
                child: Text(
                  widget.l10n.typeNumber,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              DropdownMenuItem(
                value: LogItemType.text,
                child: Text(
                  widget.l10n.typeText,
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
            ],
            onChanged: (val) {
              if (val != null) {
                setState(() => _selectedType = val);
              }
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(widget.l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            final title = _titleController.text.trim();
            if (title.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(widget.l10n.nameCannotBeBlankOrDuplicate),
                ),
              );
              return;
            }
            if (_isTitleInvalid()) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(widget.l10n.nameCannotBeBlankOrDuplicate),
                ),
              );
              return;
            }
            if (_selectedType == LogItemType.scale) {
              setState(() => _step = 1);
            } else {
              _finish();
            }
          },
          child: Text(
            _selectedType == LogItemType.scale
                ? widget.l10n.nextStep
                : widget.l10n.add,
          ),
        ),
      ],
    );
  }

  Widget _buildStep1ScaleParams() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        '${_titleController.text.trim()} – ${widget.l10n.typeScale}',
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.l10n.scaleMinLabel,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                      DropdownButton<int>(
                        value: _min,
                        isExpanded: true,
                        dropdownColor: LogbookColors.panel,
                        items: [
                          for (var i = 0; i <= 5; i++)
                            DropdownMenuItem(
                              value: i,
                              child: Text('$i'),
                            ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _min = val;
                              if (_max <= _min) {
                                _max = (_min + 1).clamp(0, 6);
                              }
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: LogbookGaps.medium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.l10n.scaleMaxLabel,
                        style: TextStyle(
                          color: LogbookColors.muted,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                      DropdownButton<int>(
                        value: _max,
                        isExpanded: true,
                        dropdownColor: LogbookColors.panel,
                        items: [
                          for (var i = _min + 1; i <= 6; i++)
                            DropdownMenuItem(
                              value: i,
                              child: Text('$i'),
                            ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _max = val);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: LogbookGaps.medium),
            Text(
              widget.l10n.interpretationLabel,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
              ),
            ),
            DropdownButton<String>(
              value: _interpretation,
              isExpanded: true,
              dropdownColor: LogbookColors.panel,
              items: [
                DropdownMenuItem(
                  value: 'positive',
                  child: Text(
                    widget.l10n.interpretationPositive,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
                DropdownMenuItem(
                  value: 'negative',
                  child: Text(
                    widget.l10n.interpretationNegative,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
                DropdownMenuItem(
                  value: 'neutral',
                  child: Text(
                    widget.l10n.interpretationNeutral,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
                DropdownMenuItem(
                  value: 'custom',
                  child: Text(
                    widget.l10n.interpretationCustom,
                    style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                  ),
                ),
              ],
              onChanged: (val) {
                if (val != null) {
                  setState(() => _interpretation = val);
                }
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 0),
          child: Text(widget.l10n.backStep),
        ),
        FilledButton(
          onPressed: () {
            _initValuesStep();
            setState(() => _step = 2);
          },
          child: Text(widget.l10n.nextStep),
        ),
      ],
    );
  }

  Widget _buildStep2Values() {
    return AlertDialog(
      backgroundColor: LogbookColors.panel,
      title: Text(
        widget.l10n.scaleStepValuesTitle,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textLarge,
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.l10n.scaleStepValuesSubtitle,
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: LogbookFontSizes.textSmall,
                ),
              ),
              const SizedBox(height: LogbookGaps.medium),
              for (var v = _min; v <= _max; v++) ...[
                Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: LogItemConfig.resolveColor(
                          _valueColors[v] ?? 'default',
                        ),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$v',
                        style: TextStyle(
                          color: LogbookColors.ink,
                          fontWeight: FontWeight.w800,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                    ),
                    const SizedBox(width: LogbookGaps.small),
                    Expanded(
                      child: TextField(
                        controller: _meaningControllers[v],
                        decoration: InputDecoration(
                          hintText: '$v: ${widget.l10n.substantiveMeaningHint}',
                          hintStyle: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                          isDense: true,
                          filled: true,
                          fillColor: LogbookColors.ink.withValues(alpha: .3),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(LogbookRadii.medium),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    if (_interpretation == 'custom') ...[
                      const SizedBox(width: LogbookGaps.small),
                      InkWell(
                        borderRadius: BorderRadius.circular(LogbookRadii.pill),
                        onTap: () => _pickColorForValue(v),
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: LogbookColors.panelLight,
                              width: 2,
                            ),
                          ),
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: LogItemConfig.resolveColor(
                                _valueColors[v] ?? 'default',
                              ),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: LogbookGaps.small),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => setState(() => _step = 1),
          child: Text(widget.l10n.backStep),
        ),
        FilledButton(
          onPressed: _finish,
          child: Text(widget.l10n.add),
        ),
      ],
    );
  }
}
