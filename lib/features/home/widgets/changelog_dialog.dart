import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';

/// Displays the user-facing `CHANGELOG.md` entries starting at version `1.0.0`
/// in a classic bullet-point layout.
Future<void> showChangelogDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _ChangelogDialog(),
  );
}

class _ChangelogEntry {
  _ChangelogEntry({required this.header});

  final String header;
  final List<_ChangelogSection> sections = [];
}

class _ChangelogSection {
  _ChangelogSection({required this.title});

  final String title;
  final List<String> bullets = [];
}

class _ChangelogDialog extends StatelessWidget {
  const _ChangelogDialog();

  static String _stripMarkdown(String text) => text
      .replaceAll('**', '')
      .replaceAll('`', '')
      .replaceAll('*', '');

  static bool _isAtLeastV1(String versionHeader) {
    final match = RegExp(r'\[(\d+)\.').firstMatch(versionHeader);
    if (match == null) return true;
    final major = int.tryParse(match.group(1)!) ?? 0;
    return major >= 1;
  }

  static List<_ChangelogEntry> _parse(String markdown) {
    final entries = <_ChangelogEntry>[];
    _ChangelogEntry? currentEntry;
    _ChangelogSection? currentSection;

    for (final rawLine in markdown.split('\n')) {
      final line = rawLine.trimRight();
      if (line.startsWith('## [')) {
        if (!_isAtLeastV1(line)) break;
        currentEntry = _ChangelogEntry(
          header: line.substring(3).replaceAll('[', '').replaceAll(']', ''),
        );
        entries.add(currentEntry);
        currentSection = null;
      } else if (line.startsWith('### ') && currentEntry != null) {
        currentSection = _ChangelogSection(title: line.substring(4).trim());
        currentEntry.sections.add(currentSection);
      } else if (currentSection != null &&
          (line.startsWith('- ') || line.startsWith('  - '))) {
        final indent = line.startsWith('  - ') ? '  ◦ ' : '• ';
        final content = _stripMarkdown(line.trimLeft().substring(2).trim());
        currentSection.bullets.add('$indent$content');
      }
    }
    return entries;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      key: const ValueKey('changelog_dialog'),
      backgroundColor: LogbookColors.deepTeal,
      title: Row(
        children: [
          Icon(Icons.history_rounded, color: LogbookColors.aqua),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Text(
              l10n.changelogTitle,
              style: TextStyle(
                color: LogbookColors.mint,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: 420,
        height: 460,
        child: FutureBuilder<String>(
          future: rootBundle.loadString('CHANGELOG.md'),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: CircularProgressIndicator(color: LogbookColors.aqua),
              );
            }
            final entries = _parse(snapshot.data!);
            return ListView.separated(
              itemCount: entries.length,
              separatorBuilder: (_, _) =>
                  Divider(color: LogbookColors.panelLight, height: 24),
              itemBuilder: (context, index) {
                final entry = entries[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.header,
                      style: TextStyle(
                        color: LogbookColors.aqua,
                        fontWeight: FontWeight.w800,
                        fontSize: LogbookFontSizes.textMedium,
                      ),
                    ),
                    for (final section in entry.sections) ...[
                      const SizedBox(height: 6),
                      Text(
                        section.title,
                        style: TextStyle(
                          color: LogbookColors.mint,
                          fontWeight: FontWeight.w700,
                          fontSize: LogbookFontSizes.textSmall,
                        ),
                      ),
                      const SizedBox(height: 2),
                      for (final bullet in section.bullets)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 3),
                          child: Text(
                            bullet,
                            style: TextStyle(
                              color: LogbookColors.muted,
                              fontSize: LogbookFontSizes.textSmall,
                              height: 1.35,
                            ),
                          ),
                        ),
                    ],
                  ],
                );
              },
            );
          },
        ),
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).closeButtonLabel),
        ),
      ],
    );
  }
}
