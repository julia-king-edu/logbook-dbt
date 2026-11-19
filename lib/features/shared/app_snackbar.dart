import 'package:flutter/material.dart';

/// Standard duration for transient in-app notification banners.
const Duration kAppSnackBarDuration = Duration(seconds: 3);

/// Displays a [SnackBar] that automatically dismisses after [duration]
/// (defaulting to 3 seconds), even when an [action] is provided.
void showAppSnackBar(
  BuildContext context,
  String message, {
  SnackBarAction? action,
  Duration duration = kAppSnackBarDuration,
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Text(message),
      duration: duration,
      persist: false,
      action: action,
    ),
  );
}
