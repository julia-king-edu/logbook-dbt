// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_log_dao.dart';

// ignore_for_file: type=lint
mixin _$DailyLogDaoMixin on DatabaseAccessor<LogbookDatabase> {
  $DailyLogsTable get dailyLogs => attachedDatabase.dailyLogs;
  $WeeklyReviewsTable get weeklyReviews => attachedDatabase.weeklyReviews;
  DailyLogDaoManager get managers => DailyLogDaoManager(this);
}

class DailyLogDaoManager {
  final _$DailyLogDaoMixin _db;
  DailyLogDaoManager(this._db);
  $$DailyLogsTableTableManager get dailyLogs =>
      $$DailyLogsTableTableManager(_db.attachedDatabase, _db.dailyLogs);
  $$WeeklyReviewsTableTableManager get weeklyReviews =>
      $$WeeklyReviewsTableTableManager(_db.attachedDatabase, _db.weeklyReviews);
}
