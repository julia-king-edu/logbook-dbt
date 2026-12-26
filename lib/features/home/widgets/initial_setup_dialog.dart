import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/logbook_config.dart';
import '../../../l10n/app_localizations.dart';

Future<void> showInitialSetupDialog(
  BuildContext context, {
  required LogbookConfig config,
  required Future<void> Function() onSave,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _InitialSetupDialog(
      config: config,
      onSave: onSave,
    ),
  );
}

class _InitialSetupDialog extends StatefulWidget {
  const _InitialSetupDialog({
    required this.config,
    required this.onSave,
  });

  final LogbookConfig config;
  final Future<void> Function() onSave;

  @override
  State<_InitialSetupDialog> createState() => _InitialSetupDialogState();
}

class _InitialSetupDialogState extends State<_InitialSetupDialog> {
  static const int _totalSteps = 4;

  int _step = 0;
  late final TextEditingController _nameController;
  late final TextEditingController _trustedController;
  late final TextEditingController _hotlineController;
  final TextEditingController _addBehaviorController = TextEditingController();
  final TextEditingController _addSkillController = TextEditingController();

  late bool _showDissociation;
  late bool _showCrisisContacts;
  late List<String> _behaviors;
  late List<String> _skills;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.config.userName);
    _trustedController =
        TextEditingController(text: widget.config.trustedContactNumber);
    _hotlineController =
        TextEditingController(text: widget.config.crisisHotlineNumber);
    _showDissociation = widget.config.showDissociationDiary;
    _showCrisisContacts = widget.config.showCrisisContacts;
    _behaviors = List<String>.from(widget.config.targetBehaviors);
    _skills = List<String>.from(widget.config.skills);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _trustedController.dispose();
    _hotlineController.dispose();
    _addBehaviorController.dispose();
    _addSkillController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    widget.config.userName = _nameController.text.trim();
    widget.config.userNamePrompted = true;
    widget.config.showDissociationDiary = _showDissociation;
    widget.config.targetBehaviors
      ..clear()
      ..addAll(_behaviors);
    widget.config.skills
      ..clear()
      ..addAll(_skills);
    widget.config.showCrisisContacts = _showCrisisContacts;
    widget.config.trustedContactNumber = _trustedController.text.trim();
    widget.config.crisisHotlineNumber = _hotlineController.text.trim();
    widget.config.setupCompleted = true;
    await widget.onSave();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _skip() async {
    widget.config.setupCompleted = true;
    widget.config.userNamePrompted = true;
    await widget.onSave();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _renameItem(
    AppLocalizations l10n,
    List<String> list,
    int index,
  ) async {
    final ctrl = TextEditingController(text: list[index]);
    final renamed = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: LogbookColors.panel,
        title: Text(l10n.edit),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, ctrl.text.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (renamed != null && renamed.isNotEmpty && mounted) {
      setState(() => list[index] = renamed);
    }
  }

  void _addItem(List<String> list, TextEditingController controller) {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    if (list.any((e) => e.toLowerCase() == value.toLowerCase())) return;
    setState(() {
      list.add(value);
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final defaultHotline =
        LogbookConfig.defaultCrisisHotlineForLanguage(l10n.localeName);

    return AlertDialog(
      key: const ValueKey('initial_setup_dialog'),
      backgroundColor: LogbookColors.deepTeal,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.setupWizardTitle,
            style: TextStyle(
              color: LogbookColors.mint,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.setupWizardStepOf(_step + 1, _totalSteps),
            style: TextStyle(
              color: LogbookColors.aqua,
              fontSize: LogbookFontSizes.textSmall,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: switch (_step) {
            0 => _buildNameStep(l10n),
            1 => _buildDissociationStep(l10n),
            2 => _buildBehaviorsStep(l10n),
            _ => _buildCrisisStep(l10n, defaultHotline),
          },
        ),
      ),
      actions: [
        if (_step == 0)
          TextButton(
            key: const ValueKey('setup_skip_button'),
            onPressed: _skip,
            child: Text(l10n.setupWizardSkip),
          )
        else
          TextButton(
            onPressed: () => setState(() => _step--),
            child: Text(l10n.previousStep),
          ),
        if (_step < _totalSteps - 1)
          FilledButton(
            key: const ValueKey('setup_next_button'),
            onPressed: () => setState(() => _step++),
            child: Text(l10n.nextStep),
          )
        else
          FilledButton(
            key: const ValueKey('setup_finish_button'),
            onPressed: _finish,
            child: Text(l10n.setupWizardFinish),
          ),
      ],
    );
  }

  Widget _buildNameStep(AppLocalizations l10n) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        l10n.setupWizardNameQuestion,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textMedium,
        ),
      ),
      const SizedBox(height: LogbookGaps.tiny),
      Text(
        l10n.setupWizardNameSubtitle,
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
        ),
      ),
      const SizedBox(height: LogbookGaps.medium),
      TextField(
        key: const ValueKey('setup_name_input'),
        controller: _nameController,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          labelText: l10n.userNameLabel,
          hintText: l10n.userNameHint,
          border: const OutlineInputBorder(),
        ),
      ),
    ],
  );

  Widget _buildDissociationStep(AppLocalizations l10n) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        l10n.setupWizardDissociationQuestion,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textMedium,
        ),
      ),
      const SizedBox(height: LogbookGaps.small),
      SwitchListTile(
        key: const ValueKey('setup_dissociation_switch'),
        contentPadding: EdgeInsets.zero,
        secondary: Icon(Icons.blur_on_rounded, color: LogbookColors.amber),
        title: Text(l10n.showDissociationDiaryLabel),
        subtitle: Text(
          l10n.showDissociationDiarySubtitle,
          style: TextStyle(
            color: LogbookColors.muted,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        value: _showDissociation,
        onChanged: (v) => setState(() => _showDissociation = v),
      ),
    ],
  );

  Widget _buildBehaviorsStep(AppLocalizations l10n) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        l10n.setupWizardBehaviorsQuestion,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: LogbookFontSizes.textMedium,
        ),
      ),
      const SizedBox(height: LogbookGaps.tiny),
      Text(
        l10n.setupWizardBehaviorsSubtitle,
        style: TextStyle(
          color: LogbookColors.muted,
          fontSize: LogbookFontSizes.textSmall,
        ),
      ),
      const SizedBox(height: LogbookGaps.medium),
      _buildEditableList(
        l10n: l10n,
        title: l10n.newWaysHeader,
        items: _skills,
        controller: _addSkillController,
        addKey: const ValueKey('setup_add_skill'),
      ),
      const SizedBox(height: LogbookGaps.medium),
      _buildEditableList(
        l10n: l10n,
        title: l10n.problemBehaviorHeader,
        items: _behaviors,
        controller: _addBehaviorController,
        addKey: const ValueKey('setup_add_behavior'),
      ),
    ],
  );

  Widget _buildEditableList({
    required AppLocalizations l10n,
    required String title,
    required List<String> items,
    required TextEditingController controller,
    required Key addKey,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: LogbookColors.aqua,
            fontWeight: FontWeight.w700,
            fontSize: LogbookFontSizes.textSmall,
          ),
        ),
        const SizedBox(height: 4),
        for (var i = 0; i < items.length; i++)
          Row(
            children: [
              Expanded(
                child: Text(
                  items[i],
                  style: const TextStyle(fontSize: LogbookFontSizes.textMedium),
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: LogbookColors.aqua,
                ),
                onPressed: () => _renameItem(l10n, items, i),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.delete_outline_rounded,
                  size: 18,
                  color: LogbookColors.coral,
                ),
                onPressed: () => setState(() => items.removeAt(i)),
              ),
            ],
          ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onSubmitted: (_) => _addItem(items, controller),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: l10n.setupWizardNewItemHint,
                  border: const OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 6),
            IconButton.filledTonal(
              key: addKey,
              onPressed: () => _addItem(items, controller),
              icon: const Icon(Icons.add_rounded, size: 18),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCrisisStep(AppLocalizations l10n, String defaultHotline) =>
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.setupWizardCrisisQuestion,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: LogbookFontSizes.textMedium,
            ),
          ),
          const SizedBox(height: LogbookGaps.tiny),
          Text(
            l10n.setupWizardCrisisSubtitle,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
            ),
          ),
          const SizedBox(height: LogbookGaps.small),
          SwitchListTile(
            key: const ValueKey('setup_crisis_switch'),
            contentPadding: EdgeInsets.zero,
            secondary: Icon(Icons.phone_outlined, color: LogbookColors.coral),
            title: Text(l10n.showContactsSwitch),
            value: _showCrisisContacts,
            onChanged: (v) => setState(() => _showCrisisContacts = v),
          ),
          if (_showCrisisContacts) ...[
            const SizedBox(height: LogbookGaps.small),
            TextField(
              key: const ValueKey('setup_trusted_input'),
              controller: _trustedController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: l10n.trustedContactNumberLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: LogbookGaps.small),
            TextField(
              key: const ValueKey('setup_hotline_input'),
              controller: _hotlineController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: l10n.crisisHotlineNumberLabel,
                hintText: defaultHotline,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ],
      );
}
