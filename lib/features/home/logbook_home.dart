import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/logbook_config.dart';
import '../daily_protocol/daily_protocol_screen.dart';
import '../backup/logbook_backup_service.dart';
import '../crisis/emergency_skill_kit.dart';
import '../notifications/local_check_in_service.dart';
import '../review/review_screen.dart';
import '../tension_curve/tension_curve_screen.dart';

class LogbookHome extends StatefulWidget {
  const LogbookHome({super.key, required this.database});

  final LogbookDatabase database;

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

  String get dateLabel {
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final now = DateTime.now();
    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }

  Future<void> showCycleEditor() async {
    var selectedHour = config.cycle.startHour;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: LogbookColors.deepTeal,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your day cycle',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              const Text(
                'Choose when your 24-hour day begins. This keeps night-shift routines intact.',
                style: TextStyle(color: LogbookColors.muted, height: 1.4),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${selectedHour.toString().padLeft(2, '0')}:00 - ${selectedHour.toString().padLeft(2, '0')}:00',
                    style: const TextStyle(
                      color: LogbookColors.aqua,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Icon(Icons.schedule_rounded, color: LogbookColors.aqua),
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
              const SizedBox(height: 8),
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
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Save day cycle',
                    style: TextStyle(fontWeight: FontWeight.w700),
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
    final controller = behavior ? behaviorController : skillController;
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      (behavior ? config.targetBehaviors : config.skills).add(value);
      controller.clear();
      if (behavior) {
        isAddingBehavior = false;
      } else {
        isAddingSkill = false;
      }
    });
    await _saveConfig();
  }

  void showEmergencyKit() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: LogbookColors.ink,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'A softer next minute',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 7),
            const Text(
              'Choose one small thing. Nothing else needs your attention right now.',
              style: TextStyle(color: LogbookColors.muted, height: 1.4),
            ),
            const SizedBox(height: 18),
            _groundingCard(
              Icons.ac_unit_rounded,
              'Temperature',
              'Hold something cold against your cheeks for 30 seconds.',
            ),
            const SizedBox(height: 10),
            _groundingCard(
              Icons.air_rounded,
              'Paced breathing',
              'Inhale for 4 seconds. Exhale for 6. Repeat five times.',
            ),
            const SizedBox(height: 10),
            _groundingCard(
              Icons.self_improvement_rounded,
              'Release tension',
              'Press your feet into the floor, then let your shoulders drop.',
            ),
            const SizedBox(height: 18),
            if (config.showCrisisContacts)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.call_outlined),
                      label: const Text('Therapist'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.phone_in_talk_outlined),
                      label: const Text('Crisis line'),
                      style: FilledButton.styleFrom(
                        backgroundColor: LogbookColors.coral,
                        foregroundColor: LogbookColors.ink,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _groundingCard(IconData icon, String title, String detail) =>
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: LogbookColors.panelLight),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: LogbookColors.aqua.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: LogbookColors.aqua),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    detail,
                    style: const TextStyle(
                      color: LogbookColors.muted,
                      fontSize: 12,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: isLoading
            ? const Center(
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
                  ),
                  ReviewScreen(config: config, database: widget.database),
                  _buildSettings(),
                ],
              ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        backgroundColor: LogbookColors.deepTeal,
        indicatorColor: LogbookColors.panelLight,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.waves_rounded),
            selectedIcon: Icon(Icons.waves_rounded, color: LogbookColors.aqua),
            label: 'Log',
          ),
          NavigationDestination(
            icon: Icon(Icons.show_chart_rounded),
            selectedIcon: Icon(
              Icons.show_chart_rounded,
              color: LogbookColors.aqua,
            ),
            label: 'Curve',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(
              Icons.analytics_outlined,
              color: LogbookColors.aqua,
            ),
            label: 'Review',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_rounded),
            selectedIcon: Icon(Icons.tune_rounded, color: LogbookColors.aqua),
            label: 'Setup',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showEmergencySkillKit(
          context,
          showContacts: config.showCrisisContacts,
        ),
        backgroundColor: LogbookColors.coral,
        foregroundColor: LogbookColors.ink,
        tooltip: 'Open emergency skill kit',
        child: const Icon(Icons.favorite_rounded),
      ),
    );
  }

  Widget _buildToday() => CustomScrollView(
    slivers: [
      SliverToBoxAdapter(child: _header()),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        sliver: SliverList(
          delegate: SliverChildListDelegate([
            _greeting(),
            const SizedBox(height: 18),
            _cycleCard(),
            const SizedBox(height: 12),
            _roadmapCard(),
            const SizedBox(height: 12),
            _section('Daily foundations', Icons.spa_rounded, _foundations()),
            const SizedBox(height: 12),
            _section(
              'Personal tracking',
              Icons.tune_rounded,
              _personalTracking(),
            ),
            const SizedBox(height: 24),
            Center(
              child: Text(
                'Week 1  •  Your private space',
                style: TextStyle(
                  color: LogbookColors.muted.withValues(alpha: .8),
                  fontSize: 12,
                ),
              ),
            ),
          ]),
        ),
      ),
    ],
  );

  Widget _header() => Container(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
    decoration: const BoxDecoration(
      color: LogbookColors.deepTeal,
      border: Border(bottom: BorderSide(color: LogbookColors.panelLight)),
    ),
    child: Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: LogbookColors.aqua.withValues(alpha: .14),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.water_drop_rounded,
            color: LogbookColors.aqua,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Logbook',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: .2,
                ),
              ),
              Text(
                'A calmer way to notice',
                style: TextStyle(color: LogbookColors.muted, fontSize: 12),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () => setState(() => selectedTab = 1),
          icon: const Icon(
            Icons.person_outline_rounded,
            color: LogbookColors.mint,
          ),
        ),
      ],
    ),
  );

  Widget _greeting() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        dateLabel.toUpperCase(),
        style: const TextStyle(
          color: LogbookColors.aqua,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.5,
        ),
      ),
      const SizedBox(height: 7),
      const Text(
        'A small check-in\nfor a real day.',
        style: TextStyle(
          fontSize: 30,
          height: 1.05,
          fontWeight: FontWeight.w800,
        ),
      ),
    ],
  );

  Widget _cycleCard() => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: LogbookColors.panel,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: LogbookColors.aqua.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.bedtime_rounded, color: LogbookColors.aqua),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your day cycle',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 3),
              Text(
                '${config.cycle.startLabel} to ${config.cycle.endLabel}',
                style: const TextStyle(color: LogbookColors.mint, fontSize: 13),
              ),
            ],
          ),
        ),
        TextButton(onPressed: showCycleEditor, child: const Text('Edit')),
      ],
    ),
  );

  Widget _roadmapCard() => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: LogbookColors.amber.withValues(alpha: .08),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.amber.withValues(alpha: .3)),
    ),
    child: const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.check_circle_outline_rounded,
          color: LogbookColors.amber,
          size: 22,
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your foundation is ready',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 4),
              Text(
                'Day-cycle settings and personal prompts are saved locally for this device.',
                style: TextStyle(
                  color: LogbookColors.muted,
                  fontSize: 13,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _section(String title, IconData icon, Widget content) => Container(
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: ExpansionTile(
      initiallyExpanded: true,
      tilePadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 3),
      childrenPadding: const EdgeInsets.fromLTRB(17, 0, 17, 17),
      leading: Icon(icon, color: LogbookColors.aqua),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      children: [content],
    ),
  );

  Widget _foundations() => Column(
    children: [
      _toggleRow(
        'Hydration',
        'Enough water today?',
        Icons.water_drop_outlined,
        config.hydrationTracked,
        (value) async {
          setState(() => config.hydrationTracked = value);
          await _saveConfig();
        },
      ),
      const Divider(color: LogbookColors.panelLight, height: 24),
      Row(
        children: [
          const Icon(Icons.nights_stay_outlined, color: LogbookColors.muted),
          const SizedBox(width: 12),
          const Expanded(child: Text('Sleep last night')),
          Text(
            '${config.sleepHours} h',
            style: const TextStyle(
              color: LogbookColors.mint,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      Slider(
        value: config.sleepHours.toDouble(),
        min: 0,
        max: 12,
        divisions: 12,
        activeColor: LogbookColors.aqua,
        inactiveColor: LogbookColors.panelLight,
        onChanged: (value) async {
          setState(() => config.sleepHours = value.round());
          await _saveConfig();
        },
      ),
    ],
  );

  Widget _toggleRow(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) => Row(
    children: [
      Icon(icon, color: value ? LogbookColors.aqua : LogbookColors.muted),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            Text(
              subtitle,
              style: const TextStyle(color: LogbookColors.muted, fontSize: 12),
            ),
          ],
        ),
      ),
      Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: LogbookColors.aqua,
      ),
    ],
  );

  Widget _personalTracking() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Target behaviors',
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 10),
      _chips(config.targetBehaviors, true),
      const SizedBox(height: 18),
      const Text(
        'Skills and new ways',
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 10),
      _chips(config.skills, false),
    ],
  );

  Widget _chips(List<String> items, bool behavior) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      ...items.map(
        (item) => Chip(
          label: Text(item),
          avatar: Icon(
            behavior ? Icons.flag_outlined : Icons.auto_awesome_outlined,
            size: 16,
            color: LogbookColors.aqua,
          ),
          backgroundColor: LogbookColors.panel,
          side: BorderSide(color: LogbookColors.panelLight),
        ),
      ),
      ActionChip(
        label: const Text('Add'),
        avatar: const Icon(Icons.add, size: 16),
        onPressed: () => setState(
          () => behavior ? isAddingBehavior = true : isAddingSkill = true,
        ),
      ),
    ],
  );

  Widget _buildSettings() => ListView(
    padding: const EdgeInsets.fromLTRB(20, 28, 20, 30),
    children: [
      const Text(
        'SETUP',
        style: TextStyle(
          color: LogbookColors.aqua,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.5,
        ),
      ),
      const SizedBox(height: 8),
      const Text(
        'Make it yours.',
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 8),
      const Text(
        'These settings shape your daily log. Keep them simple enough to use on difficult days.',
        style: TextStyle(color: LogbookColors.muted, height: 1.4),
      ),
      const SizedBox(height: 24),
      _cycleCard(),
      const SizedBox(height: 18),
      _setupGroup('Target behaviors', config.targetBehaviors, true),
      const SizedBox(height: 14),
      _setupGroup('Skills and new ways', config.skills, false),
      const SizedBox(height: 22),
      _safetySettings(),
      const SizedBox(height: 22),
      _weekFourActions(),
      const SizedBox(height: 22),
      Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: LogbookColors.aqua.withValues(alpha: .08),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.lock_outline_rounded, color: LogbookColors.aqua),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Private by design\nYour configuration is stored in the local Logbook database. Encryption and backup are controlled by the app foundation.',
                style: TextStyle(color: LogbookColors.mint, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _weekFourActions() => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Privacy and rhythm',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 5),
        const Text(
          'Keep a protected copy and make check-ins easier to remember.',
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: 12,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _exportBackup,
                icon: const Icon(Icons.upload_file_rounded),
                label: const Text('Export backup'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _importBackup,
                icon: const Icon(Icons.download_rounded),
                label: const Text('Restore'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _scheduleCheckIn,
            icon: const Icon(Icons.notifications_active_outlined),
            label: const Text('Schedule daily check-in'),
            style: FilledButton.styleFrom(
              backgroundColor: LogbookColors.panelLight,
              foregroundColor: LogbookColors.mint,
            ),
          ),
        ),
      ],
    ),
  );

  Future<String?> _backupPassword() async {
    final controller = TextEditingController();
    final password = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Backup password'),
        content: TextField(
          controller: controller,
          autofocus: true,
          obscureText: true,
          onSubmitted: (_) => Navigator.pop(context, controller.text),
          decoration: const InputDecoration(
            hintText: 'Required to encrypt or restore',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
    controller.dispose();
    return password?.isEmpty == true ? null : password;
  }

  Future<void> _exportBackup() async {
    final password = await _backupPassword();
    if (password == null) return;
    try {
      final path = await LogbookBackupService.exportBackup(
        database: widget.database,
        password: password,
      );
      if (mounted && path != null)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Encrypted backup saved to $path')),
        );
    } catch (error) {
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Backup failed: $error')));
    }
  }

  Future<void> _importBackup() async {
    final password = await _backupPassword();
    if (password == null) return;
    try {
      await LogbookBackupService.importBackup(
        database: widget.database,
        password: password,
      );
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Backup restored. Reopen Logbook to refresh all screens.',
            ),
          ),
        );
    } catch (error) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Could not restore that backup. Check the password and file.',
            ),
          ),
        );
    }
  }

  Future<void> _scheduleCheckIn() async {
    try {
      await LocalCheckInService.instance.initialize();
      final scheduled = await LocalCheckInService.instance
          .scheduleDailyCheckIn();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            scheduled
                ? 'Daily check-in scheduled.'
                : 'Recurring notifications are unavailable on Linux desktop.',
          ),
        ),
      );
    } catch (_) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Notifications are unavailable on this device.'),
          ),
        );
    }
  }

  Widget _safetySettings() => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Crisis safety',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 5),
        const Text(
          'Show the safety popup only for a recent high-tension point.',
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: 12,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            const Icon(Icons.timer_outlined, color: LogbookColors.aqua),
            const SizedBox(width: 12),
            const Expanded(child: Text('Popup recency window')),
            DropdownButton<int>(
              value: config.crisisPopupWindowMinutes,
              dropdownColor: LogbookColors.panel,
              items: [30, 60, 90, 120, 150, 180]
                  .map(
                    (minutes) => DropdownMenuItem(
                      value: minutes,
                      child: Text('$minutes min'),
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
        const Divider(color: LogbookColors.panelLight, height: 24),
        Row(
          children: [
            const Icon(Icons.phone_in_talk_outlined, color: LogbookColors.aqua),
            const SizedBox(width: 12),
            const Expanded(
              child: Text('Show psychologist and crisis line buttons'),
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
  ) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: LogbookColors.deepTeal,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: LogbookColors.panelLight),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ...items.map(
              (item) => InputChip(
                label: Text(item),
                onDeleted: items.length > 1
                    ? () async {
                        setState(() => items.remove(item));
                        await _saveConfig();
                      }
                    : null,
                deleteIconColor: LogbookColors.muted,
                backgroundColor: LogbookColors.panel,
              ),
            ),
            ActionChip(
              label: const Text('Add'),
              avatar: const Icon(Icons.add, size: 16),
              onPressed: () => setState(
                () => behavior ? isAddingBehavior = true : isAddingSkill = true,
              ),
            ),
          ],
        ),
        if ((behavior && isAddingBehavior) || (!behavior && isAddingSkill))
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: behavior ? behaviorController : skillController,
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: behavior
                          ? 'e.g. scrolling'
                          : 'e.g. self-compassion',
                      filled: true,
                      fillColor: LogbookColors.ink,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => addItem(behavior: behavior),
                  icon: const Icon(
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
