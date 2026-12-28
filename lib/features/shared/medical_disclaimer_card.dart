import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../l10n/app_localizations.dart';

class MedicalDisclaimerCard extends StatelessWidget {
  const MedicalDisclaimerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: LogbookInsets.cardTight,
      decoration: BoxDecoration(
        color: LogbookColors.amber.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(LogbookRadii.card),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, color: LogbookColors.amber),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.medicalDisclaimerTitle,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontWeight: FontWeight.w700,
                    fontSize: LogbookFontSizes.textSmall,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.medicalDisclaimerBody,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textSmall,
                    height: 1.35,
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
