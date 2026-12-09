// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tension_dao.dart';

// ignore_for_file: type=lint
mixin _$TensionDaoMixin on DatabaseAccessor<LogbookDatabase> {
  $TensionLogsTable get tensionLogs => attachedDatabase.tensionLogs;
  $CrisisAnalysesTable get crisisAnalyses => attachedDatabase.crisisAnalyses;
  $DissociationEntriesTable get dissociationEntries =>
      attachedDatabase.dissociationEntries;
  TensionDaoManager get managers => TensionDaoManager(this);
}

class TensionDaoManager {
  final _$TensionDaoMixin _db;
  TensionDaoManager(this._db);
  $$TensionLogsTableTableManager get tensionLogs =>
      $$TensionLogsTableTableManager(_db.attachedDatabase, _db.tensionLogs);
  $$CrisisAnalysesTableTableManager get crisisAnalyses =>
      $$CrisisAnalysesTableTableManager(
        _db.attachedDatabase,
        _db.crisisAnalyses,
      );
  $$DissociationEntriesTableTableManager get dissociationEntries =>
      $$DissociationEntriesTableTableManager(
        _db.attachedDatabase,
        _db.dissociationEntries,
      );
}
