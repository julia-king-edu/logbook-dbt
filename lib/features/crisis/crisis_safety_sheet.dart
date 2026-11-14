import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/models/logbook_config.dart';
import '../../l10n/app_localizations.dart';

Future<void> showCrisisSafetySheet(
  BuildContext context, {
  required String reason,
  bool showContacts = true,
  String trustedContactNumber = '',
  String crisisHotlineNumber = '',
}) {
  final l10n = AppLocalizations.of(context);

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: false,
    enableDrag: false,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: LogbookInsets.dialog,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: LogbookColors.coral.withValues(alpha: .14),
                  borderRadius: BorderRadius.circular(LogbookRadii.medium),
                ),
                child: Icon(
                  Icons.shield_rounded,
                  color: LogbookColors.coral,
                ),
              ),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  l10n.crisisSafetyTitle,
                  style: const TextStyle(
                    fontSize: LogbookFontSizes.textHuge,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.small),
          Text(
            reason,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
              height: 1.4,
            ),
          ),
          const SizedBox(height: LogbookGaps.large),
          _groundingCard(
            Icons.ac_unit_rounded,
            l10n.skillTemperatureTitle,
            l10n.skillTemperatureDetail,
          ),
          const SizedBox(height: 10),
          _groundingCard(
            Icons.air_rounded,
            l10n.skillBreathingTitle,
            l10n.skillBreathingDetail,
          ),
          const SizedBox(height: 10),
          _groundingCard(
            Icons.self_improvement_rounded,
            l10n.skillReleaseTensionTitle,
            l10n.skillReleaseTensionDetail,
          ),
          const SizedBox(height: 18),
          if (showContacts)
            CrisisContactButtons(
              trustedContactNumber: trustedContactNumber,
              crisisHotlineNumber: crisisHotlineNumber,
            ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.safeEnoughButton),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _groundingCard(IconData icon, String title, String detail) => Container(
  padding: LogbookInsets.cardTight,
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
        child: Icon(icon, color: LogbookColors.aqua, size: 20),
      ),
      const SizedBox(width: LogbookGaps.small),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              detail,
              style: TextStyle(
                color: LogbookColors.muted,
                fontSize: LogbookFontSizes.textSmall,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);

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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.numberCopiedSnackbar(number)),
        duration: const Duration(seconds: 3),
      ),
    );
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
