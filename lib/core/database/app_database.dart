import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

// ── 1. Inspection History Table ──────────────────────────────
class InspectionHistoryTable extends Table {
  @override
  String get tableName => 'inspection_history';

  TextColumn get id => text()();
  TextColumn get originalUrl => text()();
  TextColumn get activeUrl => text()();
  TextColumn get riskLevel => text()();
  DateTimeColumn get inspectedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// ── 2. Custom Rules Table ────────────────────────────────────
class CustomRulesTable extends Table {
  @override
  String get tableName => 'custom_rules';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get pattern => text()();
  BoolColumn get isRegex => boolean().withDefault(const Constant(false))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// ── 3. Domain Automations Table ──────────────────────────────
class DomainAutomationsTable extends Table {
  @override
  String get tableName => 'domain_automations';

  TextColumn get id => text()();
  TextColumn get domain => text()();
  TextColumn get action => text()(); // 'openTarget' | 'block'
  TextColumn get targetPackage => text().nullable()();
  TextColumn get targetLabel => text().nullable()();
  BoolColumn get autoOpen => boolean().withDefault(const Constant(false))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// ── 4. Cached Rulesets Table ─────────────────────────────────
class CachedRulesetsTable extends Table {
  @override
  String get tableName => 'cached_rulesets';

  TextColumn get key => text()(); // 'clearurls'
  TextColumn get jsonContent => text()();
  IntColumn get providerCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {key};
}

// ── 5. User Preferences Table ────────────────────────────────
class UserPreferencesTable extends Table {
  @override
  String get tableName => 'user_preferences';

  IntColumn get id => integer().withDefault(const Constant(1))();
  BoolColumn get applyClearUrls => boolean().withDefault(const Constant(true))();
  BoolColumn get unwrapWrappers => boolean().withDefault(const Constant(true))();
  BoolColumn get autoUnshortenShorteners =>
      boolean().withDefault(const Constant(false))();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();

  @override
  Set<Column> get primaryKey => {id};
}

// ── Database Class ───────────────────────────────────────────
@lazySingleton
@DriftDatabase(
  tables: [
    InspectionHistoryTable,
    CustomRulesTable,
    DomainAutomationsTable,
    CachedRulesetsTable,
    UserPreferencesTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Creates the database on [executor]; used by unit tests.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  // ── History Queries ──
  Future<List<InspectionHistoryTableData>> getHistory({int limit = 100}) {
    return (select(inspectionHistoryTable)
          ..orderBy([(t) => OrderingTerm.desc(t.inspectedAt)])
          ..limit(limit))
        .get();
  }

  Future<void> insertHistory(InspectionHistoryTableCompanion entry) async {
    await into(inspectionHistoryTable).insertOnConflictUpdate(entry);
  }

  Future<void> deleteHistoryById(String id) async {
    await (delete(inspectionHistoryTable)..where((t) => t.id.equals(id))).go();
  }

  Future<void> clearHistory() async {
    await delete(inspectionHistoryTable).go();
  }

  // ── Custom Rules Queries ──
  Future<List<CustomRulesTableData>> getCustomRules() {
    return (select(customRulesTable)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<void> upsertCustomRule(CustomRulesTableCompanion rule) async {
    await into(customRulesTable).insertOnConflictUpdate(rule);
  }

  Future<void> replaceAllCustomRules(
    List<CustomRulesTableCompanion> rules,
  ) async {
    await transaction(() async {
      await delete(customRulesTable).go();
      for (final rule in rules) {
        await into(customRulesTable).insert(rule);
      }
    });
  }

  Future<void> deleteCustomRule(String id) async {
    await (delete(customRulesTable)..where((t) => t.id.equals(id))).go();
  }

  // ── Domain Automations Queries ──
  Future<List<DomainAutomationsTableData>> getAutomations() {
    return (select(domainAutomationsTable)
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<void> upsertAutomation(DomainAutomationsTableCompanion item) async {
    await into(domainAutomationsTable).insertOnConflictUpdate(item);
  }

  Future<void> replaceAllAutomations(
    List<DomainAutomationsTableCompanion> items,
  ) async {
    await transaction(() async {
      await delete(domainAutomationsTable).go();
      for (final item in items) {
        await into(domainAutomationsTable).insert(item);
      }
    });
  }

  Future<void> deleteAutomation(String id) async {
    await (delete(domainAutomationsTable)..where((t) => t.id.equals(id))).go();
  }

  // ── Cached Rulesets Queries ──
  Future<CachedRulesetsTableData?> getCachedRuleset(String key) async {
    final rows = await (select(cachedRulesetsTable)
          ..where((t) => t.key.equals(key))
          ..limit(1))
        .get();
    return rows.isNotEmpty ? rows.first : null;
  }

  Future<void> upsertCachedRuleset(CachedRulesetsTableCompanion entry) async {
    await into(cachedRulesetsTable).insertOnConflictUpdate(entry);
  }

  Future<void> deleteCachedRuleset(String key) async {
    await (delete(cachedRulesetsTable)..where((t) => t.key.equals(key))).go();
  }

  // ── User Preferences Queries ──
  Future<UserPreferencesTableData> getPreferences() async {
    final list = await select(userPreferencesTable).get();
    if (list.isNotEmpty) return list.first;

    const defaults = UserPreferencesTableCompanion(
      id: Value(1),
      applyClearUrls: Value(true),
      unwrapWrappers: Value(true),
      autoUnshortenShorteners: Value(false),
      themeMode: Value('system'),
    );
    await into(userPreferencesTable).insert(defaults);
    return (await select(userPreferencesTable).get()).first;
  }

  Future<void> savePreferences(UserPreferencesTableCompanion prefs) async {
    await into(userPreferencesTable).insertOnConflictUpdate(prefs);
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'link_sentinel.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
