import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../features/shared/app_snackbar.dart';
import '../../l10n/app_localizations.dart';

const String kPrivacyPolicyUrl = 'https://julia-king.de/logbook/privacy';

@visibleForTesting
Future<bool> Function(String url)? externalUrlLauncherOverride;

Future<bool> openExternalUrl(BuildContext context, String url) async {
  var opened = false;
  try {
    if (externalUrlLauncherOverride != null) {
      opened = await externalUrlLauncherOverride!(url);
    } else if (Platform.isAndroid) {
      const channel = MethodChannel('com.jk.logbook/open_file');
      final result = await channel.invokeMethod<bool>('openUrl', {'url': url});
      opened = result == true;
    } else if (Platform.isLinux) {
      final result = await Process.run('xdg-open', [url]);
      opened = result.exitCode == 0;
    } else if (Platform.isMacOS) {
      final result = await Process.run('open', [url]);
      opened = result.exitCode == 0;
    } else if (Platform.isWindows) {
      final result = await Process.run('cmd', ['/c', 'start', '', url]);
      opened = result.exitCode == 0;
    }
  } catch (_) {
    opened = false;
  }

  if (!opened) {
    await Clipboard.setData(ClipboardData(text: url));
    if (context.mounted) {
      showAppSnackBar(
        context,
        AppLocalizations.of(context).linkCopiedSnackbar(url),
      );
    }
  }
  return opened;
}
