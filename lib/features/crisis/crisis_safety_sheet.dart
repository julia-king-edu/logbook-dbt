import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/models/logbook_config.dart';
import '../../l10n/app_localizations.dart';
import '../shared/app_snackbar.dart';

/// Shared row of crisis contact action buttons for trusted individual and
/// crisis hotline.
class CrisisContactButtons extends StatelessWidget {
  const CrisisContactButtons({
    super.key,
    required this.trustedContactNumber,
    required this.crisisHotlineNumber,
  });

  final String trustedContactNumber;
  final String crisisHotlineNumber;

  Future<void> _copyNumber(
    BuildContext context,
    AppLocalizations l10n,
    String number,
  ) async {
    await Clipboard.setData(ClipboardData(text: number));
    if (!context.mounted) return;
    showAppSnackBar(context, l10n.numberCopiedSnackbar(number));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final trusted = trustedContactNumber.trim();
    final hotline = crisisHotlineNumber.trim().isNotEmpty
        ? crisisHotlineNumber.trim()
        : LogbookConfig.defaultCrisisHotlineForLanguage(localeCode);

    return Row(
      children: [
        if (trusted.isNotEmpty) ...[
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _copyNumber(context, l10n, trusted),
              icon: const Icon(Icons.call_outlined),
              label: Text(
                '${l10n.callTrustedIndividual} ($trusted)',
                style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: FilledButton.icon(
            onPressed: () => _copyNumber(context, l10n, hotline),
            icon: const Icon(Icons.phone_in_talk_outlined),
            label: Text(
              '${l10n.crisisLine} ($hotline)',
              style: const TextStyle(fontSize: LogbookFontSizes.textSmall),
              overflow: TextOverflow.ellipsis,
            ),
            style: FilledButton.styleFrom(
              backgroundColor: LogbookColors.coral,
              foregroundColor: LogbookColors.ink,
            ),
          ),
        ),
      ],
    );
  }
}
