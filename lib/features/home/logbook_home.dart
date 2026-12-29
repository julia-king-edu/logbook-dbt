import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/log_item_config.dart';
import '../../core/models/logbook_config.dart';
import '../../core/utils/date_key.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/app_localizations_extras.dart';
import '../backup/logbook_backup_service.dart';
import '../crisis/emergency_skill_kit.dart';
import '../daily_goal/daily_goal_screen.dart';
import '../daily_protocol/daily_protocol_screen.dart';
import '../notifications/local_check_in_service.dart';
import '../review/review_screen.dart';
import '../shared/app_snackbar.dart';
import '../shared/medical_disclaimer_card.dart';
import '../shared/tab_settings_card.dart';
import '../skills/skills_screen.dart';
import '../tension_curve/tension_curve_screen.dart';
import '../tension_curve/tension_widget_service.dart';
import 'logbook_controller.dart';
import 'widgets/add_custom_item_wizard_dialog.dart';
import 'widgets/changelog_dialog.dart';
import 'widgets/initial_setup_dialog.dart';
import 'widgets/privacy_policy_dialog.dart';

part 'widgets/logbook_setup_panel.dart';
part 'widgets/setup_review_panel.dart';
part 'widgets/setup_log_layout_panel.dart';
part 'widgets/setup_locks_and_backup_panel.dart';

class _UserNameDialog extends StatefulWidget {
  const _UserNameDialog({required this.initialName});

  final String initialName;

  @override
  State<_UserNameDialog> createState() => _UserNameDialogState();
}

class _UserNameDialogState extends State<_UserNameDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialName,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      backgroundColor: LogbookColors.deepTeal,
      title: Text(l10n.userNameLabel),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          hintText: l10n.userNameHint,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        if (widget.initialName.trim().isNotEmpty)
          TextButton(
            onPressed: () => Navigator.pop(context, ''),
            child: Text(l10n.clearAction),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _controller.text.trim()),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

class _BackupPasswordDialog extends StatefulWidget {
  const _BackupPasswordDialog();

  @override
  State<_BackupPasswordDialog> createState() => _BackupPasswordDialogState();
}

class _BackupPasswordDialogState extends State<_BackupPasswordDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.backupPasswordTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        obscureText: true,
        onSubmitted: (_) => Navigator.pop(context, _controller.text),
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
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text(l10n.continueAction),
        ),
      ],
    );
  }
}

class LogbookHome extends StatefulWidget {
  const LogbookHome({
    super.key,
    required this.database,
    this.onLanguageChanged,
    this.onThemeChanged,
    this.promptSetupIfNeeded = true,
  });

  final LogbookDatabase database;
  final ValueChanged<String?>? onLanguageChanged;
  final ValueChanged<String>? onThemeChanged;
  final bool promptSetupIfNeeded;

  @override
  State<LogbookHome> createState() => _LogbookHomeState();
}

class _LogbookHomeState extends State<LogbookHome>
    with WidgetsBindingObserver {
  late final LogbookController _controller = LogbookController(
    database: widget.database,
  );
  bool isAddingBehavior = false;
  bool isAddingSkill = false;
  bool isAddingBehaviorPartial = false;
  bool isAddingSkillPartial = false;
  final behaviorController = TextEditingController();
  final skillController = TextEditingController();
  bool _hideArchivedBehaviors = false;
  bool _hideArchivedSkills = false;
  final Set<String> _expandedArchivedLayoutSections = {};
  bool _showArchivedReviewLayout = false;
  final Map<String, bool> _settingsExpandedByTab = {};
  final Map<String, VoidCallback> _closeSettingsByTab = {};
  DateTime? _lastBackPressAt;

  String _activeTabKey() => switch (selectedTab) {
    0 => 'goal',
    1 => 'curve',
    2 => 'log',
    3 => 'review',
    _ => 'skills',
  };

  void _handleSystemBack(AppLocalizations l10n) {
    final activeKey = _activeTabKey();
    if (_settingsExpandedByTab[activeKey] == true) {
      _settingsExpandedByTab[activeKey] = false;
      _lastBackPressAt = null;
      _closeSettingsByTab[activeKey]?.call();
      return;
    }

    final now = DateTime.now();
    final last = _lastBackPressAt;
    if (last != null && now.difference(last) <= const Duration(seconds: 2)) {
      _lastBackPressAt = null;
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      SystemNavigator.pop();
      return;
    }

    _lastBackPressAt = now;
    showAppSnackBar(
      context,
      l10n.pressBackAgainToExit,
      duration: const Duration(seconds: 2),
    );
  }

  LogbookConfig get config => _controller.config;
  int get selectedTab => _controller.selectedTab;
  DateTime get selectedDate => _controller.selectedDate;
  bool get isLoading => _controller.isLoading;

  void _handleNotificationPayload() {
    final payload = LocalCheckInService.instance.pendingTabPayload.value;
    if (payload == null || !mounted) return;
    LocalCheckInService.instance.pendingTabPayload.value = null;
    _controller.selectTabByKey(payload);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    LocalCheckInService.instance.pendingTabPayload
        .addListener(_handleNotificationPayload);
    _loadConfig();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !isLoading) {
      TensionWidgetService.syncAndDrain(
        config: config,
        database: widget.database,
      );
    }
  }

  Future<void> _loadConfig() async {
    final pendingPayload = LocalCheckInService.instance.pendingTabPayload.value;
    if (pendingPayload != null) {
      LocalCheckInService.instance.pendingTabPayload.value = null;
    }
    await _controller.loadConfig(pendingPayload: pendingPayload);
    await TensionWidgetService.syncAndDrain(
      config: config,
      database: widget.database,
    );
    if (!mounted) return;
    if (!config.setupCompleted && widget.promptSetupIfNeeded) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || config.setupCompleted) return;
        _localizeUntouchedDefaultsIfNeeded();
        showInitialSetupDialog(
          context,
          config: config,
          onSave: _saveConfig,
        );
      });
    }
  }

  void _localizeUntouchedDefaultsIfNeeded() {
    final l10n = AppLocalizations.of(context);
    if (l10n.localeName != 'en') return;
    final deBehavior = LogbookConfig.defaultTargetBehaviorsForLanguage('de').first;
    final deSkill = LogbookConfig.defaultSkillsForLanguage('de').first;
    if (config.targetBehaviors.length == 1 &&
        config.targetBehaviors.first == deBehavior) {
      config.targetBehaviors[0] =
          LogbookConfig.defaultTargetBehaviorsForLanguage('en').first;
    }
    if (config.skills.length == 1 && config.skills.first == deSkill) {
      config.skills[0] = LogbookConfig.defaultSkillsForLanguage('en').first;
    }
  }

  Future<void> _editUserName(AppLocalizations l10n) async {
    final result = await showDialog<String>(
      context: context,
      builder: (_) => _UserNameDialog(initialName: config.userName),
    );
    if (result == null || !mounted) return;
    await _controller.setUserName(result);
  }

  Widget _userNameCard(AppLocalizations l10n) {
    final trimmed = config.userName.trim();
    return Container(
      padding: LogbookInsets.card,
      decoration: BoxDecoration(
        color: LogbookColors.deepTeal,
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
              Icons.person_outline_rounded,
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
                  l10n.userNameLabel,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textMedium,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  trimmed.isNotEmpty ? trimmed : l10n.notSetLabel,
                  style: TextStyle(
                    color: trimmed.isNotEmpty
                        ? LogbookColors.mint
                        : LogbookColors.muted,
                    fontSize: LogbookFontSizes.textSmall,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => _editUserName(l10n),
            child: Text(
              l10n.edit,
              style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveConfig() async {
    await _controller.saveConfig();
    await TensionWidgetService.syncAndDrain(
      config: config,
      database: widget.database,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    LocalCheckInService.instance.pendingTabPayload
        .removeListener(_handleNotificationPayload);
    behaviorController.dispose();
    skillController.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> showCycleEditor(AppLocalizations l10n) async {
    var selectedHour = config.cycle.startHour;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: LogbookColors.deepTeal,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          top: false,
          child: Padding(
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
                    await _controller.setDayCycleStartHour(selectedHour);
                    if (context.mounted) Navigator.pop(context);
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
      ),
    );
  }

  Future<void> addItem({required bool behavior}) async {
    final l10n = AppLocalizations.of(context);
    final controller = behavior ? behaviorController : skillController;
    final allowPartial =
        behavior ? isAddingBehaviorPartial : isAddingSkillPartial;
    final added = await _controller.addTrackedItem(
      behavior: behavior,
      rawName: controller.text,
      allowPartial: allowPartial,
    );
    if (!added) {
      if (mounted) {
        showAppSnackBar(context, l10n.nameCannotBeBlankOrDuplicate);
      }
      return;
    }
    if (!mounted) return;
    setState(() {
      controller.clear();
      if (behavior) {
        isAddingBehavior = false;
        isAddingBehaviorPartial = false;
      } else {
        isAddingSkill = false;
        isAddingSkillPartial = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          _handleSystemBack(l10n);
        },
        child: Scaffold(
        body: SafeArea(
          child: isLoading
              ? Center(
                  child: CircularProgressIndicator(color: LogbookColors.aqua),
                )
              : IndexedStack(
                  index: selectedTab,
                  children: [
                    DailyGoalScreen(
                      config: config,
                      database: widget.database,
                      date: selectedDate,
                      onDateChanged: _controller.setDate,
                      isActive: selectedTab == 0,
                      closeSettingsSignal: _controller.tabReselectSignal,
                      settingsBuilder: (expanded, onClose) =>
                          _buildInlineSettings(l10n, 'goal', expanded, onClose),
                    ),
                    TensionCurveScreen(
                      config: config,
                      database: widget.database,
                      date: selectedDate,
                      onDateChanged: _controller.setDate,
                      isActive: selectedTab == 1,
                      closeSettingsSignal: _controller.tabReselectSignal,
                      settingsBuilder: (expanded, onClose) =>
                          _buildInlineSettings(
                            l10n,
                            'curve',
                            expanded,
                            onClose,
                          ),
                    ),
                    DailyProtocolScreen(
                      config: config,
                      database: widget.database,
                      date: selectedDate,
                      onDateChanged: _controller.setDate,
                      isActive: selectedTab == 2,
                      closeSettingsSignal: _controller.tabReselectSignal,
                      settingsBuilder: (expanded, onClose) =>
                          _buildInlineSettings(l10n, 'log', expanded, onClose),
                    ),
                    ReviewScreen(
                      config: config,
                      database: widget.database,
                      date: selectedDate,
                      onDateChanged: _controller.setDate,
                      isActive: selectedTab == 3,
                      closeSettingsSignal: _controller.tabReselectSignal,
                      settingsBuilder: (expanded, onClose) =>
                          _buildInlineSettings(
                            l10n,
                            'review',
                            expanded,
                            onClose,
                          ),
                    ),
                    SkillsScreen(
                      config: config,
                      database: widget.database,
                    ),
                  ],
                ),
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: NavigationBar(
            selectedIndex: selectedTab,
            onDestinationSelected: (index) {
              _lastBackPressAt = null;
              _controller.selectTab(index);
            },
          backgroundColor: LogbookColors.deepTeal,
          indicatorColor: LogbookColors.panelLight,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.flag_outlined),
              selectedIcon: Icon(
                Icons.flag_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.dailyGoalTab,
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
              icon: const Icon(Icons.waves_rounded),
              selectedIcon: Icon(
                Icons.waves_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.navLog,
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
              icon: const Icon(Icons.psychology_alt_outlined),
              selectedIcon: Icon(
                Icons.psychology_alt_rounded,
                color: LogbookColors.aqua,
              ),
              label: l10n.navSkills,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'emergency_kit_fab',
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
      ),
      ),
    );
  }


  void _updateState(VoidCallback fn) => setState(fn);
}
