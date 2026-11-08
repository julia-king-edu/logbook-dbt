import 'package:flutter/material.dart';

void main() {
  runApp(const LogbookApp());
}

class LogbookApp extends StatelessWidget {
  const LogbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Logbook',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: LogbookColors.ink,
        colorScheme: ColorScheme.fromSeed(
          seedColor: LogbookColors.aqua,
          brightness: Brightness.dark,
        ),
        fontFamily: 'Avenir',
        useMaterial3: true,
      ),
      home: const LogbookHome(),
    );
  }
}

class LogbookColors {
  static const ink = Color(0xFF071C24);
  static const deepTeal = Color(0xFF0B3037);
  static const panel = Color(0xFF103E43);
  static const panelLight = Color(0xFF164C4D);
  static const aqua = Color(0xFF7DE2D1);
  static const mint = Color(0xFFB8F3DE);
  static const amber = Color(0xFFFFC56B);
  static const coral = Color(0xFFFF7B72);
  static const muted = Color(0xFF9AB7B6);
}

class DayCycleConfig {
  DayCycleConfig({this.startHour = 4});

  int startHour;

  String get startLabel => '${startHour.toString().padLeft(2, '0')}:00';

  String get endLabel => '${((startHour + 23) % 24).toString().padLeft(2, '0')}:59';
}

class LogbookConfig {
  LogbookConfig({DayCycleConfig? cycle}) : cycle = cycle ?? DayCycleConfig();

  final DayCycleConfig cycle;
  final List<String> targetBehaviors = ['Self-harm urges'];
  final List<String> skills = ['Pause and breathe'];
  bool hydrationTracked = false;
  int sleepHours = 7;
}

class LogbookHome extends StatefulWidget {
  const LogbookHome({super.key});

  @override
  State<LogbookHome> createState() => _LogbookHomeState();
}

class _LogbookHomeState extends State<LogbookHome> {
  final LogbookConfig config = LogbookConfig();
  int selectedTab = 0;
  bool isEditingCycle = false;
  bool isAddingBehavior = false;
  bool isAddingSkill = false;
  final behaviorController = TextEditingController();
  final skillController = TextEditingController();

  @override
  void dispose() {
    behaviorController.dispose();
    skillController.dispose();
    super.dispose();
  }

  String get dateLabel {
    const weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final now = DateTime.now();
    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}';
  }

  void showCycleEditor() {
    setState(() => isEditingCycle = true);
    showModalBottomSheet<void>(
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
              const Text('Your day cycle', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              const Text('Choose when your 24-hour day begins. This keeps night-shift routines intact.', style: TextStyle(color: LogbookColors.muted, height: 1.4)),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${config.cycle.startLabel} - ${config.cycle.endLabel}', style: const TextStyle(color: LogbookColors.aqua, fontSize: 18, fontWeight: FontWeight.w700)),
                  const Icon(Icons.schedule_rounded, color: LogbookColors.aqua),
                ],
              ),
              Slider(
                value: config.cycle.startHour.toDouble(),
                min: 0,
                max: 12,
                divisions: 12,
                activeColor: LogbookColors.aqua,
                inactiveColor: LogbookColors.panelLight,
                onChanged: (value) => setSheetState(() => config.cycle.startHour = value.round()),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () { Navigator.pop(context); setState(() => isEditingCycle = false); },
                  style: FilledButton.styleFrom(backgroundColor: LogbookColors.aqua, foregroundColor: LogbookColors.ink, padding: const EdgeInsets.symmetric(vertical: 15)),
                  child: const Text('Save day cycle', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    ).whenComplete(() => setState(() => isEditingCycle = false));
  }

  void addItem({required bool behavior}) {
    final controller = behavior ? behaviorController : skillController;
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      (behavior ? config.targetBehaviors : config.skills).add(value);
      controller.clear();
      if (behavior) isAddingBehavior = false; else isAddingSkill = false;
    });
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
            const Text('A softer next minute', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            const SizedBox(height: 7),
            const Text('Choose one small thing. Nothing else needs your attention right now.', style: TextStyle(color: LogbookColors.muted, height: 1.4)),
            const SizedBox(height: 18),
            buildGroundingCard(Icons.ac_unit_rounded, 'Temperature', 'Hold something cold against your cheeks for 30 seconds.'),
            const SizedBox(height: 10),
            buildGroundingCard(Icons.air_rounded, 'Paced breathing', 'Inhale for 4 seconds. Exhale for 6. Repeat five times.'),
            const SizedBox(height: 10),
            buildGroundingCard(Icons.self_improvement_rounded, 'Release tension', 'Press your feet into the floor, then let your shoulders drop.'),
            const SizedBox(height: 18),
            Row(children: [
              Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.call_outlined), label: const Text('Therapist'))),
              const SizedBox(width: 10),
              Expanded(child: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.phone_in_talk_outlined), label: const Text('Crisis line'), style: FilledButton.styleFrom(backgroundColor: LogbookColors.coral, foregroundColor: LogbookColors.ink))),
            ]),
          ],
        ),
      ),
    );
  }

  Widget buildGroundingCard(IconData icon, String title, String detail) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: LogbookColors.deepTeal, borderRadius: BorderRadius.circular(16), border: Border.all(color: LogbookColors.panelLight)),
    child: Row(children: [
      Container(width: 40, height: 40, decoration: BoxDecoration(color: LogbookColors.aqua.withOpacity(.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: LogbookColors.aqua)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text(detail, style: const TextStyle(color: LogbookColors.muted, fontSize: 12, height: 1.3))])),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectedTab,
          children: [buildToday(), buildSettings()],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) => setState(() => selectedTab = index),
        backgroundColor: LogbookColors.deepTeal,
        indicatorColor: LogbookColors.panelLight,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.waves_rounded), selectedIcon: Icon(Icons.waves_rounded, color: LogbookColors.aqua), label: 'Today'),
          NavigationDestination(icon: Icon(Icons.tune_rounded), selectedIcon: Icon(Icons.tune_rounded, color: LogbookColors.aqua), label: 'Setup'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showEmergencyKit,
        backgroundColor: LogbookColors.coral,
        foregroundColor: LogbookColors.ink,
        tooltip: 'Open emergency skill kit',
        child: const Icon(Icons.favorite_rounded),
      ),
    );
  }

  Widget buildToday() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: buildHeader()),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          sliver: SliverList(delegate: SliverChildListDelegate([
            buildGreeting(),
            const SizedBox(height: 18),
            buildCycleCard(),
            const SizedBox(height: 12),
            buildRoadmapCard(),
            const SizedBox(height: 12),
            buildSection('Daily foundations', Icons.spa_rounded, buildFoundations()),
            const SizedBox(height: 12),
            buildSection('Personal tracking', Icons.tune_rounded, buildPersonalTracking()),
            const SizedBox(height: 24),
            Center(child: Text('Week 1  •  Your private space', style: TextStyle(color: LogbookColors.muted.withOpacity(.8), fontSize: 12))),
          ])),
        ),
      ],
    );
  }

  Widget buildHeader() => Container(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
    decoration: const BoxDecoration(color: LogbookColors.deepTeal, border: Border(bottom: BorderSide(color: LogbookColors.panelLight))),
    child: Row(children: [
      Container(width: 42, height: 42, decoration: BoxDecoration(color: LogbookColors.aqua.withOpacity(.14), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.water_drop_rounded, color: LogbookColors.aqua)),
      const SizedBox(width: 12),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Logbook', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: .2)), Text('A calmer way to notice', style: TextStyle(color: LogbookColors.muted, fontSize: 12))])),
      IconButton(onPressed: () => setState(() => selectedTab = 1), icon: const Icon(Icons.person_outline_rounded, color: LogbookColors.mint)),
    ]),
  );

  Widget buildGreeting() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(dateLabel.toUpperCase(), style: const TextStyle(color: LogbookColors.aqua, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
    const SizedBox(height: 7),
    const Text('A small check-in\nfor a real day.', style: TextStyle(fontSize: 30, height: 1.05, fontWeight: FontWeight.w800)),
  ]);

  Widget buildCycleCard() => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: LogbookColors.panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: LogbookColors.panelLight)),
    child: Row(children: [
      Container(width: 44, height: 44, decoration: BoxDecoration(color: LogbookColors.aqua.withOpacity(.12), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.bedtime_rounded, color: LogbookColors.aqua)),
      const SizedBox(width: 13),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Your day cycle', style: TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text('${config.cycle.startLabel} to ${config.cycle.endLabel}', style: const TextStyle(color: LogbookColors.mint, fontSize: 13))])),
      TextButton(onPressed: showCycleEditor, child: const Text('Edit')),
    ]),
  );

  Widget buildRoadmapCard() => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(color: LogbookColors.amber.withOpacity(.08), borderRadius: BorderRadius.circular(18), border: Border.all(color: LogbookColors.amber.withOpacity(.3))),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Icon(Icons.check_circle_outline_rounded, color: LogbookColors.amber, size: 22),
      const SizedBox(width: 12),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Your foundation is ready', style: TextStyle(fontWeight: FontWeight.w700)), SizedBox(height: 4), Text('Day-cycle settings and personal prompts are ready for this session.', style: TextStyle(color: LogbookColors.muted, fontSize: 13, height: 1.35))])),
    ]),
  );

  Widget buildSection(String title, IconData icon, Widget content) => Container(
    decoration: BoxDecoration(color: LogbookColors.deepTeal, borderRadius: BorderRadius.circular(18), border: Border.all(color: LogbookColors.panelLight)),
    child: ExpansionTile(initiallyExpanded: true, tilePadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 3), childrenPadding: const EdgeInsets.fromLTRB(17, 0, 17, 17), leading: Icon(icon, color: LogbookColors.aqua), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), children: [content]),
  );

  Widget buildFoundations() => Column(children: [
    buildToggleRow('Hydration', 'Enough water today?', Icons.water_drop_outlined, config.hydrationTracked, (value) => setState(() => config.hydrationTracked = value)),
    const Divider(color: LogbookColors.panelLight, height: 24),
    Row(children: [const Icon(Icons.nights_stay_outlined, color: LogbookColors.muted), const SizedBox(width: 12), const Expanded(child: Text('Sleep last night')), Text('${config.sleepHours} h', style: const TextStyle(color: LogbookColors.mint, fontWeight: FontWeight.w700))]),
    Slider(value: config.sleepHours.toDouble(), min: 0, max: 12, divisions: 12, activeColor: LogbookColors.aqua, inactiveColor: LogbookColors.panelLight, onChanged: (value) => setState(() => config.sleepHours = value.round())),
  ]);

  Widget buildToggleRow(String title, String subtitle, IconData icon, bool value, ValueChanged<bool> onChanged) => Row(children: [Icon(icon, color: value ? LogbookColors.aqua : LogbookColors.muted), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), Text(subtitle, style: const TextStyle(color: LogbookColors.muted, fontSize: 12))])), Switch(value: value, onChanged: onChanged, activeColor: LogbookColors.aqua)]);

  Widget buildPersonalTracking() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const Text('Target behaviors', style: TextStyle(color: LogbookColors.muted, fontSize: 12, fontWeight: FontWeight.w700)),
    const SizedBox(height: 10),
    buildChips(config.targetBehaviors, true),
    const SizedBox(height: 18),
    const Text('Skills and new ways', style: TextStyle(color: LogbookColors.muted, fontSize: 12, fontWeight: FontWeight.w700)),
    const SizedBox(height: 10),
    buildChips(config.skills, false),
  ]);

  Widget buildChips(List<String> items, bool behavior) => Wrap(spacing: 8, runSpacing: 8, children: [...items.map((item) => Chip(label: Text(item), avatar: Icon(behavior ? Icons.flag_outlined : Icons.auto_awesome_outlined, size: 16, color: LogbookColors.aqua), backgroundColor: LogbookColors.panel, side: BorderSide(color: LogbookColors.panelLight))), ActionChip(label: const Text('Add'), avatar: const Icon(Icons.add, size: 16), onPressed: () => setState(() => behavior ? isAddingBehavior = true : isAddingSkill = true))]);

  Widget buildSettings() => ListView(padding: const EdgeInsets.fromLTRB(20, 28, 20, 30), children: [
    const Text('SETUP', style: TextStyle(color: LogbookColors.aqua, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
    const SizedBox(height: 8),
    const Text('Make it yours.', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    const Text('These settings shape your daily log. Keep them simple enough to use on difficult days.', style: TextStyle(color: LogbookColors.muted, height: 1.4)),
    const SizedBox(height: 24),
    buildCycleCard(),
    const SizedBox(height: 18),
    buildSetupGroup('Target behaviors', config.targetBehaviors, true),
    const SizedBox(height: 14),
    buildSetupGroup('Skills and new ways', config.skills, false),
    const SizedBox(height: 22),
    Container(padding: const EdgeInsets.all(17), decoration: BoxDecoration(color: LogbookColors.aqua.withOpacity(.08), borderRadius: BorderRadius.circular(18)), child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.lock_outline_rounded, color: LogbookColors.aqua), SizedBox(width: 12), Expanded(child: Text('Private by design\nThis preview keeps your configuration in the current session. Encrypted local storage and backup are next in the foundation pass.', style: TextStyle(color: LogbookColors.mint, height: 1.4)))])),
  ]);

  Widget buildSetupGroup(String title, List<String> items, bool behavior) => Container(padding: const EdgeInsets.all(17), decoration: BoxDecoration(color: LogbookColors.deepTeal, borderRadius: BorderRadius.circular(18), border: Border.all(color: LogbookColors.panelLight)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 12), Wrap(spacing: 8, runSpacing: 8, children: [...items.map((item) => InputChip(label: Text(item), onDeleted: items.length > 1 ? () => setState(() => items.remove(item)) : null, deleteIconColor: LogbookColors.muted, backgroundColor: LogbookColors.panel)), ActionChip(label: const Text('Add'), avatar: const Icon(Icons.add, size: 16), onPressed: () => setState(() => behavior ? isAddingBehavior = true : isAddingSkill = true))]), if ((behavior && isAddingBehavior) || (!behavior && isAddingSkill)) Padding(padding: const EdgeInsets.only(top: 14), child: Row(children: [Expanded(child: TextField(controller: behavior ? behaviorController : skillController, autofocus: true, decoration: InputDecoration(hintText: behavior ? 'e.g. scrolling' : 'e.g. self-compassion', filled: true, fillColor: LogbookColors.ink, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)))), IconButton(onPressed: () => addItem(behavior: behavior), icon: const Icon(Icons.check_rounded, color: LogbookColors.aqua))]))]));
}
