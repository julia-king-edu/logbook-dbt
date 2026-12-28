import 'package:flutter/material.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../core/models/logbook_config.dart';
import '../../../l10n/app_localizations.dart';
import '../../shared/medical_disclaimer_card.dart';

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

class _InitialSetupDialog extends StatelessWidget {
  const _InitialSetupDialog({
    required this.config,
    required this.onSave,
  });

  final LogbookConfig config;
  final Future<void> Function() onSave;

  Future<void> _complete(BuildContext context) async {
    config.setupCompleted = true;
    config.userNamePrompted = true;
    await onSave();
    if (context.mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      key: const ValueKey('initial_setup_dialog'),
      backgroundColor: LogbookColors.deepTeal,
      title: Row(
        children: [
          Icon(Icons.tune_rounded, color: LogbookColors.aqua),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Text(
              l10n.setupWizardTitle,
              style: TextStyle(
                color: LogbookColors.mint,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.setupWelcomeBody,
              style: TextStyle(
                color: LogbookColors.mint,
                fontSize: LogbookFontSizes.textMedium,
                height: 1.45,
              ),
            ),
            const SizedBox(height: LogbookGaps.large),
            const MedicalDisclaimerCard(
              key: ValueKey('initial_setup_medical_disclaimer'),
            ),
          ],
        ),
      ),
      actions: [
        FilledButton(
          key: const ValueKey('setup_finish_button'),
          onPressed: () => _complete(context),
          child: Text(l10n.setupWelcomeButton),
        ),
      ],
    );
  }
}
