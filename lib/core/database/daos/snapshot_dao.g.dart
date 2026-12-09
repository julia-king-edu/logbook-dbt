// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_dao.dart';

// ignore_for_file: type=lint
mixin _$SnapshotDaoMixin on DatabaseAccessor<LogbookDatabase> {
  $LogbookSettingsTable get logbookSettings => attachedDatabase.logbookSettings;
  $CrisisAnalysesTable get crisisAnalyses => attachedDatabase.crisisAnalyses;
  $WeeklyReviewsTable get weeklyReviews => attachedDatabase.weeklyReviews;
  $DailyLogsTable get dailyLogs => attachedDatabase.dailyLogs;
  $TensionLogsTable get tensionLogs => attachedDatabase.tensionLogs;
  $DissociationEntriesTable get dissociationEntries =>
      attachedDatabase.dissociationEntries;
  SnapshotDaoManager get managers => SnapshotDaoManager(this);
}

class SnapshotDaoManager {
  final _$SnapshotDaoMixin _db;
  SnapshotDaoManager(this._db);
  $$LogbookSettingsTableTableManager get logbookSettings =>
      $$LogbookSettingsTableTableManager(
        _db.attachedDatabase,
        _db.logbookSettings,
      );
  $$CrisisAnalysesTableTableManager get crisisAnalyses =>
      $$CrisisAnalysesTableTableManager(
        _db.attachedDatabase,
        _db.crisisAnalyses,
      );
  $$WeeklyReviewsTableTableManager get weeklyReviews =>
      $$WeeklyReviewsTableTableManager(_db.attachedDatabase, _db.weeklyReviews);
  $$DailyLogsTableTableManager get dailyLogs =>
      $$DailyLogsTableTableManager(_db.attachedDatabase, _db.dailyLogs);
  $$TensionLogsTableTableManager get tensionLogs =>
      $$TensionLogsTableTableManager(_db.attachedDatabase, _db.tensionLogs);
  $$DissociationEntriesTableTableManager get dissociationEntries =>
      $$DissociationEntriesTableTableManager(
        _db.attachedDatabase,
        _db.dissociationEntries,
      );
}
