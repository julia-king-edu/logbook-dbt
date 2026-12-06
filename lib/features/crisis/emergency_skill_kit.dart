import 'package:flutter/material.dart';

import '../../app/theme/logbook_theme.dart';
import '../../core/database/logbook_database.dart';
import '../../core/models/logbook_config.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/app_localizations_extras.dart';
import '../skills/data/predefined_skills.dart';
import '../skills/models/skill_models.dart';
import '../skills/widgets/skill_guidance_sheet.dart';
import 'crisis_safety_sheet.dart';

Future<void> showEmergencySkillKit(
  BuildContext context, {
  required bool showContacts,
  LogbookConfig? config,
  LogbookDatabase? database,
  String? reason,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: LogbookColors.ink,
    showDragHandle: true,
    builder: (context) => _EmergencySkillKit(
      showContacts: showContacts,
      config: config,
      database: database,
      reason: reason,
    ),
  );
}

class _EmergencySkillKit extends StatefulWidget {
  const _EmergencySkillKit({
    required this.showContacts,
    this.config,
    this.database,
    this.reason,
  });

  final bool showContacts;
  final LogbookConfig? config;
  final LogbookDatabase? database;
  final String? reason;

  @override
  State<_EmergencySkillKit> createState() => _EmergencySkillKitState();
}

class _EmergencySkillKitState extends State<_EmergencySkillKit>
    with SingleTickerProviderStateMixin {
  AnimationController? breathing;

  @override
  void initState() {
    super.initState();
    final hasChain = _libraryState.skillskette.any((id) => id.isNotEmpty);
    if (!hasChain) {
      breathing = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 10),
      )..repeat();
    }
  }

  @override
  void dispose() {
    breathing?.dispose();
    super.dispose();
  }

  SkillLibraryState get _libraryState =>
      widget.config?.skillsLibrary ?? SkillLibraryState.initial();

  Future<void> _saveLibraryState(SkillLibraryState newState) async {
    if (widget.config != null && widget.database != null) {
      widget.config!.skillsLibrary = newState;
      await widget.database!.saveConfig(widget.config!);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final chain = _libraryState.skillskette;

    final chainEntries = <(int, DbtSkill)>[];
    for (int i = 0; i < chain.length; i++) {
      final id = chain[i];
      if (id.isNotEmpty) {
        final s = PredefinedSkills.findById(
          id,
          customSkills: _libraryState.customSkills,
        );
        if (s != null) {
          chainEntries.add((i, s));
        }
      }
    }

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          LogbookInsets.dialog.left,
          LogbookInsets.dialog.top,
          LogbookInsets.dialog.right,
          LogbookInsets.dialog.bottom + LogbookGaps.medium,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Row(
            children: [
              Icon(Icons.shield_outlined, color: LogbookColors.coral),
              const SizedBox(width: LogbookGaps.small),
              Expanded(
                child: Text(
                  l10n.emergencyKitTitle,
                  style: TextStyle(
                    color: LogbookColors.mint,
                    fontSize: LogbookFontSizes.textTitle,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: LogbookGaps.tiny),
          if (widget.reason != null && widget.reason!.isNotEmpty) ...[
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: LogbookGaps.small),
              padding: LogbookInsets.cardTight,
              decoration: BoxDecoration(
                color: LogbookColors.coral.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(LogbookRadii.card),
                border: Border.all(
                  color: LogbookColors.coral.withValues(alpha: .4),
                ),
              ),
              child: Text(
                widget.reason!,
                style: TextStyle(
                  color: LogbookColors.mint,
                  fontSize: LogbookFontSizes.textSmall,
                  height: 1.4,
                ),
              ),
            ),
          ],
          Text(
            l10n.skills.chainEmergencySubtitle,
            style: TextStyle(
              color: LogbookColors.muted,
              fontSize: LogbookFontSizes.textSmall,
              height: 1.4,
            ),
          ),
          const SizedBox(height: LogbookGaps.medium),
          if (chainEntries.isNotEmpty) ...[
            for (int idx = 0; idx < chainEntries.length; idx++) ...[
              if (idx > 0 &&
                  chainEntries[idx - 1].$1 < 3 &&
                  chainEntries[idx].$1 >= 3)
                Container(
                  height: 2,
                  margin: const EdgeInsets.symmetric(
                    horizontal: LogbookGaps.medium,
                    vertical: LogbookGaps.medium,
                  ),
                  decoration: BoxDecoration(
                    color: LogbookColors.mint.withValues(alpha: .45),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              _buildSkillsketteItem(
                l10n,
                chainEntries[idx].$1 + 1,
                chainEntries[idx].$2,
              ),
              if (idx < chainEntries.length - 1 &&
                  !(chainEntries[idx].$1 < 3 &&
                      chainEntries[idx + 1].$1 >= 3))
                const SizedBox(height: LogbookGaps.small),
            ],
          ] else ...[
            _groundingCard(
              Icons.ac_unit_rounded,
              l10n.skillTemperatureTitle,
              l10n.skillTemperatureDetail,
            ),
            const SizedBox(height: LogbookGaps.small),
            _breathingCard(l10n),
            const SizedBox(height: LogbookGaps.small),
            _groundingCard(
              Icons.self_improvement_rounded,
              l10n.skillReleaseTensionTitle,
              l10n.skillReleaseTensionDetail,
            ),
          ],
          if (widget.showContacts) ...[
            const SizedBox(height: LogbookGaps.medium),
            CrisisContactButtons(
              trustedContactNumber: widget.config?.trustedContactNumber ?? '',
              crisisHotlineNumber: widget.config?.crisisHotlineNumber ?? '',
            ),
          ],
        ],
      ),
      ),
    );
  }

  Widget _buildSkillsketteItem(
    AppLocalizations l10n,
    int stepNumber,
    DbtSkill skill,
  ) {
    return InkWell(
      onTap: () => showSkillGuidanceSheet(
        context,
        skill: skill,
        libraryState: _libraryState,
        onSave: _saveLibraryState,
      ),
      borderRadius: BorderRadius.circular(LogbookRadii.card),
      child: Container(
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(color: LogbookColors.panelLight),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: LogbookColors.aqua.withValues(alpha: .18),
                shape: BoxShape.circle,
              ),
              child: Text(
                '$stepNumber',
                style: TextStyle(
                  color: LogbookColors.aqua,
                  fontWeight: FontWeight.w800,
                  fontSize: LogbookFontSizes.textMedium,
                ),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: LogbookColors.aqua.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(LogbookRadii.medium),
              ),
              child: Icon(skill.iconData, color: LogbookColors.aqua, size: 20),
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    skill.localizedName(l10n),
                    style: TextStyle(
                      color: LogbookColors.mint,
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    skill.localizedDescription(l10n),
                    style: TextStyle(
                      color: LogbookColors.muted,
                      fontSize: LogbookFontSizes.textSmall,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, color: LogbookColors.muted, size: 14),
          ],
        ),
      ),
    );
  }

  Widget _breathingCard(AppLocalizations l10n) {
    final controller = breathing ??= AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final phase = controller.value < .4
            ? controller.value / .4
            : controller.value < .6
            ? 1
            : 1 - (controller.value - .6) / .4;
      return Container(
        padding: LogbookInsets.cardTight,
        decoration: BoxDecoration(
          color: LogbookColors.deepTeal,
          borderRadius: BorderRadius.circular(LogbookRadii.card),
          border: Border.all(color: LogbookColors.panelLight),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 38,
              height: 38,
              child: Center(
                child: Container(
                  width: 18 + phase * 18,
                  height: 18 + phase * 18,
                  decoration: BoxDecoration(
                    color: LogbookColors.aqua,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
            const SizedBox(width: LogbookGaps.small),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.skillBreathingTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: LogbookFontSizes.textMedium,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.skillBreathingVisualDetail,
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
      },
    );
  }

  Widget _groundingCard(IconData icon, String title, String detail) =>
      Container(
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
}
