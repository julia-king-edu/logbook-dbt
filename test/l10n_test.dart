import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/l10n/app_localizations.dart';
import 'package:logbook/l10n/app_localizations_de.dart';
import 'package:logbook/l10n/app_localizations_en.dart';

void main() {
  group('AppLocalizations lookup & fallback', () {
    test('resolves German for de locale', () {
      final l10n = AppLocalizations.lookupAppLocalizations(const Locale('de'));
      expect(l10n, isA<AppLocalizationsDe>());
      expect(l10n.navLog, 'Tagebuch');
      expect(l10n.distressLabel, 'Not / Elend');
    });

    test('resolves English for en locale', () {
      final l10n = AppLocalizations.lookupAppLocalizations(const Locale('en'));
      expect(l10n, isA<AppLocalizationsEn>());
      expect(l10n.navLog, 'Log');
      expect(l10n.distressLabel, 'Distress');
    });

    test('falls back to English when system locale is unsupported (e.g. French, Spanish)', () {
      final l10nFr = AppLocalizations.lookupAppLocalizations(const Locale('fr'));
      expect(l10nFr, isA<AppLocalizationsEn>());

      final l10nEs = AppLocalizations.lookupAppLocalizations(const Locale('es'));
      expect(l10nEs, isA<AppLocalizationsEn>());
    });

    test('delegate supports only en and de', () {
      const delegate = AppLocalizations.delegate;
      expect(delegate.isSupported(const Locale('de')), isTrue);
      expect(delegate.isSupported(const Locale('en')), isTrue);
      expect(delegate.isSupported(const Locale('fr')), isFalse);
    });

    test('English and German translations provide non-empty values for all keys', () {
      const en = AppLocalizationsEn();
      const de = AppLocalizationsDe();

      expect(en.appTitle, isNotEmpty);
      expect(de.appTitle, isNotEmpty);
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

      expect(en.tensionCurveHeader, 'TENSION CURVE');
      expect(de.tensionCurveHeader, 'SPANNUNGSKURVE');

      expect(en.languageSystem, 'System default');
      expect(de.languageSystem, 'Systemstandard');
    });
  });
}
