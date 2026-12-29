import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../app/theme/logbook_theme.dart';
import '../../../l10n/app_localizations.dart';

/// Displays the bundled `PRIVACY.md` document offline inside a dialog.
Future<void> showPrivacyPolicyDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (_) => const _PrivacyPolicyDialog(),
  );
}

class _PrivacyPolicyDialog extends StatelessWidget {
  const _PrivacyPolicyDialog();

  static List<TextSpan> _parseInlineSpans(
    String text, {
    required TextStyle normalStyle,
    required TextStyle boldStyle,
  }) {
    final spans = <TextSpan>[];
    final pattern = RegExp(r'\*\*(.+?)\*\*');
    var start = 0;

    for (final match in pattern.allMatches(text)) {
      if (match.start > start) {
        final plain = text
            .substring(start, match.start)
            .replaceAll('`', '')
            .replaceAll('*', '');
        spans.add(TextSpan(text: plain, style: normalStyle));
      }
      final bold = (match.group(1) ?? '')
          .replaceAll('`', '')
          .replaceAll('*', '');
      spans.add(TextSpan(text: bold, style: boldStyle));
      start = match.end;
    }

    if (start < text.length) {
      final tail = text.substring(start).replaceAll('`', '').replaceAll('*', '');
      spans.add(TextSpan(text: tail, style: normalStyle));
    }

    return spans;
  }

  static List<Widget> _buildBlocks(String markdown) {
    final widgets = <Widget>[];
    final bodyStyle = TextStyle(
      color: LogbookColors.muted,
      fontSize: LogbookFontSizes.textSmall,
      height: 1.4,
    );
    final boldStyle = TextStyle(
      color: LogbookColors.mint,
      fontWeight: FontWeight.w700,
      fontSize: LogbookFontSizes.textSmall,
      height: 1.4,
    );

    for (final rawLine in markdown.split('\n')) {
      final line = rawLine.trim();
      if (line.isEmpty) {
        continue;
      }
      if (line.startsWith('# ')) {
        // Title is already shown in the dialog header.
        continue;
      }
      if (line.startsWith('## ')) {
        if (widgets.isNotEmpty) {
          widgets.add(const SizedBox(height: 14));
        }
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              line.substring(3).trim(),
              style: TextStyle(
                color: LogbookColors.aqua,
                fontWeight: FontWeight.w800,
                fontSize: LogbookFontSizes.textMedium,
              ),
            ),
          ),
        );
        continue;
      }
      if (line.startsWith('- ')) {
        final content = line.substring(2).trim();
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ', style: bodyStyle),
                Expanded(
                  child: SelectableText.rich(
                    TextSpan(
                      children: _parseInlineSpans(
                        content,
                        normalStyle: bodyStyle,
                        boldStyle: boldStyle,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
        continue;
      }

      widgets.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: SelectableText.rich(
            TextSpan(
              children: _parseInlineSpans(
                line,
                normalStyle: bodyStyle,
                boldStyle: boldStyle,
              ),
            ),
          ),
        ),
      );
    }

    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      key: const ValueKey('privacy_policy_dialog'),
      backgroundColor: LogbookColors.deepTeal,
      title: Row(
        children: [
          Icon(Icons.lock_outline_rounded, color: LogbookColors.aqua),
          const SizedBox(width: LogbookGaps.small),
          Expanded(
            child: Text(
              l10n.privateByDesignTitle,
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
          future: rootBundle.loadString('PRIVACY.md'),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: CircularProgressIndicator(color: LogbookColors.aqua),
              );
            }
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildBlocks(snapshot.data!),
              ),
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
