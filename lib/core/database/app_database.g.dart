// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $InspectionHistoryTableTable extends InspectionHistoryTable
    with TableInfo<$InspectionHistoryTableTable, InspectionHistoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InspectionHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalUrlMeta = const VerificationMeta(
    'originalUrl',
  );
  @override
  late final GeneratedColumn<String> originalUrl = GeneratedColumn<String>(
    'original_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeUrlMeta = const VerificationMeta(
    'activeUrl',
  );
  @override
  late final GeneratedColumn<String> activeUrl = GeneratedColumn<String>(
    'active_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _riskLevelMeta = const VerificationMeta(
    'riskLevel',
  );
  @override
  late final GeneratedColumn<String> riskLevel = GeneratedColumn<String>(
    'risk_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inspectedAtMeta = const VerificationMeta(
    'inspectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> inspectedAt = GeneratedColumn<DateTime>(
    'inspected_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    originalUrl,
    activeUrl,
    riskLevel,
    inspectedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inspection_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<InspectionHistoryTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('original_url')) {
      context.handle(
        _originalUrlMeta,
        originalUrl.isAcceptableOrUnknown(
          data['original_url']!,
          _originalUrlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalUrlMeta);
    }
    if (data.containsKey('active_url')) {
      context.handle(
        _activeUrlMeta,
        activeUrl.isAcceptableOrUnknown(data['active_url']!, _activeUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_activeUrlMeta);
    }
    if (data.containsKey('risk_level')) {
      context.handle(
        _riskLevelMeta,
        riskLevel.isAcceptableOrUnknown(data['risk_level']!, _riskLevelMeta),
      );
    } else if (isInserting) {
      context.missing(_riskLevelMeta);
    }
    if (data.containsKey('inspected_at')) {
      context.handle(
        _inspectedAtMeta,
        inspectedAt.isAcceptableOrUnknown(
          data['inspected_at']!,
          _inspectedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_inspectedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InspectionHistoryTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InspectionHistoryTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      originalUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_url'],
      )!,
      activeUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}active_url'],
      )!,
      riskLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}risk_level'],
      )!,
      inspectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}inspected_at'],
      )!,
    );
  }

  @override
  $InspectionHistoryTableTable createAlias(String alias) {
    return $InspectionHistoryTableTable(attachedDatabase, alias);
  }
}

class InspectionHistoryTableData extends DataClass
    implements Insertable<InspectionHistoryTableData> {
  final String id;
  final String originalUrl;
  final String activeUrl;
  final String riskLevel;
  final DateTime inspectedAt;
  const InspectionHistoryTableData({
    required this.id,
    required this.originalUrl,
    required this.activeUrl,
    required this.riskLevel,
    required this.inspectedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['original_url'] = Variable<String>(originalUrl);
    map['active_url'] = Variable<String>(activeUrl);
    map['risk_level'] = Variable<String>(riskLevel);
    map['inspected_at'] = Variable<DateTime>(inspectedAt);
    return map;
  }

  InspectionHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return InspectionHistoryTableCompanion(
      id: Value(id),
      originalUrl: Value(originalUrl),
      activeUrl: Value(activeUrl),
      riskLevel: Value(riskLevel),
      inspectedAt: Value(inspectedAt),
    );
  }

  factory InspectionHistoryTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InspectionHistoryTableData(
      id: serializer.fromJson<String>(json['id']),
      originalUrl: serializer.fromJson<String>(json['originalUrl']),
      activeUrl: serializer.fromJson<String>(json['activeUrl']),
      riskLevel: serializer.fromJson<String>(json['riskLevel']),
      inspectedAt: serializer.fromJson<DateTime>(json['inspectedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'originalUrl': serializer.toJson<String>(originalUrl),
      'activeUrl': serializer.toJson<String>(activeUrl),
      'riskLevel': serializer.toJson<String>(riskLevel),
      'inspectedAt': serializer.toJson<DateTime>(inspectedAt),
    };
  }

  InspectionHistoryTableData copyWith({
    String? id,
    String? originalUrl,
    String? activeUrl,
    String? riskLevel,
    DateTime? inspectedAt,
  }) => InspectionHistoryTableData(
    id: id ?? this.id,
    originalUrl: originalUrl ?? this.originalUrl,
    activeUrl: activeUrl ?? this.activeUrl,
    riskLevel: riskLevel ?? this.riskLevel,
    inspectedAt: inspectedAt ?? this.inspectedAt,
  );
  InspectionHistoryTableData copyWithCompanion(
    InspectionHistoryTableCompanion data,
  ) {
    return InspectionHistoryTableData(
      id: data.id.present ? data.id.value : this.id,
      originalUrl: data.originalUrl.present
          ? data.originalUrl.value
          : this.originalUrl,
      activeUrl: data.activeUrl.present ? data.activeUrl.value : this.activeUrl,
      riskLevel: data.riskLevel.present ? data.riskLevel.value : this.riskLevel,
      inspectedAt: data.inspectedAt.present
          ? data.inspectedAt.value
          : this.inspectedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InspectionHistoryTableData(')
          ..write('id: $id, ')
          ..write('originalUrl: $originalUrl, ')
          ..write('activeUrl: $activeUrl, ')
          ..write('riskLevel: $riskLevel, ')
          ..write('inspectedAt: $inspectedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, originalUrl, activeUrl, riskLevel, inspectedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InspectionHistoryTableData &&
          other.id == this.id &&
          other.originalUrl == this.originalUrl &&
          other.activeUrl == this.activeUrl &&
          other.riskLevel == this.riskLevel &&
          other.inspectedAt == this.inspectedAt);
}

class InspectionHistoryTableCompanion
    extends UpdateCompanion<InspectionHistoryTableData> {
  final Value<String> id;
  final Value<String> originalUrl;
  final Value<String> activeUrl;
  final Value<String> riskLevel;
  final Value<DateTime> inspectedAt;
  final Value<int> rowid;
  const InspectionHistoryTableCompanion({
    this.id = const Value.absent(),
    this.originalUrl = const Value.absent(),
    this.activeUrl = const Value.absent(),
    this.riskLevel = const Value.absent(),
    this.inspectedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InspectionHistoryTableCompanion.insert({
    required String id,
    required String originalUrl,
    required String activeUrl,
    required String riskLevel,
    required DateTime inspectedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       originalUrl = Value(originalUrl),
       activeUrl = Value(activeUrl),
       riskLevel = Value(riskLevel),
       inspectedAt = Value(inspectedAt);
  static Insertable<InspectionHistoryTableData> custom({
    Expression<String>? id,
    Expression<String>? originalUrl,
    Expression<String>? activeUrl,
    Expression<String>? riskLevel,
    Expression<DateTime>? inspectedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (originalUrl != null) 'original_url': originalUrl,
      if (activeUrl != null) 'active_url': activeUrl,
      if (riskLevel != null) 'risk_level': riskLevel,
      if (inspectedAt != null) 'inspected_at': inspectedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InspectionHistoryTableCompanion copyWith({
    Value<String>? id,
    Value<String>? originalUrl,
    Value<String>? activeUrl,
    Value<String>? riskLevel,
    Value<DateTime>? inspectedAt,
    Value<int>? rowid,
  }) {
    return InspectionHistoryTableCompanion(
      id: id ?? this.id,
      originalUrl: originalUrl ?? this.originalUrl,
      activeUrl: activeUrl ?? this.activeUrl,
      riskLevel: riskLevel ?? this.riskLevel,
      inspectedAt: inspectedAt ?? this.inspectedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (originalUrl.present) {
      map['original_url'] = Variable<String>(originalUrl.value);
    }
    if (activeUrl.present) {
      map['active_url'] = Variable<String>(activeUrl.value);
    }
    if (riskLevel.present) {
      map['risk_level'] = Variable<String>(riskLevel.value);
    }
    if (inspectedAt.present) {
      map['inspected_at'] = Variable<DateTime>(inspectedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InspectionHistoryTableCompanion(')
          ..write('id: $id, ')
          ..write('originalUrl: $originalUrl, ')
          ..write('activeUrl: $activeUrl, ')
          ..write('riskLevel: $riskLevel, ')
          ..write('inspectedAt: $inspectedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CustomRulesTableTable extends CustomRulesTable
    with TableInfo<$CustomRulesTableTable, CustomRulesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomRulesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patternMeta = const VerificationMeta(
    'pattern',
  );
  @override
  late final GeneratedColumn<String> pattern = GeneratedColumn<String>(
    'pattern',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isRegexMeta = const VerificationMeta(
    'isRegex',
  );
  @override
  late final GeneratedColumn<bool> isRegex = GeneratedColumn<bool>(
    'is_regex',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_regex" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    pattern,
    isRegex,
    enabled,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_rules';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomRulesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('pattern')) {
      context.handle(
        _patternMeta,
        pattern.isAcceptableOrUnknown(data['pattern']!, _patternMeta),
      );
    } else if (isInserting) {
      context.missing(_patternMeta);
    }
    if (data.containsKey('is_regex')) {
      context.handle(
        _isRegexMeta,
        isRegex.isAcceptableOrUnknown(data['is_regex']!, _isRegexMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomRulesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomRulesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      pattern: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pattern'],
      )!,
      isRegex: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_regex'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CustomRulesTableTable createAlias(String alias) {
    return $CustomRulesTableTable(attachedDatabase, alias);
  }
}

class CustomRulesTableData extends DataClass
    implements Insertable<CustomRulesTableData> {
  final String id;
  final String name;
  final String pattern;
  final bool isRegex;
  final bool enabled;
  final DateTime createdAt;
  const CustomRulesTableData({
    required this.id,
    required this.name,
    required this.pattern,
    required this.isRegex,
    required this.enabled,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['pattern'] = Variable<String>(pattern);
    map['is_regex'] = Variable<bool>(isRegex);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CustomRulesTableCompanion toCompanion(bool nullToAbsent) {
    return CustomRulesTableCompanion(
      id: Value(id),
      name: Value(name),
      pattern: Value(pattern),
      isRegex: Value(isRegex),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
    );
  }

  factory CustomRulesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomRulesTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      pattern: serializer.fromJson<String>(json['pattern']),
      isRegex: serializer.fromJson<bool>(json['isRegex']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'pattern': serializer.toJson<String>(pattern),
      'isRegex': serializer.toJson<bool>(isRegex),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CustomRulesTableData copyWith({
    String? id,
    String? name,
    String? pattern,
    bool? isRegex,
    bool? enabled,
    DateTime? createdAt,
  }) => CustomRulesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    pattern: pattern ?? this.pattern,
    isRegex: isRegex ?? this.isRegex,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
  );
  CustomRulesTableData copyWithCompanion(CustomRulesTableCompanion data) {
    return CustomRulesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      pattern: data.pattern.present ? data.pattern.value : this.pattern,
      isRegex: data.isRegex.present ? data.isRegex.value : this.isRegex,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomRulesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('pattern: $pattern, ')
          ..write('isRegex: $isRegex, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, pattern, isRegex, enabled, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomRulesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.pattern == this.pattern &&
          other.isRegex == this.isRegex &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt);
}

class CustomRulesTableCompanion extends UpdateCompanion<CustomRulesTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> pattern;
  final Value<bool> isRegex;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CustomRulesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.pattern = const Value.absent(),
    this.isRegex = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomRulesTableCompanion.insert({
    required String id,
    required String name,
    required String pattern,
    this.isRegex = const Value.absent(),
    this.enabled = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       pattern = Value(pattern),
       createdAt = Value(createdAt);
  static Insertable<CustomRulesTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? pattern,
    Expression<bool>? isRegex,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (pattern != null) 'pattern': pattern,
      if (isRegex != null) 'is_regex': isRegex,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomRulesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? pattern,
    Value<bool>? isRegex,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return CustomRulesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      pattern: pattern ?? this.pattern,
      isRegex: isRegex ?? this.isRegex,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (pattern.present) {
      map['pattern'] = Variable<String>(pattern.value);
    }
    if (isRegex.present) {
      map['is_regex'] = Variable<bool>(isRegex.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomRulesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('pattern: $pattern, ')
          ..write('isRegex: $isRegex, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DomainAutomationsTableTable extends DomainAutomationsTable
    with TableInfo<$DomainAutomationsTableTable, DomainAutomationsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DomainAutomationsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _domainMeta = const VerificationMeta('domain');
  @override
  late final GeneratedColumn<String> domain = GeneratedColumn<String>(
    'domain',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetPackageMeta = const VerificationMeta(
    'targetPackage',
  );
  @override
  late final GeneratedColumn<String> targetPackage = GeneratedColumn<String>(
    'target_package',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _targetLabelMeta = const VerificationMeta(
    'targetLabel',
  );
  @override
  late final GeneratedColumn<String> targetLabel = GeneratedColumn<String>(
    'target_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoOpenMeta = const VerificationMeta(
    'autoOpen',
  );
  @override
  late final GeneratedColumn<bool> autoOpen = GeneratedColumn<bool>(
    'auto_open',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_open" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    domain,
    action,
    targetPackage,
    targetLabel,
    autoOpen,
    enabled,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'domain_automations';
  @override
  VerificationContext validateIntegrity(
    Insertable<DomainAutomationsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('domain')) {
      context.handle(
        _domainMeta,
        domain.isAcceptableOrUnknown(data['domain']!, _domainMeta),
      );
    } else if (isInserting) {
      context.missing(_domainMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('target_package')) {
      context.handle(
        _targetPackageMeta,
        targetPackage.isAcceptableOrUnknown(
          data['target_package']!,
          _targetPackageMeta,
        ),
      );
    }
    if (data.containsKey('target_label')) {
      context.handle(
        _targetLabelMeta,
        targetLabel.isAcceptableOrUnknown(
          data['target_label']!,
          _targetLabelMeta,
        ),
      );
    }
    if (data.containsKey('auto_open')) {
      context.handle(
        _autoOpenMeta,
        autoOpen.isAcceptableOrUnknown(data['auto_open']!, _autoOpenMeta),
      );
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DomainAutomationsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DomainAutomationsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      domain: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}domain'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      targetPackage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_package'],
      ),
      targetLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_label'],
      ),
      autoOpen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_open'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $DomainAutomationsTableTable createAlias(String alias) {
    return $DomainAutomationsTableTable(attachedDatabase, alias);
  }
}

class DomainAutomationsTableData extends DataClass
    implements Insertable<DomainAutomationsTableData> {
  final String id;
  final String domain;
  final String action;
  final String? targetPackage;
  final String? targetLabel;
  final bool autoOpen;
  final bool enabled;
  final DateTime createdAt;
  const DomainAutomationsTableData({
    required this.id,
    required this.domain,
    required this.action,
    this.targetPackage,
    this.targetLabel,
    required this.autoOpen,
    required this.enabled,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['domain'] = Variable<String>(domain);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || targetPackage != null) {
      map['target_package'] = Variable<String>(targetPackage);
    }
    if (!nullToAbsent || targetLabel != null) {
      map['target_label'] = Variable<String>(targetLabel);
    }
    map['auto_open'] = Variable<bool>(autoOpen);
    map['enabled'] = Variable<bool>(enabled);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  DomainAutomationsTableCompanion toCompanion(bool nullToAbsent) {
    return DomainAutomationsTableCompanion(
      id: Value(id),
      domain: Value(domain),
      action: Value(action),
      targetPackage: targetPackage == null && nullToAbsent
          ? const Value.absent()
          : Value(targetPackage),
      targetLabel: targetLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(targetLabel),
      autoOpen: Value(autoOpen),
      enabled: Value(enabled),
      createdAt: Value(createdAt),
    );
  }

  factory DomainAutomationsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DomainAutomationsTableData(
      id: serializer.fromJson<String>(json['id']),
      domain: serializer.fromJson<String>(json['domain']),
      action: serializer.fromJson<String>(json['action']),
      targetPackage: serializer.fromJson<String?>(json['targetPackage']),
      targetLabel: serializer.fromJson<String?>(json['targetLabel']),
      autoOpen: serializer.fromJson<bool>(json['autoOpen']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'domain': serializer.toJson<String>(domain),
      'action': serializer.toJson<String>(action),
      'targetPackage': serializer.toJson<String?>(targetPackage),
      'targetLabel': serializer.toJson<String?>(targetLabel),
      'autoOpen': serializer.toJson<bool>(autoOpen),
      'enabled': serializer.toJson<bool>(enabled),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  DomainAutomationsTableData copyWith({
    String? id,
    String? domain,
    String? action,
    Value<String?> targetPackage = const Value.absent(),
    Value<String?> targetLabel = const Value.absent(),
    bool? autoOpen,
    bool? enabled,
    DateTime? createdAt,
  }) => DomainAutomationsTableData(
    id: id ?? this.id,
    domain: domain ?? this.domain,
    action: action ?? this.action,
    targetPackage: targetPackage.present
        ? targetPackage.value
        : this.targetPackage,
    targetLabel: targetLabel.present ? targetLabel.value : this.targetLabel,
    autoOpen: autoOpen ?? this.autoOpen,
    enabled: enabled ?? this.enabled,
    createdAt: createdAt ?? this.createdAt,
  );
  DomainAutomationsTableData copyWithCompanion(
    DomainAutomationsTableCompanion data,
  ) {
    return DomainAutomationsTableData(
      id: data.id.present ? data.id.value : this.id,
      domain: data.domain.present ? data.domain.value : this.domain,
      action: data.action.present ? data.action.value : this.action,
      targetPackage: data.targetPackage.present
          ? data.targetPackage.value
          : this.targetPackage,
      targetLabel: data.targetLabel.present
          ? data.targetLabel.value
          : this.targetLabel,
      autoOpen: data.autoOpen.present ? data.autoOpen.value : this.autoOpen,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DomainAutomationsTableData(')
          ..write('id: $id, ')
          ..write('domain: $domain, ')
          ..write('action: $action, ')
          ..write('targetPackage: $targetPackage, ')
          ..write('targetLabel: $targetLabel, ')
          ..write('autoOpen: $autoOpen, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    domain,
    action,
    targetPackage,
    targetLabel,
    autoOpen,
    enabled,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DomainAutomationsTableData &&
          other.id == this.id &&
          other.domain == this.domain &&
          other.action == this.action &&
          other.targetPackage == this.targetPackage &&
          other.targetLabel == this.targetLabel &&
          other.autoOpen == this.autoOpen &&
          other.enabled == this.enabled &&
          other.createdAt == this.createdAt);
}

class DomainAutomationsTableCompanion
    extends UpdateCompanion<DomainAutomationsTableData> {
  final Value<String> id;
  final Value<String> domain;
  final Value<String> action;
  final Value<String?> targetPackage;
  final Value<String?> targetLabel;
  final Value<bool> autoOpen;
  final Value<bool> enabled;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const DomainAutomationsTableCompanion({
    this.id = const Value.absent(),
    this.domain = const Value.absent(),
    this.action = const Value.absent(),
    this.targetPackage = const Value.absent(),
    this.targetLabel = const Value.absent(),
    this.autoOpen = const Value.absent(),
    this.enabled = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DomainAutomationsTableCompanion.insert({
    required String id,
    required String domain,
    required String action,
    this.targetPackage = const Value.absent(),
    this.targetLabel = const Value.absent(),
    this.autoOpen = const Value.absent(),
    this.enabled = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       domain = Value(domain),
       action = Value(action),
       createdAt = Value(createdAt);
  static Insertable<DomainAutomationsTableData> custom({
    Expression<String>? id,
    Expression<String>? domain,
    Expression<String>? action,
    Expression<String>? targetPackage,
    Expression<String>? targetLabel,
    Expression<bool>? autoOpen,
    Expression<bool>? enabled,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (domain != null) 'domain': domain,
      if (action != null) 'action': action,
      if (targetPackage != null) 'target_package': targetPackage,
      if (targetLabel != null) 'target_label': targetLabel,
      if (autoOpen != null) 'auto_open': autoOpen,
      if (enabled != null) 'enabled': enabled,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DomainAutomationsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? domain,
    Value<String>? action,
    Value<String?>? targetPackage,
    Value<String?>? targetLabel,
    Value<bool>? autoOpen,
    Value<bool>? enabled,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return DomainAutomationsTableCompanion(
      id: id ?? this.id,
      domain: domain ?? this.domain,
      action: action ?? this.action,
      targetPackage: targetPackage ?? this.targetPackage,
      targetLabel: targetLabel ?? this.targetLabel,
      autoOpen: autoOpen ?? this.autoOpen,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (domain.present) {
      map['domain'] = Variable<String>(domain.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (targetPackage.present) {
      map['target_package'] = Variable<String>(targetPackage.value);
    }
    if (targetLabel.present) {
      map['target_label'] = Variable<String>(targetLabel.value);
    }
    if (autoOpen.present) {
      map['auto_open'] = Variable<bool>(autoOpen.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DomainAutomationsTableCompanion(')
          ..write('id: $id, ')
          ..write('domain: $domain, ')
          ..write('action: $action, ')
          ..write('targetPackage: $targetPackage, ')
          ..write('targetLabel: $targetLabel, ')
          ..write('autoOpen: $autoOpen, ')
          ..write('enabled: $enabled, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedRulesetsTableTable extends CachedRulesetsTable
    with TableInfo<$CachedRulesetsTableTable, CachedRulesetsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedRulesetsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonContentMeta = const VerificationMeta(
    'jsonContent',
  );
  @override
  late final GeneratedColumn<String> jsonContent = GeneratedColumn<String>(
    'json_content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _providerCountMeta = const VerificationMeta(
    'providerCount',
  );
  @override
  late final GeneratedColumn<int> providerCount = GeneratedColumn<int>(
    'provider_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    key,
    jsonContent,
    providerCount,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_rulesets';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedRulesetsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('json_content')) {
      context.handle(
        _jsonContentMeta,
        jsonContent.isAcceptableOrUnknown(
          data['json_content']!,
          _jsonContentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_jsonContentMeta);
    }
    if (data.containsKey('provider_count')) {
      context.handle(
        _providerCountMeta,
        providerCount.isAcceptableOrUnknown(
          data['provider_count']!,
          _providerCountMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  CachedRulesetsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedRulesetsTableData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      jsonContent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json_content'],
      )!,
      providerCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}provider_count'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CachedRulesetsTableTable createAlias(String alias) {
    return $CachedRulesetsTableTable(attachedDatabase, alias);
  }
}

class CachedRulesetsTableData extends DataClass
    implements Insertable<CachedRulesetsTableData> {
  final String key;
  final String jsonContent;
  final int providerCount;
  final DateTime updatedAt;
  const CachedRulesetsTableData({
    required this.key,
    required this.jsonContent,
    required this.providerCount,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['json_content'] = Variable<String>(jsonContent);
    map['provider_count'] = Variable<int>(providerCount);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CachedRulesetsTableCompanion toCompanion(bool nullToAbsent) {
    return CachedRulesetsTableCompanion(
      key: Value(key),
      jsonContent: Value(jsonContent),
      providerCount: Value(providerCount),
      updatedAt: Value(updatedAt),
    );
  }

  factory CachedRulesetsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedRulesetsTableData(
      key: serializer.fromJson<String>(json['key']),
      jsonContent: serializer.fromJson<String>(json['jsonContent']),
      providerCount: serializer.fromJson<int>(json['providerCount']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'jsonContent': serializer.toJson<String>(jsonContent),
      'providerCount': serializer.toJson<int>(providerCount),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CachedRulesetsTableData copyWith({
    String? key,
    String? jsonContent,
    int? providerCount,
    DateTime? updatedAt,
  }) => CachedRulesetsTableData(
    key: key ?? this.key,
    jsonContent: jsonContent ?? this.jsonContent,
    providerCount: providerCount ?? this.providerCount,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CachedRulesetsTableData copyWithCompanion(CachedRulesetsTableCompanion data) {
    return CachedRulesetsTableData(
      key: data.key.present ? data.key.value : this.key,
      jsonContent: data.jsonContent.present
          ? data.jsonContent.value
          : this.jsonContent,
      providerCount: data.providerCount.present
          ? data.providerCount.value
          : this.providerCount,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedRulesetsTableData(')
          ..write('key: $key, ')
          ..write('jsonContent: $jsonContent, ')
          ..write('providerCount: $providerCount, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, jsonContent, providerCount, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedRulesetsTableData &&
          other.key == this.key &&
          other.jsonContent == this.jsonContent &&
          other.providerCount == this.providerCount &&
          other.updatedAt == this.updatedAt);
}

class CachedRulesetsTableCompanion
    extends UpdateCompanion<CachedRulesetsTableData> {
  final Value<String> key;
  final Value<String> jsonContent;
  final Value<int> providerCount;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CachedRulesetsTableCompanion({
    this.key = const Value.absent(),
    this.jsonContent = const Value.absent(),
    this.providerCount = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedRulesetsTableCompanion.insert({
    required String key,
    required String jsonContent,
    this.providerCount = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       jsonContent = Value(jsonContent),
       updatedAt = Value(updatedAt);
  static Insertable<CachedRulesetsTableData> custom({
    Expression<String>? key,
    Expression<String>? jsonContent,
    Expression<int>? providerCount,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (jsonContent != null) 'json_content': jsonContent,
      if (providerCount != null) 'provider_count': providerCount,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedRulesetsTableCompanion copyWith({
    Value<String>? key,
    Value<String>? jsonContent,
    Value<int>? providerCount,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CachedRulesetsTableCompanion(
      key: key ?? this.key,
      jsonContent: jsonContent ?? this.jsonContent,
      providerCount: providerCount ?? this.providerCount,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (jsonContent.present) {
      map['json_content'] = Variable<String>(jsonContent.value);
    }
    if (providerCount.present) {
      map['provider_count'] = Variable<int>(providerCount.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedRulesetsTableCompanion(')
          ..write('key: $key, ')
          ..write('jsonContent: $jsonContent, ')
          ..write('providerCount: $providerCount, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserPreferencesTableTable extends UserPreferencesTable
    with TableInfo<$UserPreferencesTableTable, UserPreferencesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserPreferencesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _applyClearUrlsMeta = const VerificationMeta(
    'applyClearUrls',
  );
  @override
  late final GeneratedColumn<bool> applyClearUrls = GeneratedColumn<bool>(
    'apply_clear_urls',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("apply_clear_urls" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _unwrapWrappersMeta = const VerificationMeta(
    'unwrapWrappers',
  );
  @override
  late final GeneratedColumn<bool> unwrapWrappers = GeneratedColumn<bool>(
    'unwrap_wrappers',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("unwrap_wrappers" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _autoUnshortenShortenersMeta =
      const VerificationMeta('autoUnshortenShorteners');
  @override
  late final GeneratedColumn<bool> autoUnshortenShorteners =
      GeneratedColumn<bool>(
        'auto_unshorten_shorteners',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("auto_unshorten_shorteners" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    applyClearUrls,
    unwrapWrappers,
    autoUnshortenShorteners,
    themeMode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserPreferencesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('apply_clear_urls')) {
      context.handle(
        _applyClearUrlsMeta,
        applyClearUrls.isAcceptableOrUnknown(
          data['apply_clear_urls']!,
          _applyClearUrlsMeta,
        ),
      );
    }
    if (data.containsKey('unwrap_wrappers')) {
      context.handle(
        _unwrapWrappersMeta,
        unwrapWrappers.isAcceptableOrUnknown(
          data['unwrap_wrappers']!,
          _unwrapWrappersMeta,
        ),
      );
    }
    if (data.containsKey('auto_unshorten_shorteners')) {
      context.handle(
        _autoUnshortenShortenersMeta,
        autoUnshortenShorteners.isAcceptableOrUnknown(
          data['auto_unshorten_shorteners']!,
          _autoUnshortenShortenersMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserPreferencesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserPreferencesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      applyClearUrls: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}apply_clear_urls'],
      )!,
      unwrapWrappers: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}unwrap_wrappers'],
      )!,
      autoUnshortenShorteners: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_unshorten_shorteners'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
    );
  }

  @override
  $UserPreferencesTableTable createAlias(String alias) {
    return $UserPreferencesTableTable(attachedDatabase, alias);
  }
}

class UserPreferencesTableData extends DataClass
    implements Insertable<UserPreferencesTableData> {
  final int id;
  final bool applyClearUrls;
  final bool unwrapWrappers;
  final bool autoUnshortenShorteners;
  final String themeMode;
  const UserPreferencesTableData({
    required this.id,
    required this.applyClearUrls,
    required this.unwrapWrappers,
    required this.autoUnshortenShorteners,
    required this.themeMode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['apply_clear_urls'] = Variable<bool>(applyClearUrls);
    map['unwrap_wrappers'] = Variable<bool>(unwrapWrappers);
    map['auto_unshorten_shorteners'] = Variable<bool>(autoUnshortenShorteners);
    map['theme_mode'] = Variable<String>(themeMode);
    return map;
  }

  UserPreferencesTableCompanion toCompanion(bool nullToAbsent) {
    return UserPreferencesTableCompanion(
      id: Value(id),
      applyClearUrls: Value(applyClearUrls),
      unwrapWrappers: Value(unwrapWrappers),
      autoUnshortenShorteners: Value(autoUnshortenShorteners),
      themeMode: Value(themeMode),
    );
  }

  factory UserPreferencesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserPreferencesTableData(
      id: serializer.fromJson<int>(json['id']),
      applyClearUrls: serializer.fromJson<bool>(json['applyClearUrls']),
      unwrapWrappers: serializer.fromJson<bool>(json['unwrapWrappers']),
      autoUnshortenShorteners: serializer.fromJson<bool>(
        json['autoUnshortenShorteners'],
      ),
      themeMode: serializer.fromJson<String>(json['themeMode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'applyClearUrls': serializer.toJson<bool>(applyClearUrls),
      'unwrapWrappers': serializer.toJson<bool>(unwrapWrappers),
      'autoUnshortenShorteners': serializer.toJson<bool>(
        autoUnshortenShorteners,
      ),
      'themeMode': serializer.toJson<String>(themeMode),
    };
  }

  UserPreferencesTableData copyWith({
    int? id,
    bool? applyClearUrls,
    bool? unwrapWrappers,
    bool? autoUnshortenShorteners,
    String? themeMode,
  }) => UserPreferencesTableData(
    id: id ?? this.id,
    applyClearUrls: applyClearUrls ?? this.applyClearUrls,
    unwrapWrappers: unwrapWrappers ?? this.unwrapWrappers,
    autoUnshortenShorteners:
        autoUnshortenShorteners ?? this.autoUnshortenShorteners,
    themeMode: themeMode ?? this.themeMode,
  );
  UserPreferencesTableData copyWithCompanion(
    UserPreferencesTableCompanion data,
  ) {
    return UserPreferencesTableData(
      id: data.id.present ? data.id.value : this.id,
      applyClearUrls: data.applyClearUrls.present
          ? data.applyClearUrls.value
          : this.applyClearUrls,
      unwrapWrappers: data.unwrapWrappers.present
          ? data.unwrapWrappers.value
          : this.unwrapWrappers,
      autoUnshortenShorteners: data.autoUnshortenShorteners.present
          ? data.autoUnshortenShorteners.value
          : this.autoUnshortenShorteners,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferencesTableData(')
          ..write('id: $id, ')
          ..write('applyClearUrls: $applyClearUrls, ')
          ..write('unwrapWrappers: $unwrapWrappers, ')
          ..write('autoUnshortenShorteners: $autoUnshortenShorteners, ')
          ..write('themeMode: $themeMode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    applyClearUrls,
    unwrapWrappers,
    autoUnshortenShorteners,
    themeMode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserPreferencesTableData &&
          other.id == this.id &&
          other.applyClearUrls == this.applyClearUrls &&
          other.unwrapWrappers == this.unwrapWrappers &&
          other.autoUnshortenShorteners == this.autoUnshortenShorteners &&
          other.themeMode == this.themeMode);
}

class UserPreferencesTableCompanion
    extends UpdateCompanion<UserPreferencesTableData> {
  final Value<int> id;
  final Value<bool> applyClearUrls;
  final Value<bool> unwrapWrappers;
  final Value<bool> autoUnshortenShorteners;
  final Value<String> themeMode;
  const UserPreferencesTableCompanion({
    this.id = const Value.absent(),
    this.applyClearUrls = const Value.absent(),
    this.unwrapWrappers = const Value.absent(),
    this.autoUnshortenShorteners = const Value.absent(),
    this.themeMode = const Value.absent(),
  });
  UserPreferencesTableCompanion.insert({
    this.id = const Value.absent(),
    this.applyClearUrls = const Value.absent(),
    this.unwrapWrappers = const Value.absent(),
    this.autoUnshortenShorteners = const Value.absent(),
    this.themeMode = const Value.absent(),
  });
  static Insertable<UserPreferencesTableData> custom({
    Expression<int>? id,
    Expression<bool>? applyClearUrls,
    Expression<bool>? unwrapWrappers,
    Expression<bool>? autoUnshortenShorteners,
    Expression<String>? themeMode,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (applyClearUrls != null) 'apply_clear_urls': applyClearUrls,
      if (unwrapWrappers != null) 'unwrap_wrappers': unwrapWrappers,
      if (autoUnshortenShorteners != null)
        'auto_unshorten_shorteners': autoUnshortenShorteners,
      if (themeMode != null) 'theme_mode': themeMode,
    });
  }

  UserPreferencesTableCompanion copyWith({
    Value<int>? id,
    Value<bool>? applyClearUrls,
    Value<bool>? unwrapWrappers,
    Value<bool>? autoUnshortenShorteners,
    Value<String>? themeMode,
  }) {
    return UserPreferencesTableCompanion(
      id: id ?? this.id,
      applyClearUrls: applyClearUrls ?? this.applyClearUrls,
      unwrapWrappers: unwrapWrappers ?? this.unwrapWrappers,
      autoUnshortenShorteners:
          autoUnshortenShorteners ?? this.autoUnshortenShorteners,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (applyClearUrls.present) {
      map['apply_clear_urls'] = Variable<bool>(applyClearUrls.value);
    }
    if (unwrapWrappers.present) {
      map['unwrap_wrappers'] = Variable<bool>(unwrapWrappers.value);
    }
    if (autoUnshortenShorteners.present) {
      map['auto_unshorten_shorteners'] = Variable<bool>(
        autoUnshortenShorteners.value,
      );
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserPreferencesTableCompanion(')
          ..write('id: $id, ')
          ..write('applyClearUrls: $applyClearUrls, ')
          ..write('unwrapWrappers: $unwrapWrappers, ')
          ..write('autoUnshortenShorteners: $autoUnshortenShorteners, ')
          ..write('themeMode: $themeMode')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $InspectionHistoryTableTable inspectionHistoryTable =
      $InspectionHistoryTableTable(this);
  late final $CustomRulesTableTable customRulesTable = $CustomRulesTableTable(
    this,
  );
  late final $DomainAutomationsTableTable domainAutomationsTable =
      $DomainAutomationsTableTable(this);
  late final $CachedRulesetsTableTable cachedRulesetsTable =
      $CachedRulesetsTableTable(this);
  late final $UserPreferencesTableTable userPreferencesTable =
      $UserPreferencesTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    inspectionHistoryTable,
    customRulesTable,
    domainAutomationsTable,
    cachedRulesetsTable,
    userPreferencesTable,
  ];
}

typedef $$InspectionHistoryTableTableCreateCompanionBuilder =
    InspectionHistoryTableCompanion Function({
      required String id,
      required String originalUrl,
      required String activeUrl,
      required String riskLevel,
      required DateTime inspectedAt,
      Value<int> rowid,
    });
typedef $$InspectionHistoryTableTableUpdateCompanionBuilder =
    InspectionHistoryTableCompanion Function({
      Value<String> id,
      Value<String> originalUrl,
      Value<String> activeUrl,
      Value<String> riskLevel,
      Value<DateTime> inspectedAt,
      Value<int> rowid,
    });

class $$InspectionHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $InspectionHistoryTableTable> {
  $$InspectionHistoryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalUrl => $composableBuilder(
    column: $table.originalUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activeUrl => $composableBuilder(
    column: $table.activeUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get riskLevel => $composableBuilder(
    column: $table.riskLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get inspectedAt => $composableBuilder(
    column: $table.inspectedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InspectionHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InspectionHistoryTableTable> {
  $$InspectionHistoryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalUrl => $composableBuilder(
    column: $table.originalUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activeUrl => $composableBuilder(
    column: $table.activeUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get riskLevel => $composableBuilder(
    column: $table.riskLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get inspectedAt => $composableBuilder(
    column: $table.inspectedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InspectionHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InspectionHistoryTableTable> {
  $$InspectionHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get originalUrl => $composableBuilder(
    column: $table.originalUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activeUrl =>
      $composableBuilder(column: $table.activeUrl, builder: (column) => column);

  GeneratedColumn<String> get riskLevel =>
      $composableBuilder(column: $table.riskLevel, builder: (column) => column);

  GeneratedColumn<DateTime> get inspectedAt => $composableBuilder(
    column: $table.inspectedAt,
    builder: (column) => column,
  );
}

class $$InspectionHistoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InspectionHistoryTableTable,
          InspectionHistoryTableData,
          $$InspectionHistoryTableTableFilterComposer,
          $$InspectionHistoryTableTableOrderingComposer,
          $$InspectionHistoryTableTableAnnotationComposer,
          $$InspectionHistoryTableTableCreateCompanionBuilder,
          $$InspectionHistoryTableTableUpdateCompanionBuilder,
          (
            InspectionHistoryTableData,
            BaseReferences<
              _$AppDatabase,
              $InspectionHistoryTableTable,
              InspectionHistoryTableData
            >,
          ),
          InspectionHistoryTableData,
          PrefetchHooks Function()
        > {
  $$InspectionHistoryTableTableTableManager(
    _$AppDatabase db,
    $InspectionHistoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InspectionHistoryTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$InspectionHistoryTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InspectionHistoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> originalUrl = const Value.absent(),
                Value<String> activeUrl = const Value.absent(),
                Value<String> riskLevel = const Value.absent(),
                Value<DateTime> inspectedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InspectionHistoryTableCompanion(
                id: id,
                originalUrl: originalUrl,
                activeUrl: activeUrl,
                riskLevel: riskLevel,
                inspectedAt: inspectedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String originalUrl,
                required String activeUrl,
                required String riskLevel,
                required DateTime inspectedAt,
                Value<int> rowid = const Value.absent(),
              }) => InspectionHistoryTableCompanion.insert(
                id: id,
                originalUrl: originalUrl,
                activeUrl: activeUrl,
                riskLevel: riskLevel,
                inspectedAt: inspectedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $InspectionHistoryTableTable,
                    InspectionHistoryTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $InspectionHistoryTableTable,
                    InspectionHistoryTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InspectionHistoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InspectionHistoryTableTable,
      InspectionHistoryTableData,
      $$InspectionHistoryTableTableFilterComposer,
      $$InspectionHistoryTableTableOrderingComposer,
      $$InspectionHistoryTableTableAnnotationComposer,
      $$InspectionHistoryTableTableCreateCompanionBuilder,
      $$InspectionHistoryTableTableUpdateCompanionBuilder,
      (
        InspectionHistoryTableData,
        BaseReferences<
          _$AppDatabase,
          $InspectionHistoryTableTable,
          InspectionHistoryTableData
        >,
      ),
      InspectionHistoryTableData,
      PrefetchHooks Function()
    >;
typedef $$CustomRulesTableTableCreateCompanionBuilder =
    CustomRulesTableCompanion Function({
      required String id,
      required String name,
      required String pattern,
      Value<bool> isRegex,
      Value<bool> enabled,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$CustomRulesTableTableUpdateCompanionBuilder =
    CustomRulesTableCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> pattern,
      Value<bool> isRegex,
      Value<bool> enabled,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$CustomRulesTableTableFilterComposer
    extends Composer<_$AppDatabase, $CustomRulesTableTable> {
  $$CustomRulesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRegex => $composableBuilder(
    column: $table.isRegex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomRulesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomRulesTableTable> {
  $$CustomRulesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pattern => $composableBuilder(
    column: $table.pattern,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRegex => $composableBuilder(
    column: $table.isRegex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomRulesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomRulesTableTable> {
  $$CustomRulesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get pattern =>
      $composableBuilder(column: $table.pattern, builder: (column) => column);

  GeneratedColumn<bool> get isRegex =>
      $composableBuilder(column: $table.isRegex, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CustomRulesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomRulesTableTable,
          CustomRulesTableData,
          $$CustomRulesTableTableFilterComposer,
          $$CustomRulesTableTableOrderingComposer,
          $$CustomRulesTableTableAnnotationComposer,
          $$CustomRulesTableTableCreateCompanionBuilder,
          $$CustomRulesTableTableUpdateCompanionBuilder,
          (
            CustomRulesTableData,
            BaseReferences<
              _$AppDatabase,
              $CustomRulesTableTable,
              CustomRulesTableData
            >,
          ),
          CustomRulesTableData,
          PrefetchHooks Function()
        > {
  $$CustomRulesTableTableTableManager(
    _$AppDatabase db,
    $CustomRulesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomRulesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomRulesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomRulesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> pattern = const Value.absent(),
                Value<bool> isRegex = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomRulesTableCompanion(
                id: id,
                name: name,
                pattern: pattern,
                isRegex: isRegex,
                enabled: enabled,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String pattern,
                Value<bool> isRegex = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => CustomRulesTableCompanion.insert(
                id: id,
                name: name,
                pattern: pattern,
                isRegex: isRegex,
                enabled: enabled,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomRulesTableTable, CustomRulesTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CustomRulesTableTable,
                    CustomRulesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomRulesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomRulesTableTable,
      CustomRulesTableData,
      $$CustomRulesTableTableFilterComposer,
      $$CustomRulesTableTableOrderingComposer,
      $$CustomRulesTableTableAnnotationComposer,
      $$CustomRulesTableTableCreateCompanionBuilder,
      $$CustomRulesTableTableUpdateCompanionBuilder,
      (
        CustomRulesTableData,
        BaseReferences<
          _$AppDatabase,
          $CustomRulesTableTable,
          CustomRulesTableData
        >,
      ),
      CustomRulesTableData,
      PrefetchHooks Function()
    >;
typedef $$DomainAutomationsTableTableCreateCompanionBuilder =
    DomainAutomationsTableCompanion Function({
      required String id,
      required String domain,
      required String action,
      Value<String?> targetPackage,
      Value<String?> targetLabel,
      Value<bool> autoOpen,
      Value<bool> enabled,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$DomainAutomationsTableTableUpdateCompanionBuilder =
    DomainAutomationsTableCompanion Function({
      Value<String> id,
      Value<String> domain,
      Value<String> action,
      Value<String?> targetPackage,
      Value<String?> targetLabel,
      Value<bool> autoOpen,
      Value<bool> enabled,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$DomainAutomationsTableTableFilterComposer
    extends Composer<_$AppDatabase, $DomainAutomationsTableTable> {
  $$DomainAutomationsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get domain => $composableBuilder(
    column: $table.domain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetPackage => $composableBuilder(
    column: $table.targetPackage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetLabel => $composableBuilder(
    column: $table.targetLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoOpen => $composableBuilder(
    column: $table.autoOpen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DomainAutomationsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DomainAutomationsTableTable> {
  $$DomainAutomationsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get domain => $composableBuilder(
    column: $table.domain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetPackage => $composableBuilder(
    column: $table.targetPackage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetLabel => $composableBuilder(
    column: $table.targetLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoOpen => $composableBuilder(
    column: $table.autoOpen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DomainAutomationsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DomainAutomationsTableTable> {
  $$DomainAutomationsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get domain =>
      $composableBuilder(column: $table.domain, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get targetPackage => $composableBuilder(
    column: $table.targetPackage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetLabel => $composableBuilder(
    column: $table.targetLabel,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoOpen =>
      $composableBuilder(column: $table.autoOpen, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$DomainAutomationsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DomainAutomationsTableTable,
          DomainAutomationsTableData,
          $$DomainAutomationsTableTableFilterComposer,
          $$DomainAutomationsTableTableOrderingComposer,
          $$DomainAutomationsTableTableAnnotationComposer,
          $$DomainAutomationsTableTableCreateCompanionBuilder,
          $$DomainAutomationsTableTableUpdateCompanionBuilder,
          (
            DomainAutomationsTableData,
            BaseReferences<
              _$AppDatabase,
              $DomainAutomationsTableTable,
              DomainAutomationsTableData
            >,
          ),
          DomainAutomationsTableData,
          PrefetchHooks Function()
        > {
  $$DomainAutomationsTableTableTableManager(
    _$AppDatabase db,
    $DomainAutomationsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DomainAutomationsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DomainAutomationsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DomainAutomationsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> domain = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String?> targetPackage = const Value.absent(),
                Value<String?> targetLabel = const Value.absent(),
                Value<bool> autoOpen = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DomainAutomationsTableCompanion(
                id: id,
                domain: domain,
                action: action,
                targetPackage: targetPackage,
                targetLabel: targetLabel,
                autoOpen: autoOpen,
                enabled: enabled,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String domain,
                required String action,
                Value<String?> targetPackage = const Value.absent(),
                Value<String?> targetLabel = const Value.absent(),
                Value<bool> autoOpen = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => DomainAutomationsTableCompanion.insert(
                id: id,
                domain: domain,
                action: action,
                targetPackage: targetPackage,
                targetLabel: targetLabel,
                autoOpen: autoOpen,
                enabled: enabled,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DomainAutomationsTableTable,
                    DomainAutomationsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DomainAutomationsTableTable,
                    DomainAutomationsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DomainAutomationsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DomainAutomationsTableTable,
      DomainAutomationsTableData,
      $$DomainAutomationsTableTableFilterComposer,
      $$DomainAutomationsTableTableOrderingComposer,
      $$DomainAutomationsTableTableAnnotationComposer,
      $$DomainAutomationsTableTableCreateCompanionBuilder,
      $$DomainAutomationsTableTableUpdateCompanionBuilder,
      (
        DomainAutomationsTableData,
        BaseReferences<
          _$AppDatabase,
          $DomainAutomationsTableTable,
          DomainAutomationsTableData
        >,
      ),
      DomainAutomationsTableData,
      PrefetchHooks Function()
    >;
typedef $$CachedRulesetsTableTableCreateCompanionBuilder =
    CachedRulesetsTableCompanion Function({
      required String key,
      required String jsonContent,
      Value<int> providerCount,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$CachedRulesetsTableTableUpdateCompanionBuilder =
    CachedRulesetsTableCompanion Function({
      Value<String> key,
      Value<String> jsonContent,
      Value<int> providerCount,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CachedRulesetsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CachedRulesetsTableTable> {
  $$CachedRulesetsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jsonContent => $composableBuilder(
    column: $table.jsonContent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get providerCount => $composableBuilder(
    column: $table.providerCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedRulesetsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedRulesetsTableTable> {
  $$CachedRulesetsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jsonContent => $composableBuilder(
    column: $table.jsonContent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get providerCount => $composableBuilder(
    column: $table.providerCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedRulesetsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedRulesetsTableTable> {
  $$CachedRulesetsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get jsonContent => $composableBuilder(
    column: $table.jsonContent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get providerCount => $composableBuilder(
    column: $table.providerCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CachedRulesetsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedRulesetsTableTable,
          CachedRulesetsTableData,
          $$CachedRulesetsTableTableFilterComposer,
          $$CachedRulesetsTableTableOrderingComposer,
          $$CachedRulesetsTableTableAnnotationComposer,
          $$CachedRulesetsTableTableCreateCompanionBuilder,
          $$CachedRulesetsTableTableUpdateCompanionBuilder,
          (
            CachedRulesetsTableData,
            BaseReferences<
              _$AppDatabase,
              $CachedRulesetsTableTable,
              CachedRulesetsTableData
            >,
          ),
          CachedRulesetsTableData,
          PrefetchHooks Function()
        > {
  $$CachedRulesetsTableTableTableManager(
    _$AppDatabase db,
    $CachedRulesetsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedRulesetsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedRulesetsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CachedRulesetsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> jsonContent = const Value.absent(),
                Value<int> providerCount = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedRulesetsTableCompanion(
                key: key,
                jsonContent: jsonContent,
                providerCount: providerCount,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String jsonContent,
                Value<int> providerCount = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CachedRulesetsTableCompanion.insert(
                key: key,
                jsonContent: jsonContent,
                providerCount: providerCount,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CachedRulesetsTableTable,
                    CachedRulesetsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedRulesetsTableTable,
                    CachedRulesetsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedRulesetsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedRulesetsTableTable,
      CachedRulesetsTableData,
      $$CachedRulesetsTableTableFilterComposer,
      $$CachedRulesetsTableTableOrderingComposer,
      $$CachedRulesetsTableTableAnnotationComposer,
      $$CachedRulesetsTableTableCreateCompanionBuilder,
      $$CachedRulesetsTableTableUpdateCompanionBuilder,
      (
        CachedRulesetsTableData,
        BaseReferences<
          _$AppDatabase,
          $CachedRulesetsTableTable,
          CachedRulesetsTableData
        >,
      ),
      CachedRulesetsTableData,
      PrefetchHooks Function()
    >;
typedef $$UserPreferencesTableTableCreateCompanionBuilder =
    UserPreferencesTableCompanion Function({
      Value<int> id,
      Value<bool> applyClearUrls,
      Value<bool> unwrapWrappers,
      Value<bool> autoUnshortenShorteners,
      Value<String> themeMode,
    });
typedef $$UserPreferencesTableTableUpdateCompanionBuilder =
    UserPreferencesTableCompanion Function({
      Value<int> id,
      Value<bool> applyClearUrls,
      Value<bool> unwrapWrappers,
      Value<bool> autoUnshortenShorteners,
      Value<String> themeMode,
    });

class $$UserPreferencesTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserPreferencesTableTable> {
  $$UserPreferencesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get applyClearUrls => $composableBuilder(
    column: $table.applyClearUrls,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get unwrapWrappers => $composableBuilder(
    column: $table.unwrapWrappers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoUnshortenShorteners => $composableBuilder(
    column: $table.autoUnshortenShorteners,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserPreferencesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserPreferencesTableTable> {
  $$UserPreferencesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get applyClearUrls => $composableBuilder(
    column: $table.applyClearUrls,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get unwrapWrappers => $composableBuilder(
    column: $table.unwrapWrappers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoUnshortenShorteners => $composableBuilder(
    column: $table.autoUnshortenShorteners,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserPreferencesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserPreferencesTableTable> {
  $$UserPreferencesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get applyClearUrls => $composableBuilder(
    column: $table.applyClearUrls,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get unwrapWrappers => $composableBuilder(
    column: $table.unwrapWrappers,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoUnshortenShorteners => $composableBuilder(
    column: $table.autoUnshortenShorteners,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);
}

class $$UserPreferencesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserPreferencesTableTable,
          UserPreferencesTableData,
          $$UserPreferencesTableTableFilterComposer,
          $$UserPreferencesTableTableOrderingComposer,
          $$UserPreferencesTableTableAnnotationComposer,
          $$UserPreferencesTableTableCreateCompanionBuilder,
          $$UserPreferencesTableTableUpdateCompanionBuilder,
          (
            UserPreferencesTableData,
            BaseReferences<
              _$AppDatabase,
              $UserPreferencesTableTable,
              UserPreferencesTableData
            >,
          ),
          UserPreferencesTableData,
          PrefetchHooks Function()
        > {
  $$UserPreferencesTableTableTableManager(
    _$AppDatabase db,
    $UserPreferencesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserPreferencesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserPreferencesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$UserPreferencesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> applyClearUrls = const Value.absent(),
                Value<bool> unwrapWrappers = const Value.absent(),
                Value<bool> autoUnshortenShorteners = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
              }) => UserPreferencesTableCompanion(
                id: id,
                applyClearUrls: applyClearUrls,
                unwrapWrappers: unwrapWrappers,
                autoUnshortenShorteners: autoUnshortenShorteners,
                themeMode: themeMode,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> applyClearUrls = const Value.absent(),
                Value<bool> unwrapWrappers = const Value.absent(),
                Value<bool> autoUnshortenShorteners = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
              }) => UserPreferencesTableCompanion.insert(
                id: id,
                applyClearUrls: applyClearUrls,
                unwrapWrappers: unwrapWrappers,
                autoUnshortenShorteners: autoUnshortenShorteners,
                themeMode: themeMode,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $UserPreferencesTableTable,
                    UserPreferencesTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserPreferencesTableTable,
                    UserPreferencesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserPreferencesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserPreferencesTableTable,
      UserPreferencesTableData,
      $$UserPreferencesTableTableFilterComposer,
      $$UserPreferencesTableTableOrderingComposer,
      $$UserPreferencesTableTableAnnotationComposer,
      $$UserPreferencesTableTableCreateCompanionBuilder,
      $$UserPreferencesTableTableUpdateCompanionBuilder,
      (
        UserPreferencesTableData,
        BaseReferences<
          _$AppDatabase,
          $UserPreferencesTableTable,
          UserPreferencesTableData
        >,
      ),
      UserPreferencesTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$InspectionHistoryTableTableTableManager get inspectionHistoryTable =>
      $$InspectionHistoryTableTableTableManager(
        _db,
        _db.inspectionHistoryTable,
      );
  $$CustomRulesTableTableTableManager get customRulesTable =>
      $$CustomRulesTableTableTableManager(_db, _db.customRulesTable);
  $$DomainAutomationsTableTableTableManager get domainAutomationsTable =>
      $$DomainAutomationsTableTableTableManager(
        _db,
        _db.domainAutomationsTable,
      );
  $$CachedRulesetsTableTableTableManager get cachedRulesetsTable =>
      $$CachedRulesetsTableTableTableManager(_db, _db.cachedRulesetsTable);
  $$UserPreferencesTableTableTableManager get userPreferencesTable =>
      $$UserPreferencesTableTableTableManager(_db, _db.userPreferencesTable);
}
