import 'package:flutter/widgets.dart';

// =============================================================================
// 1. PRIMITIVE TUNABLE SCALES (Sizes, Paddings, Radii & Timings)
// =============================================================================

/// Central typography scale (logical pixels).
/// Each category can be tuned via a single line.
abstract final class LogbookFontSizes {
  static const double textTiny = 10.0;
  static const double textSmall = 12.0;
  static const double textMedium = 14.0;
  static const double textLarge = 16.0;
  static const double textHuge = 20.0;
  static const double textTitle = 24.0;
}

/// Central padding and spacing scale (logical pixels).
/// Each distance can be tuned via a single line.
abstract final class LogbookPaddings {
  static const double padTiny = 3.0;
  static const double padSmall = 6.0;
  static const double padMedium = 9.0;
  static const double padLarge = 12.0;
  static const double padHuge = 15.0;
  static const double padScreen = 12.0;
  static const double padScreenBottom = 88.0;
}

/// Central corner radii scale (logical pixels).
abstract final class LogbookRadii {
  static const double small = 8.0;
  static const double medium = 12.0;
  static const double large = 16.0;
  static const double card = 14.0;
  static const double pill = 24.0;
}

/// Central animation and transition timings.
abstract final class LogbookDurations {
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration expandFade = Duration(milliseconds: 250);
  static const Duration expandSize = Duration(milliseconds: 300);
}

// =============================================================================
// 2. DERIVED SPACING & EDGE INSETS
// =============================================================================

/// Central gap distances between elements, derived from [LogbookPaddings].
abstract final class LogbookGaps {
  static const double tiny = LogbookPaddings.padTiny;
  static const double small = LogbookPaddings.padSmall;
  static const double medium = LogbookPaddings.padMedium;
  static const double large = LogbookPaddings.padLarge;
  static const double section = 10.0;
}

/// Central edge insets groupings for common UI containers.
abstract final class LogbookInsets {
  // Screen and page level
  static const screen = EdgeInsets.fromLTRB(
    LogbookPaddings.padScreen,
    LogbookPaddings.padSmall,
    LogbookPaddings.padScreen,
    LogbookPaddings.padScreenBottom,
  );
  static const screenModal = EdgeInsets.symmetric(
    horizontal: LogbookPaddings.padScreen,
    vertical: LogbookPaddings.padSmall,
  );
  static const screenHorizontal = EdgeInsets.symmetric(
    horizontal: LogbookPaddings.padScreen,
  );

  // Cards and containers
  static const card = EdgeInsets.all(LogbookPaddings.padMedium);
  static const cardTight = EdgeInsets.symmetric(
    horizontal: LogbookPaddings.padMedium,
    vertical: LogbookPaddings.padSmall,
  );
  static const cardCompact = EdgeInsets.all(LogbookPaddings.padSmall);

  // Collapsible sections & expansion tiles
  static const sectionHeader = EdgeInsets.symmetric(
    horizontal: LogbookPaddings.padMedium,
    vertical: LogbookPaddings.padTiny,
  );
  static const sectionBody = EdgeInsets.fromLTRB(
    LogbookPaddings.padMedium,
    0,
    LogbookPaddings.padMedium,
    LogbookPaddings.padMedium,
  );

  // Badges and inputs
  static const badge = EdgeInsets.symmetric(
    horizontal: LogbookPaddings.padSmall,
    vertical: LogbookPaddings.padTiny,
  );
  static const inputField = EdgeInsets.symmetric(
    horizontal: LogbookPaddings.padMedium,
    vertical: LogbookPaddings.padSmall,
  );
  static const dialog = EdgeInsets.fromLTRB(
    LogbookPaddings.padLarge,
    LogbookPaddings.padSmall,
    LogbookPaddings.padLarge,
    LogbookPaddings.padLarge,
  );
}
