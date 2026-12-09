import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/features/shared/day_selector.dart';
import 'package:logbook/l10n/app_localizations.dart';
import 'package:logbook/l10n/app_localizations_de.dart';
import 'package:logbook/l10n/app_localizations_en.dart';
import 'package:logbook/l10n/app_localizations_extras.dart';

void main() {
  group('AppLocalizations lookup & fallback', () {
    test('resolves German for de locale', () {
      final l10n = lookupAppLocalizations(const Locale('de'));
      expect(l10n, isA<AppLocalizationsDe>());
      expect(l10n.navLog, 'Protokoll');
      expect(l10n.distressLabel, 'Not / Elend');
    });

    test('resolves English for en locale', () {
      final l10n = lookupAppLocalizations(const Locale('en'));
      expect(l10n, isA<AppLocalizationsEn>());
      expect(l10n.navLog, 'Log');
      expect(l10n.distressLabel, 'Distress');
    });

    test('unsupported locale throws in direct lookup and is rejected by delegate', () {
      expect(
        () => lookupAppLocalizations(const Locale('fr')),
        throwsFlutterError,
      );
      expect(
        () => lookupAppLocalizations(const Locale('es')),
        throwsFlutterError,
      );
    });

    test('delegate supports only en and de', () {
      const delegate = AppLocalizations.delegate;
      expect(delegate.isSupported(const Locale('de')), isTrue);
      expect(delegate.isSupported(const Locale('en')), isTrue);
      expect(delegate.isSupported(const Locale('fr')), isFalse);
    });

    test('English and German translations provide non-empty values for all keys', () {
      final en = AppLocalizationsEn();
      final de = AppLocalizationsDe();

      expect(en.navLog, isNotEmpty);
      expect(de.navLog, isNotEmpty);
      expect(en.navCurve, isNotEmpty);
      expect(de.navCurve, isNotEmpty);
      expect(en.navReview, isNotEmpty);
      expect(de.navReview, isNotEmpty);
      expect(en.navSetup, isNotEmpty);
      expect(de.navSetup, isNotEmpty);

      // Single language on core metrics - not dual language
      expect(en.distressLabel, 'Distress');
      expect(de.distressLabel, 'Not / Elend');
      expect(en.distressScale, isNot(contains('Not / Elend')));
      expect(de.distressScale, isNot(contains('Distress')));

      expect(en.selfCompassionLabel, 'Self-compassion');
      expect(de.selfCompassionLabel, 'Selbstmitgefühl');

      expect(en.dissociationLabel, 'Dissociative symptoms');
      expect(de.dissociationLabel, 'Dissoziative Symptome');

      expect(en.pdfTensionCurveTitle, 'Tension Curve');
      expect(de.pdfTensionCurveTitle, 'Spannungskurve');

      expect(en.languageSystem, 'System default');
      expect(de.languageSystem, 'Systemstandard');
    });

    test('formatShortDate omits yy for currentYear and shows yy otherwise', () {
      final en = AppLocalizationsEn();
      final de = AppLocalizationsDe();
      final date = DateTime(2026, 12, 6);
      final pastDate = DateTime(2025, 12, 6);

      expect(en.formatShortDate(date, currentYear: 2026), 'Sun, 06.12');
      expect(de.formatShortDate(date, currentYear: 2026), 'So, 06.12');
      expect(en.formatShortDate(pastDate, currentYear: 2026), 'Sat, 06.12.25');
      expect(de.formatShortDate(pastDate, currentYear: 2026), 'Sa, 06.12.25');
    });

    test('formatWeekRangeLabel omits yy on end date when sunday is in currentYear', () {
      expect(
        formatWeekRangeLabel(DateTime(2026, 12, 7), currentYear: 2026),
        '07.12 - 13.12',
      );
      expect(
        formatWeekRangeLabel(DateTime(2026, 11, 30), currentYear: 2026),
        '30.11 - 06.12',
      );
      expect(
        formatWeekRangeLabel(DateTime(2025, 12, 29), currentYear: 2026),
        '29.12.25 - 04.01',
      );
      expect(
        formatWeekRangeLabel(DateTime(2025, 12, 8), currentYear: 2026),
        '08.12 - 14.12.25',
      );
      expect(
        formatWeekRangeLabel(DateTime(2026, 12, 28), currentYear: 2026),
        '28.12.26 - 03.01.27',
      );
    });
  });
}
