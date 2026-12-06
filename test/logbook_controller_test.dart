import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbook/core/database/logbook_database.dart';
import 'package:logbook/features/home/logbook_controller.dart';

void main() {
  group('LogbookController', () {
    late LogbookDatabase database;
    late LogbookController controller;

    setUp(() {
      database = LogbookDatabase(NativeDatabase.memory());
      controller = LogbookController(database: database);
    });

    tearDown(() async {
      controller.dispose();
      await database.close();
    });

    test('loadConfig clears loading state and respects defaultTab', () async {
      final initial = await database.loadConfig();
      initial.defaultTab = 'review';
      await database.saveConfig(initial);

      await controller.loadConfig();

      expect(controller.isLoading, isFalse);
      expect(controller.selectedTab, 3);
    });

    test('selectTab switches tab or increments tabReselectSignal on reselect', () {
      var signals = 0;
      controller.tabReselectSignal.addListener(() => signals++);

      controller.selectTab(2);
      expect(controller.selectedTab, 2);
      expect(signals, 0);

      controller.selectTab(2);
      expect(controller.selectedTab, 2);
      expect(signals, 1);
    });

    test('addTrackedItem rejects duplicates and restores archived items', () async {
      await controller.loadConfig();

      final added = await controller.addTrackedItem(
        behavior: true,
        rawName: 'Impulskauf',
        allowPartial: true,
      );
      expect(added, isTrue);
      expect(controller.config.targetBehaviors, contains('Impulskauf'));
      expect(controller.config.partialActionBehaviors, contains('Impulskauf'));

      final duplicate = await controller.addTrackedItem(
        behavior: true,
        rawName: 'impulskauf',
        allowPartial: false,
      );
      expect(duplicate, isFalse);

      controller.config.targetBehaviors.remove('Impulskauf');
      controller.config.archivedTargetBehaviors.add('Impulskauf');

      final restored = await controller.addTrackedItem(
        behavior: true,
        rawName: 'impulskauf',
        allowPartial: false,
      );
      expect(restored, isTrue);
      expect(controller.config.targetBehaviors, contains('Impulskauf'));
      expect(
        controller.config.archivedTargetBehaviors,
        isNot(contains('Impulskauf')),
      );
      expect(
        controller.config.partialActionBehaviors,
        isNot(contains('Impulskauf')),
      );
    });
  });
}
