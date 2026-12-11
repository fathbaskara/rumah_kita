// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $WalletsTable extends Wallets with TableInfo<$WalletsTable, Wallet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WalletsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _walletTypeMeta = const VerificationMeta(
    'walletType',
  );
  @override
  late final GeneratedColumn<String> walletType = GeneratedColumn<String>(
    'wallet_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('cash'),
  );
  static const VerificationMeta _initialBalanceIdrMeta = const VerificationMeta(
    'initialBalanceIdr',
  );
  @override
  late final GeneratedColumn<int> initialBalanceIdr = GeneratedColumn<int>(
    'initial_balance_idr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('#0F766E'),
  );
  static const VerificationMeta _ownerRoleMeta = const VerificationMeta(
    'ownerRole',
  );
  @override
  late final GeneratedColumn<String> ownerRole = GeneratedColumn<String>(
    'owner_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Bersama'),
  );
  static const VerificationMeta _creditLimitIdrMeta = const VerificationMeta(
    'creditLimitIdr',
  );
  @override
  late final GeneratedColumn<int> creditLimitIdr = GeneratedColumn<int>(
    'credit_limit_idr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statementDayMeta = const VerificationMeta(
    'statementDay',
  );
  @override
  late final GeneratedColumn<int> statementDay = GeneratedColumn<int>(
    'statement_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueDayMeta = const VerificationMeta('dueDay');
  @override
  late final GeneratedColumn<int> dueDay = GeneratedColumn<int>(
    'due_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    walletType,
    initialBalanceIdr,
    colorHex,
    ownerRole,
    creditLimitIdr,
    statementDay,
    dueDay,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'wallets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Wallet> instance, {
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
    if (data.containsKey('wallet_type')) {
      context.handle(
        _walletTypeMeta,
        walletType.isAcceptableOrUnknown(data['wallet_type']!, _walletTypeMeta),
      );
    }
    if (data.containsKey('initial_balance_idr')) {
      context.handle(
        _initialBalanceIdrMeta,
        initialBalanceIdr.isAcceptableOrUnknown(
          data['initial_balance_idr']!,
          _initialBalanceIdrMeta,
        ),
      );
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('owner_role')) {
      context.handle(
        _ownerRoleMeta,
        ownerRole.isAcceptableOrUnknown(data['owner_role']!, _ownerRoleMeta),
      );
    }
    if (data.containsKey('credit_limit_idr')) {
      context.handle(
        _creditLimitIdrMeta,
        creditLimitIdr.isAcceptableOrUnknown(
          data['credit_limit_idr']!,
          _creditLimitIdrMeta,
        ),
      );
    }
    if (data.containsKey('statement_day')) {
      context.handle(
        _statementDayMeta,
        statementDay.isAcceptableOrUnknown(
          data['statement_day']!,
          _statementDayMeta,
        ),
      );
    }
    if (data.containsKey('due_day')) {
      context.handle(
        _dueDayMeta,
        dueDay.isAcceptableOrUnknown(data['due_day']!, _dueDayMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Wallet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Wallet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      walletType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wallet_type'],
      )!,
      initialBalanceIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}initial_balance_idr'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      ownerRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_role'],
      )!,
      creditLimitIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_limit_idr'],
      )!,
      statementDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}statement_day'],
      ),
      dueDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_day'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $WalletsTable createAlias(String alias) {
    return $WalletsTable(attachedDatabase, alias);
  }
}

class Wallet extends DataClass implements Insertable<Wallet> {
  final String id;
  final String name;
  final String walletType;
  final int initialBalanceIdr;
  final String colorHex;
  final String ownerRole;
  final int creditLimitIdr;
  final int? statementDay;
  final int? dueDay;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const Wallet({
    required this.id,
    required this.name,
    required this.walletType,
    required this.initialBalanceIdr,
    required this.colorHex,
    required this.ownerRole,
    required this.creditLimitIdr,
    this.statementDay,
    this.dueDay,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['wallet_type'] = Variable<String>(walletType);
    map['initial_balance_idr'] = Variable<int>(initialBalanceIdr);
    map['color_hex'] = Variable<String>(colorHex);
    map['owner_role'] = Variable<String>(ownerRole);
    map['credit_limit_idr'] = Variable<int>(creditLimitIdr);
    if (!nullToAbsent || statementDay != null) {
      map['statement_day'] = Variable<int>(statementDay);
    }
    if (!nullToAbsent || dueDay != null) {
      map['due_day'] = Variable<int>(dueDay);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  WalletsCompanion toCompanion(bool nullToAbsent) {
    return WalletsCompanion(
      id: Value(id),
      name: Value(name),
      walletType: Value(walletType),
      initialBalanceIdr: Value(initialBalanceIdr),
      colorHex: Value(colorHex),
      ownerRole: Value(ownerRole),
      creditLimitIdr: Value(creditLimitIdr),
      statementDay: statementDay == null && nullToAbsent
          ? const Value.absent()
          : Value(statementDay),
      dueDay: dueDay == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDay),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory Wallet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Wallet(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      walletType: serializer.fromJson<String>(json['walletType']),
      initialBalanceIdr: serializer.fromJson<int>(json['initialBalanceIdr']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      ownerRole: serializer.fromJson<String>(json['ownerRole']),
      creditLimitIdr: serializer.fromJson<int>(json['creditLimitIdr']),
      statementDay: serializer.fromJson<int?>(json['statementDay']),
      dueDay: serializer.fromJson<int?>(json['dueDay']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'walletType': serializer.toJson<String>(walletType),
      'initialBalanceIdr': serializer.toJson<int>(initialBalanceIdr),
      'colorHex': serializer.toJson<String>(colorHex),
      'ownerRole': serializer.toJson<String>(ownerRole),
      'creditLimitIdr': serializer.toJson<int>(creditLimitIdr),
      'statementDay': serializer.toJson<int?>(statementDay),
      'dueDay': serializer.toJson<int?>(dueDay),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  Wallet copyWith({
    String? id,
    String? name,
    String? walletType,
    int? initialBalanceIdr,
    String? colorHex,
    String? ownerRole,
    int? creditLimitIdr,
    Value<int?> statementDay = const Value.absent(),
    Value<int?> dueDay = const Value.absent(),
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => Wallet(
    id: id ?? this.id,
    name: name ?? this.name,
    walletType: walletType ?? this.walletType,
    initialBalanceIdr: initialBalanceIdr ?? this.initialBalanceIdr,
    colorHex: colorHex ?? this.colorHex,
    ownerRole: ownerRole ?? this.ownerRole,
    creditLimitIdr: creditLimitIdr ?? this.creditLimitIdr,
    statementDay: statementDay.present ? statementDay.value : this.statementDay,
    dueDay: dueDay.present ? dueDay.value : this.dueDay,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  Wallet copyWithCompanion(WalletsCompanion data) {
    return Wallet(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      walletType: data.walletType.present
          ? data.walletType.value
          : this.walletType,
      initialBalanceIdr: data.initialBalanceIdr.present
          ? data.initialBalanceIdr.value
          : this.initialBalanceIdr,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      ownerRole: data.ownerRole.present ? data.ownerRole.value : this.ownerRole,
      creditLimitIdr: data.creditLimitIdr.present
          ? data.creditLimitIdr.value
          : this.creditLimitIdr,
      statementDay: data.statementDay.present
          ? data.statementDay.value
          : this.statementDay,
      dueDay: data.dueDay.present ? data.dueDay.value : this.dueDay,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Wallet(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('walletType: $walletType, ')
          ..write('initialBalanceIdr: $initialBalanceIdr, ')
          ..write('colorHex: $colorHex, ')
          ..write('ownerRole: $ownerRole, ')
          ..write('creditLimitIdr: $creditLimitIdr, ')
          ..write('statementDay: $statementDay, ')
          ..write('dueDay: $dueDay, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    walletType,
    initialBalanceIdr,
    colorHex,
    ownerRole,
    creditLimitIdr,
    statementDay,
    dueDay,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Wallet &&
          other.id == this.id &&
          other.name == this.name &&
          other.walletType == this.walletType &&
          other.initialBalanceIdr == this.initialBalanceIdr &&
          other.colorHex == this.colorHex &&
          other.ownerRole == this.ownerRole &&
          other.creditLimitIdr == this.creditLimitIdr &&
          other.statementDay == this.statementDay &&
          other.dueDay == this.dueDay &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class WalletsCompanion extends UpdateCompanion<Wallet> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> walletType;
  final Value<int> initialBalanceIdr;
  final Value<String> colorHex;
  final Value<String> ownerRole;
  final Value<int> creditLimitIdr;
  final Value<int?> statementDay;
  final Value<int?> dueDay;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const WalletsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.walletType = const Value.absent(),
    this.initialBalanceIdr = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.ownerRole = const Value.absent(),
    this.creditLimitIdr = const Value.absent(),
    this.statementDay = const Value.absent(),
    this.dueDay = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WalletsCompanion.insert({
    required String id,
    required String name,
    this.walletType = const Value.absent(),
    this.initialBalanceIdr = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.ownerRole = const Value.absent(),
    this.creditLimitIdr = const Value.absent(),
    this.statementDay = const Value.absent(),
    this.dueDay = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<Wallet> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? walletType,
    Expression<int>? initialBalanceIdr,
    Expression<String>? colorHex,
    Expression<String>? ownerRole,
    Expression<int>? creditLimitIdr,
    Expression<int>? statementDay,
    Expression<int>? dueDay,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (walletType != null) 'wallet_type': walletType,
      if (initialBalanceIdr != null) 'initial_balance_idr': initialBalanceIdr,
      if (colorHex != null) 'color_hex': colorHex,
      if (ownerRole != null) 'owner_role': ownerRole,
      if (creditLimitIdr != null) 'credit_limit_idr': creditLimitIdr,
      if (statementDay != null) 'statement_day': statementDay,
      if (dueDay != null) 'due_day': dueDay,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WalletsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? walletType,
    Value<int>? initialBalanceIdr,
    Value<String>? colorHex,
    Value<String>? ownerRole,
    Value<int>? creditLimitIdr,
    Value<int?>? statementDay,
    Value<int?>? dueDay,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return WalletsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      walletType: walletType ?? this.walletType,
      initialBalanceIdr: initialBalanceIdr ?? this.initialBalanceIdr,
      colorHex: colorHex ?? this.colorHex,
      ownerRole: ownerRole ?? this.ownerRole,
      creditLimitIdr: creditLimitIdr ?? this.creditLimitIdr,
      statementDay: statementDay ?? this.statementDay,
      dueDay: dueDay ?? this.dueDay,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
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
    if (walletType.present) {
      map['wallet_type'] = Variable<String>(walletType.value);
    }
    if (initialBalanceIdr.present) {
      map['initial_balance_idr'] = Variable<int>(initialBalanceIdr.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (ownerRole.present) {
      map['owner_role'] = Variable<String>(ownerRole.value);
    }
    if (creditLimitIdr.present) {
      map['credit_limit_idr'] = Variable<int>(creditLimitIdr.value);
    }
    if (statementDay.present) {
      map['statement_day'] = Variable<int>(statementDay.value);
    }
    if (dueDay.present) {
      map['due_day'] = Variable<int>(dueDay.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WalletsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('walletType: $walletType, ')
          ..write('initialBalanceIdr: $initialBalanceIdr, ')
          ..write('colorHex: $colorHex, ')
          ..write('ownerRole: $ownerRole, ')
          ..write('creditLimitIdr: $creditLimitIdr, ')
          ..write('statementDay: $statementDay, ')
          ..write('dueDay: $dueDay, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, FinanceTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountIdrMeta = const VerificationMeta(
    'amountIdr',
  );
  @override
  late final GeneratedColumn<int> amountIdr = GeneratedColumn<int>(
    'amount_idr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _walletIdMeta = const VerificationMeta(
    'walletId',
  );
  @override
  late final GeneratedColumn<String> walletId = GeneratedColumn<String>(
    'wallet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  @override
  late final GeneratedColumn<int> transactionDate = GeneratedColumn<int>(
    'transaction_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _linkedSourceTypeMeta = const VerificationMeta(
    'linkedSourceType',
  );
  @override
  late final GeneratedColumn<String> linkedSourceType = GeneratedColumn<String>(
    'linked_source_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedSourceIdMeta = const VerificationMeta(
    'linkedSourceId',
  );
  @override
  late final GeneratedColumn<String> linkedSourceId = GeneratedColumn<String>(
    'linked_source_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    amountIdr,
    category,
    walletId,
    transactionDate,
    note,
    linkedSourceType,
    linkedSourceId,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FinanceTransaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('amount_idr')) {
      context.handle(
        _amountIdrMeta,
        amountIdr.isAcceptableOrUnknown(data['amount_idr']!, _amountIdrMeta),
      );
    } else if (isInserting) {
      context.missing(_amountIdrMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('wallet_id')) {
      context.handle(
        _walletIdMeta,
        walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('linked_source_type')) {
      context.handle(
        _linkedSourceTypeMeta,
        linkedSourceType.isAcceptableOrUnknown(
          data['linked_source_type']!,
          _linkedSourceTypeMeta,
        ),
      );
    }
    if (data.containsKey('linked_source_id')) {
      context.handle(
        _linkedSourceIdMeta,
        linkedSourceId.isAcceptableOrUnknown(
          data['linked_source_id']!,
          _linkedSourceIdMeta,
        ),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FinanceTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FinanceTransaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      amountIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_idr'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      walletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wallet_id'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}transaction_date'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      linkedSourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_source_type'],
      ),
      linkedSourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_source_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class FinanceTransaction extends DataClass
    implements Insertable<FinanceTransaction> {
  final String id;
  final String type;
  final int amountIdr;
  final String category;
  final String walletId;
  final int transactionDate;
  final String note;
  final String? linkedSourceType;
  final String? linkedSourceId;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const FinanceTransaction({
    required this.id,
    required this.type,
    required this.amountIdr,
    required this.category,
    required this.walletId,
    required this.transactionDate,
    required this.note,
    this.linkedSourceType,
    this.linkedSourceId,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['amount_idr'] = Variable<int>(amountIdr);
    map['category'] = Variable<String>(category);
    map['wallet_id'] = Variable<String>(walletId);
    map['transaction_date'] = Variable<int>(transactionDate);
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || linkedSourceType != null) {
      map['linked_source_type'] = Variable<String>(linkedSourceType);
    }
    if (!nullToAbsent || linkedSourceId != null) {
      map['linked_source_id'] = Variable<String>(linkedSourceId);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      type: Value(type),
      amountIdr: Value(amountIdr),
      category: Value(category),
      walletId: Value(walletId),
      transactionDate: Value(transactionDate),
      note: Value(note),
      linkedSourceType: linkedSourceType == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedSourceType),
      linkedSourceId: linkedSourceId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedSourceId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory FinanceTransaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FinanceTransaction(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      amountIdr: serializer.fromJson<int>(json['amountIdr']),
      category: serializer.fromJson<String>(json['category']),
      walletId: serializer.fromJson<String>(json['walletId']),
      transactionDate: serializer.fromJson<int>(json['transactionDate']),
      note: serializer.fromJson<String>(json['note']),
      linkedSourceType: serializer.fromJson<String?>(json['linkedSourceType']),
      linkedSourceId: serializer.fromJson<String?>(json['linkedSourceId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'amountIdr': serializer.toJson<int>(amountIdr),
      'category': serializer.toJson<String>(category),
      'walletId': serializer.toJson<String>(walletId),
      'transactionDate': serializer.toJson<int>(transactionDate),
      'note': serializer.toJson<String>(note),
      'linkedSourceType': serializer.toJson<String?>(linkedSourceType),
      'linkedSourceId': serializer.toJson<String?>(linkedSourceId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  FinanceTransaction copyWith({
    String? id,
    String? type,
    int? amountIdr,
    String? category,
    String? walletId,
    int? transactionDate,
    String? note,
    Value<String?> linkedSourceType = const Value.absent(),
    Value<String?> linkedSourceId = const Value.absent(),
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => FinanceTransaction(
    id: id ?? this.id,
    type: type ?? this.type,
    amountIdr: amountIdr ?? this.amountIdr,
    category: category ?? this.category,
    walletId: walletId ?? this.walletId,
    transactionDate: transactionDate ?? this.transactionDate,
    note: note ?? this.note,
    linkedSourceType: linkedSourceType.present
        ? linkedSourceType.value
        : this.linkedSourceType,
    linkedSourceId: linkedSourceId.present
        ? linkedSourceId.value
        : this.linkedSourceId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  FinanceTransaction copyWithCompanion(TransactionsCompanion data) {
    return FinanceTransaction(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      amountIdr: data.amountIdr.present ? data.amountIdr.value : this.amountIdr,
      category: data.category.present ? data.category.value : this.category,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      note: data.note.present ? data.note.value : this.note,
      linkedSourceType: data.linkedSourceType.present
          ? data.linkedSourceType.value
          : this.linkedSourceType,
      linkedSourceId: data.linkedSourceId.present
          ? data.linkedSourceId.value
          : this.linkedSourceId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FinanceTransaction(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('amountIdr: $amountIdr, ')
          ..write('category: $category, ')
          ..write('walletId: $walletId, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('note: $note, ')
          ..write('linkedSourceType: $linkedSourceType, ')
          ..write('linkedSourceId: $linkedSourceId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    amountIdr,
    category,
    walletId,
    transactionDate,
    note,
    linkedSourceType,
    linkedSourceId,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FinanceTransaction &&
          other.id == this.id &&
          other.type == this.type &&
          other.amountIdr == this.amountIdr &&
          other.category == this.category &&
          other.walletId == this.walletId &&
          other.transactionDate == this.transactionDate &&
          other.note == this.note &&
          other.linkedSourceType == this.linkedSourceType &&
          other.linkedSourceId == this.linkedSourceId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class TransactionsCompanion extends UpdateCompanion<FinanceTransaction> {
  final Value<String> id;
  final Value<String> type;
  final Value<int> amountIdr;
  final Value<String> category;
  final Value<String> walletId;
  final Value<int> transactionDate;
  final Value<String> note;
  final Value<String?> linkedSourceType;
  final Value<String?> linkedSourceId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.amountIdr = const Value.absent(),
    this.category = const Value.absent(),
    this.walletId = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.note = const Value.absent(),
    this.linkedSourceType = const Value.absent(),
    this.linkedSourceId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TransactionsCompanion.insert({
    required String id,
    required String type,
    required int amountIdr,
    required String category,
    required String walletId,
    required int transactionDate,
    this.note = const Value.absent(),
    this.linkedSourceType = const Value.absent(),
    this.linkedSourceId = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       amountIdr = Value(amountIdr),
       category = Value(category),
       walletId = Value(walletId),
       transactionDate = Value(transactionDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<FinanceTransaction> custom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<int>? amountIdr,
    Expression<String>? category,
    Expression<String>? walletId,
    Expression<int>? transactionDate,
    Expression<String>? note,
    Expression<String>? linkedSourceType,
    Expression<String>? linkedSourceId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (amountIdr != null) 'amount_idr': amountIdr,
      if (category != null) 'category': category,
      if (walletId != null) 'wallet_id': walletId,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (note != null) 'note': note,
      if (linkedSourceType != null) 'linked_source_type': linkedSourceType,
      if (linkedSourceId != null) 'linked_source_id': linkedSourceId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TransactionsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<int>? amountIdr,
    Value<String>? category,
    Value<String>? walletId,
    Value<int>? transactionDate,
    Value<String>? note,
    Value<String?>? linkedSourceType,
    Value<String?>? linkedSourceId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      amountIdr: amountIdr ?? this.amountIdr,
      category: category ?? this.category,
      walletId: walletId ?? this.walletId,
      transactionDate: transactionDate ?? this.transactionDate,
      note: note ?? this.note,
      linkedSourceType: linkedSourceType ?? this.linkedSourceType,
      linkedSourceId: linkedSourceId ?? this.linkedSourceId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (amountIdr.present) {
      map['amount_idr'] = Variable<int>(amountIdr.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<String>(walletId.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<int>(transactionDate.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (linkedSourceType.present) {
      map['linked_source_type'] = Variable<String>(linkedSourceType.value);
    }
    if (linkedSourceId.present) {
      map['linked_source_id'] = Variable<String>(linkedSourceId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('amountIdr: $amountIdr, ')
          ..write('category: $category, ')
          ..write('walletId: $walletId, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('note: $note, ')
          ..write('linkedSourceType: $linkedSourceType, ')
          ..write('linkedSourceId: $linkedSourceId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AssetsTable extends Assets with TableInfo<$AssetsTable, Asset> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AssetsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomLocationMeta = const VerificationMeta(
    'roomLocation',
  );
  @override
  late final GeneratedColumn<String> roomLocation = GeneratedColumn<String>(
    'room_location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<int> purchaseDate = GeneratedColumn<int>(
    'purchase_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchasePriceIdrMeta = const VerificationMeta(
    'purchasePriceIdr',
  );
  @override
  late final GeneratedColumn<int> purchasePriceIdr = GeneratedColumn<int>(
    'purchase_price_idr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _expectedQtyMeta = const VerificationMeta(
    'expectedQty',
  );
  @override
  late final GeneratedColumn<int> expectedQty = GeneratedColumn<int>(
    'expected_qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _lastActualQtyMeta = const VerificationMeta(
    'lastActualQty',
  );
  @override
  late final GeneratedColumn<int> lastActualQty = GeneratedColumn<int>(
    'last_actual_qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('baik'),
  );
  static const VerificationMeta _lastOpnameAtMeta = const VerificationMeta(
    'lastOpnameAt',
  );
  @override
  late final GeneratedColumn<int> lastOpnameAt = GeneratedColumn<int>(
    'last_opname_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    roomLocation,
    purchaseDate,
    purchasePriceIdr,
    expectedQty,
    lastActualQty,
    condition,
    lastOpnameAt,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'assets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Asset> instance, {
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('room_location')) {
      context.handle(
        _roomLocationMeta,
        roomLocation.isAcceptableOrUnknown(
          data['room_location']!,
          _roomLocationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_roomLocationMeta);
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseDateMeta);
    }
    if (data.containsKey('purchase_price_idr')) {
      context.handle(
        _purchasePriceIdrMeta,
        purchasePriceIdr.isAcceptableOrUnknown(
          data['purchase_price_idr']!,
          _purchasePriceIdrMeta,
        ),
      );
    }
    if (data.containsKey('expected_qty')) {
      context.handle(
        _expectedQtyMeta,
        expectedQty.isAcceptableOrUnknown(
          data['expected_qty']!,
          _expectedQtyMeta,
        ),
      );
    }
    if (data.containsKey('last_actual_qty')) {
      context.handle(
        _lastActualQtyMeta,
        lastActualQty.isAcceptableOrUnknown(
          data['last_actual_qty']!,
          _lastActualQtyMeta,
        ),
      );
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    }
    if (data.containsKey('last_opname_at')) {
      context.handle(
        _lastOpnameAtMeta,
        lastOpnameAt.isAcceptableOrUnknown(
          data['last_opname_at']!,
          _lastOpnameAtMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Asset map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Asset(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      roomLocation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_location'],
      )!,
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_date'],
      )!,
      purchasePriceIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_price_idr'],
      )!,
      expectedQty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_qty'],
      )!,
      lastActualQty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_actual_qty'],
      )!,
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      lastOpnameAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_opname_at'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $AssetsTable createAlias(String alias) {
    return $AssetsTable(attachedDatabase, alias);
  }
}

class Asset extends DataClass implements Insertable<Asset> {
  final String id;
  final String name;
  final String category;
  final String roomLocation;
  final int purchaseDate;
  final int purchasePriceIdr;
  final int expectedQty;
  final int lastActualQty;
  final String condition;
  final int? lastOpnameAt;
  final String note;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const Asset({
    required this.id,
    required this.name,
    required this.category,
    required this.roomLocation,
    required this.purchaseDate,
    required this.purchasePriceIdr,
    required this.expectedQty,
    required this.lastActualQty,
    required this.condition,
    this.lastOpnameAt,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['room_location'] = Variable<String>(roomLocation);
    map['purchase_date'] = Variable<int>(purchaseDate);
    map['purchase_price_idr'] = Variable<int>(purchasePriceIdr);
    map['expected_qty'] = Variable<int>(expectedQty);
    map['last_actual_qty'] = Variable<int>(lastActualQty);
    map['condition'] = Variable<String>(condition);
    if (!nullToAbsent || lastOpnameAt != null) {
      map['last_opname_at'] = Variable<int>(lastOpnameAt);
    }
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  AssetsCompanion toCompanion(bool nullToAbsent) {
    return AssetsCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      roomLocation: Value(roomLocation),
      purchaseDate: Value(purchaseDate),
      purchasePriceIdr: Value(purchasePriceIdr),
      expectedQty: Value(expectedQty),
      lastActualQty: Value(lastActualQty),
      condition: Value(condition),
      lastOpnameAt: lastOpnameAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastOpnameAt),
      note: Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory Asset.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Asset(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      roomLocation: serializer.fromJson<String>(json['roomLocation']),
      purchaseDate: serializer.fromJson<int>(json['purchaseDate']),
      purchasePriceIdr: serializer.fromJson<int>(json['purchasePriceIdr']),
      expectedQty: serializer.fromJson<int>(json['expectedQty']),
      lastActualQty: serializer.fromJson<int>(json['lastActualQty']),
      condition: serializer.fromJson<String>(json['condition']),
      lastOpnameAt: serializer.fromJson<int?>(json['lastOpnameAt']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'roomLocation': serializer.toJson<String>(roomLocation),
      'purchaseDate': serializer.toJson<int>(purchaseDate),
      'purchasePriceIdr': serializer.toJson<int>(purchasePriceIdr),
      'expectedQty': serializer.toJson<int>(expectedQty),
      'lastActualQty': serializer.toJson<int>(lastActualQty),
      'condition': serializer.toJson<String>(condition),
      'lastOpnameAt': serializer.toJson<int?>(lastOpnameAt),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  Asset copyWith({
    String? id,
    String? name,
    String? category,
    String? roomLocation,
    int? purchaseDate,
    int? purchasePriceIdr,
    int? expectedQty,
    int? lastActualQty,
    String? condition,
    Value<int?> lastOpnameAt = const Value.absent(),
    String? note,
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => Asset(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    roomLocation: roomLocation ?? this.roomLocation,
    purchaseDate: purchaseDate ?? this.purchaseDate,
    purchasePriceIdr: purchasePriceIdr ?? this.purchasePriceIdr,
    expectedQty: expectedQty ?? this.expectedQty,
    lastActualQty: lastActualQty ?? this.lastActualQty,
    condition: condition ?? this.condition,
    lastOpnameAt: lastOpnameAt.present ? lastOpnameAt.value : this.lastOpnameAt,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  Asset copyWithCompanion(AssetsCompanion data) {
    return Asset(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      roomLocation: data.roomLocation.present
          ? data.roomLocation.value
          : this.roomLocation,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      purchasePriceIdr: data.purchasePriceIdr.present
          ? data.purchasePriceIdr.value
          : this.purchasePriceIdr,
      expectedQty: data.expectedQty.present
          ? data.expectedQty.value
          : this.expectedQty,
      lastActualQty: data.lastActualQty.present
          ? data.lastActualQty.value
          : this.lastActualQty,
      condition: data.condition.present ? data.condition.value : this.condition,
      lastOpnameAt: data.lastOpnameAt.present
          ? data.lastOpnameAt.value
          : this.lastOpnameAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Asset(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('roomLocation: $roomLocation, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('purchasePriceIdr: $purchasePriceIdr, ')
          ..write('expectedQty: $expectedQty, ')
          ..write('lastActualQty: $lastActualQty, ')
          ..write('condition: $condition, ')
          ..write('lastOpnameAt: $lastOpnameAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    category,
    roomLocation,
    purchaseDate,
    purchasePriceIdr,
    expectedQty,
    lastActualQty,
    condition,
    lastOpnameAt,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Asset &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.roomLocation == this.roomLocation &&
          other.purchaseDate == this.purchaseDate &&
          other.purchasePriceIdr == this.purchasePriceIdr &&
          other.expectedQty == this.expectedQty &&
          other.lastActualQty == this.lastActualQty &&
          other.condition == this.condition &&
          other.lastOpnameAt == this.lastOpnameAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class AssetsCompanion extends UpdateCompanion<Asset> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> category;
  final Value<String> roomLocation;
  final Value<int> purchaseDate;
  final Value<int> purchasePriceIdr;
  final Value<int> expectedQty;
  final Value<int> lastActualQty;
  final Value<String> condition;
  final Value<int?> lastOpnameAt;
  final Value<String> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const AssetsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.roomLocation = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.purchasePriceIdr = const Value.absent(),
    this.expectedQty = const Value.absent(),
    this.lastActualQty = const Value.absent(),
    this.condition = const Value.absent(),
    this.lastOpnameAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AssetsCompanion.insert({
    required String id,
    required String name,
    required String category,
    required String roomLocation,
    required int purchaseDate,
    this.purchasePriceIdr = const Value.absent(),
    this.expectedQty = const Value.absent(),
    this.lastActualQty = const Value.absent(),
    this.condition = const Value.absent(),
    this.lastOpnameAt = const Value.absent(),
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       category = Value(category),
       roomLocation = Value(roomLocation),
       purchaseDate = Value(purchaseDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<Asset> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? roomLocation,
    Expression<int>? purchaseDate,
    Expression<int>? purchasePriceIdr,
    Expression<int>? expectedQty,
    Expression<int>? lastActualQty,
    Expression<String>? condition,
    Expression<int>? lastOpnameAt,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (roomLocation != null) 'room_location': roomLocation,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (purchasePriceIdr != null) 'purchase_price_idr': purchasePriceIdr,
      if (expectedQty != null) 'expected_qty': expectedQty,
      if (lastActualQty != null) 'last_actual_qty': lastActualQty,
      if (condition != null) 'condition': condition,
      if (lastOpnameAt != null) 'last_opname_at': lastOpnameAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AssetsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? category,
    Value<String>? roomLocation,
    Value<int>? purchaseDate,
    Value<int>? purchasePriceIdr,
    Value<int>? expectedQty,
    Value<int>? lastActualQty,
    Value<String>? condition,
    Value<int?>? lastOpnameAt,
    Value<String>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return AssetsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      roomLocation: roomLocation ?? this.roomLocation,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      purchasePriceIdr: purchasePriceIdr ?? this.purchasePriceIdr,
      expectedQty: expectedQty ?? this.expectedQty,
      lastActualQty: lastActualQty ?? this.lastActualQty,
      condition: condition ?? this.condition,
      lastOpnameAt: lastOpnameAt ?? this.lastOpnameAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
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
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (roomLocation.present) {
      map['room_location'] = Variable<String>(roomLocation.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<int>(purchaseDate.value);
    }
    if (purchasePriceIdr.present) {
      map['purchase_price_idr'] = Variable<int>(purchasePriceIdr.value);
    }
    if (expectedQty.present) {
      map['expected_qty'] = Variable<int>(expectedQty.value);
    }
    if (lastActualQty.present) {
      map['last_actual_qty'] = Variable<int>(lastActualQty.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (lastOpnameAt.present) {
      map['last_opname_at'] = Variable<int>(lastOpnameAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AssetsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('roomLocation: $roomLocation, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('purchasePriceIdr: $purchasePriceIdr, ')
          ..write('expectedQty: $expectedQty, ')
          ..write('lastActualQty: $lastActualQty, ')
          ..write('condition: $condition, ')
          ..write('lastOpnameAt: $lastOpnameAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StockOpnameSessionsTable extends StockOpnameSessions
    with TableInfo<$StockOpnameSessionsTable, StockOpnameSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockOpnameSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionDateMeta = const VerificationMeta(
    'sessionDate',
  );
  @override
  late final GeneratedColumn<int> sessionDate = GeneratedColumn<int>(
    'session_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomFilterMeta = const VerificationMeta(
    'roomFilter',
  );
  @override
  late final GeneratedColumn<String> roomFilter = GeneratedColumn<String>(
    'room_filter',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draft'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    sessionDate,
    roomFilter,
    status,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_opname_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<StockOpnameSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('session_date')) {
      context.handle(
        _sessionDateMeta,
        sessionDate.isAcceptableOrUnknown(
          data['session_date']!,
          _sessionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sessionDateMeta);
    }
    if (data.containsKey('room_filter')) {
      context.handle(
        _roomFilterMeta,
        roomFilter.isAcceptableOrUnknown(data['room_filter']!, _roomFilterMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StockOpnameSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockOpnameSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      sessionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_date'],
      )!,
      roomFilter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_filter'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $StockOpnameSessionsTable createAlias(String alias) {
    return $StockOpnameSessionsTable(attachedDatabase, alias);
  }
}

class StockOpnameSession extends DataClass
    implements Insertable<StockOpnameSession> {
  final String id;
  final String title;
  final int sessionDate;
  final String? roomFilter;
  final String status;
  final String note;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const StockOpnameSession({
    required this.id,
    required this.title,
    required this.sessionDate,
    this.roomFilter,
    required this.status,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['session_date'] = Variable<int>(sessionDate);
    if (!nullToAbsent || roomFilter != null) {
      map['room_filter'] = Variable<String>(roomFilter);
    }
    map['status'] = Variable<String>(status);
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  StockOpnameSessionsCompanion toCompanion(bool nullToAbsent) {
    return StockOpnameSessionsCompanion(
      id: Value(id),
      title: Value(title),
      sessionDate: Value(sessionDate),
      roomFilter: roomFilter == null && nullToAbsent
          ? const Value.absent()
          : Value(roomFilter),
      status: Value(status),
      note: Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory StockOpnameSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockOpnameSession(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      sessionDate: serializer.fromJson<int>(json['sessionDate']),
      roomFilter: serializer.fromJson<String?>(json['roomFilter']),
      status: serializer.fromJson<String>(json['status']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'sessionDate': serializer.toJson<int>(sessionDate),
      'roomFilter': serializer.toJson<String?>(roomFilter),
      'status': serializer.toJson<String>(status),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  StockOpnameSession copyWith({
    String? id,
    String? title,
    int? sessionDate,
    Value<String?> roomFilter = const Value.absent(),
    String? status,
    String? note,
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => StockOpnameSession(
    id: id ?? this.id,
    title: title ?? this.title,
    sessionDate: sessionDate ?? this.sessionDate,
    roomFilter: roomFilter.present ? roomFilter.value : this.roomFilter,
    status: status ?? this.status,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  StockOpnameSession copyWithCompanion(StockOpnameSessionsCompanion data) {
    return StockOpnameSession(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      sessionDate: data.sessionDate.present
          ? data.sessionDate.value
          : this.sessionDate,
      roomFilter: data.roomFilter.present
          ? data.roomFilter.value
          : this.roomFilter,
      status: data.status.present ? data.status.value : this.status,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockOpnameSession(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('roomFilter: $roomFilter, ')
          ..write('status: $status, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    sessionDate,
    roomFilter,
    status,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockOpnameSession &&
          other.id == this.id &&
          other.title == this.title &&
          other.sessionDate == this.sessionDate &&
          other.roomFilter == this.roomFilter &&
          other.status == this.status &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class StockOpnameSessionsCompanion extends UpdateCompanion<StockOpnameSession> {
  final Value<String> id;
  final Value<String> title;
  final Value<int> sessionDate;
  final Value<String?> roomFilter;
  final Value<String> status;
  final Value<String> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const StockOpnameSessionsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.sessionDate = const Value.absent(),
    this.roomFilter = const Value.absent(),
    this.status = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StockOpnameSessionsCompanion.insert({
    required String id,
    required String title,
    required int sessionDate,
    this.roomFilter = const Value.absent(),
    this.status = const Value.absent(),
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       sessionDate = Value(sessionDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<StockOpnameSession> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? sessionDate,
    Expression<String>? roomFilter,
    Expression<String>? status,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (sessionDate != null) 'session_date': sessionDate,
      if (roomFilter != null) 'room_filter': roomFilter,
      if (status != null) 'status': status,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StockOpnameSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<int>? sessionDate,
    Value<String?>? roomFilter,
    Value<String>? status,
    Value<String>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return StockOpnameSessionsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      sessionDate: sessionDate ?? this.sessionDate,
      roomFilter: roomFilter ?? this.roomFilter,
      status: status ?? this.status,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (sessionDate.present) {
      map['session_date'] = Variable<int>(sessionDate.value);
    }
    if (roomFilter.present) {
      map['room_filter'] = Variable<String>(roomFilter.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockOpnameSessionsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('sessionDate: $sessionDate, ')
          ..write('roomFilter: $roomFilter, ')
          ..write('status: $status, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StockOpnameItemsTable extends StockOpnameItems
    with TableInfo<$StockOpnameItemsTable, StockOpnameItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockOpnameItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _assetIdMeta = const VerificationMeta(
    'assetId',
  );
  @override
  late final GeneratedColumn<String> assetId = GeneratedColumn<String>(
    'asset_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedQtyMeta = const VerificationMeta(
    'expectedQty',
  );
  @override
  late final GeneratedColumn<int> expectedQty = GeneratedColumn<int>(
    'expected_qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actualQtyMeta = const VerificationMeta(
    'actualQty',
  );
  @override
  late final GeneratedColumn<int> actualQty = GeneratedColumn<int>(
    'actual_qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('baik'),
  );
  static const VerificationMeta _isCheckedMeta = const VerificationMeta(
    'isChecked',
  );
  @override
  late final GeneratedColumn<bool> isChecked = GeneratedColumn<bool>(
    'is_checked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_checked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _checkedAtMeta = const VerificationMeta(
    'checkedAt',
  );
  @override
  late final GeneratedColumn<int> checkedAt = GeneratedColumn<int>(
    'checked_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    assetId,
    expectedQty,
    actualQty,
    condition,
    isChecked,
    checkedAt,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_opname_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<StockOpnameItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('asset_id')) {
      context.handle(
        _assetIdMeta,
        assetId.isAcceptableOrUnknown(data['asset_id']!, _assetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_assetIdMeta);
    }
    if (data.containsKey('expected_qty')) {
      context.handle(
        _expectedQtyMeta,
        expectedQty.isAcceptableOrUnknown(
          data['expected_qty']!,
          _expectedQtyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_expectedQtyMeta);
    }
    if (data.containsKey('actual_qty')) {
      context.handle(
        _actualQtyMeta,
        actualQty.isAcceptableOrUnknown(data['actual_qty']!, _actualQtyMeta),
      );
    } else if (isInserting) {
      context.missing(_actualQtyMeta);
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    }
    if (data.containsKey('is_checked')) {
      context.handle(
        _isCheckedMeta,
        isChecked.isAcceptableOrUnknown(data['is_checked']!, _isCheckedMeta),
      );
    }
    if (data.containsKey('checked_at')) {
      context.handle(
        _checkedAtMeta,
        checkedAt.isAcceptableOrUnknown(data['checked_at']!, _checkedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_checkedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StockOpnameItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockOpnameItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      assetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}asset_id'],
      )!,
      expectedQty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expected_qty'],
      )!,
      actualQty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_qty'],
      )!,
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      isChecked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_checked'],
      )!,
      checkedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}checked_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $StockOpnameItemsTable createAlias(String alias) {
    return $StockOpnameItemsTable(attachedDatabase, alias);
  }
}

class StockOpnameItem extends DataClass implements Insertable<StockOpnameItem> {
  final String id;
  final String sessionId;
  final String assetId;
  final int expectedQty;
  final int actualQty;
  final String condition;
  final bool isChecked;
  final int checkedAt;
  final String note;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const StockOpnameItem({
    required this.id,
    required this.sessionId,
    required this.assetId,
    required this.expectedQty,
    required this.actualQty,
    required this.condition,
    required this.isChecked,
    required this.checkedAt,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['asset_id'] = Variable<String>(assetId);
    map['expected_qty'] = Variable<int>(expectedQty);
    map['actual_qty'] = Variable<int>(actualQty);
    map['condition'] = Variable<String>(condition);
    map['is_checked'] = Variable<bool>(isChecked);
    map['checked_at'] = Variable<int>(checkedAt);
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  StockOpnameItemsCompanion toCompanion(bool nullToAbsent) {
    return StockOpnameItemsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      assetId: Value(assetId),
      expectedQty: Value(expectedQty),
      actualQty: Value(actualQty),
      condition: Value(condition),
      isChecked: Value(isChecked),
      checkedAt: Value(checkedAt),
      note: Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory StockOpnameItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockOpnameItem(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      assetId: serializer.fromJson<String>(json['assetId']),
      expectedQty: serializer.fromJson<int>(json['expectedQty']),
      actualQty: serializer.fromJson<int>(json['actualQty']),
      condition: serializer.fromJson<String>(json['condition']),
      isChecked: serializer.fromJson<bool>(json['isChecked']),
      checkedAt: serializer.fromJson<int>(json['checkedAt']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'assetId': serializer.toJson<String>(assetId),
      'expectedQty': serializer.toJson<int>(expectedQty),
      'actualQty': serializer.toJson<int>(actualQty),
      'condition': serializer.toJson<String>(condition),
      'isChecked': serializer.toJson<bool>(isChecked),
      'checkedAt': serializer.toJson<int>(checkedAt),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  StockOpnameItem copyWith({
    String? id,
    String? sessionId,
    String? assetId,
    int? expectedQty,
    int? actualQty,
    String? condition,
    bool? isChecked,
    int? checkedAt,
    String? note,
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => StockOpnameItem(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    assetId: assetId ?? this.assetId,
    expectedQty: expectedQty ?? this.expectedQty,
    actualQty: actualQty ?? this.actualQty,
    condition: condition ?? this.condition,
    isChecked: isChecked ?? this.isChecked,
    checkedAt: checkedAt ?? this.checkedAt,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  StockOpnameItem copyWithCompanion(StockOpnameItemsCompanion data) {
    return StockOpnameItem(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      assetId: data.assetId.present ? data.assetId.value : this.assetId,
      expectedQty: data.expectedQty.present
          ? data.expectedQty.value
          : this.expectedQty,
      actualQty: data.actualQty.present ? data.actualQty.value : this.actualQty,
      condition: data.condition.present ? data.condition.value : this.condition,
      isChecked: data.isChecked.present ? data.isChecked.value : this.isChecked,
      checkedAt: data.checkedAt.present ? data.checkedAt.value : this.checkedAt,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockOpnameItem(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('assetId: $assetId, ')
          ..write('expectedQty: $expectedQty, ')
          ..write('actualQty: $actualQty, ')
          ..write('condition: $condition, ')
          ..write('isChecked: $isChecked, ')
          ..write('checkedAt: $checkedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    assetId,
    expectedQty,
    actualQty,
    condition,
    isChecked,
    checkedAt,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockOpnameItem &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.assetId == this.assetId &&
          other.expectedQty == this.expectedQty &&
          other.actualQty == this.actualQty &&
          other.condition == this.condition &&
          other.isChecked == this.isChecked &&
          other.checkedAt == this.checkedAt &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class StockOpnameItemsCompanion extends UpdateCompanion<StockOpnameItem> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<String> assetId;
  final Value<int> expectedQty;
  final Value<int> actualQty;
  final Value<String> condition;
  final Value<bool> isChecked;
  final Value<int> checkedAt;
  final Value<String> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const StockOpnameItemsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.assetId = const Value.absent(),
    this.expectedQty = const Value.absent(),
    this.actualQty = const Value.absent(),
    this.condition = const Value.absent(),
    this.isChecked = const Value.absent(),
    this.checkedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StockOpnameItemsCompanion.insert({
    required String id,
    required String sessionId,
    required String assetId,
    required int expectedQty,
    required int actualQty,
    this.condition = const Value.absent(),
    this.isChecked = const Value.absent(),
    required int checkedAt,
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       assetId = Value(assetId),
       expectedQty = Value(expectedQty),
       actualQty = Value(actualQty),
       checkedAt = Value(checkedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<StockOpnameItem> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<String>? assetId,
    Expression<int>? expectedQty,
    Expression<int>? actualQty,
    Expression<String>? condition,
    Expression<bool>? isChecked,
    Expression<int>? checkedAt,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (assetId != null) 'asset_id': assetId,
      if (expectedQty != null) 'expected_qty': expectedQty,
      if (actualQty != null) 'actual_qty': actualQty,
      if (condition != null) 'condition': condition,
      if (isChecked != null) 'is_checked': isChecked,
      if (checkedAt != null) 'checked_at': checkedAt,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StockOpnameItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<String>? assetId,
    Value<int>? expectedQty,
    Value<int>? actualQty,
    Value<String>? condition,
    Value<bool>? isChecked,
    Value<int>? checkedAt,
    Value<String>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return StockOpnameItemsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      assetId: assetId ?? this.assetId,
      expectedQty: expectedQty ?? this.expectedQty,
      actualQty: actualQty ?? this.actualQty,
      condition: condition ?? this.condition,
      isChecked: isChecked ?? this.isChecked,
      checkedAt: checkedAt ?? this.checkedAt,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (assetId.present) {
      map['asset_id'] = Variable<String>(assetId.value);
    }
    if (expectedQty.present) {
      map['expected_qty'] = Variable<int>(expectedQty.value);
    }
    if (actualQty.present) {
      map['actual_qty'] = Variable<int>(actualQty.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (isChecked.present) {
      map['is_checked'] = Variable<bool>(isChecked.value);
    }
    if (checkedAt.present) {
      map['checked_at'] = Variable<int>(checkedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockOpnameItemsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('assetId: $assetId, ')
          ..write('expectedQty: $expectedQty, ')
          ..write('actualQty: $actualQty, ')
          ..write('condition: $condition, ')
          ..write('isChecked: $isChecked, ')
          ..write('checkedAt: $checkedAt, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehiclesTable extends Vehicles with TableInfo<$VehiclesTable, Vehicle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _vehicleTypeMeta = const VerificationMeta(
    'vehicleType',
  );
  @override
  late final GeneratedColumn<String> vehicleType = GeneratedColumn<String>(
    'vehicle_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plateNumberMeta = const VerificationMeta(
    'plateNumber',
  );
  @override
  late final GeneratedColumn<String> plateNumber = GeneratedColumn<String>(
    'plate_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _brandModelMeta = const VerificationMeta(
    'brandModel',
  );
  @override
  late final GeneratedColumn<String> brandModel = GeneratedColumn<String>(
    'brand_model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2024),
  );
  static const VerificationMeta _initialOdometerKmMeta = const VerificationMeta(
    'initialOdometerKm',
  );
  @override
  late final GeneratedColumn<int> initialOdometerKm = GeneratedColumn<int>(
    'initial_odometer_km',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currentOdometerKmMeta = const VerificationMeta(
    'currentOdometerKm',
  );
  @override
  late final GeneratedColumn<int> currentOdometerKm = GeneratedColumn<int>(
    'current_odometer_km',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _annualTaxDueDateMeta = const VerificationMeta(
    'annualTaxDueDate',
  );
  @override
  late final GeneratedColumn<int> annualTaxDueDate = GeneratedColumn<int>(
    'annual_tax_due_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiveYearTaxDueDateMeta =
      const VerificationMeta('fiveYearTaxDueDate');
  @override
  late final GeneratedColumn<int> fiveYearTaxDueDate = GeneratedColumn<int>(
    'five_year_tax_due_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedTaxIdrMeta = const VerificationMeta(
    'estimatedTaxIdr',
  );
  @override
  late final GeneratedColumn<int> estimatedTaxIdr = GeneratedColumn<int>(
    'estimated_tax_idr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    vehicleType,
    plateNumber,
    brandModel,
    year,
    initialOdometerKm,
    currentOdometerKm,
    annualTaxDueDate,
    fiveYearTaxDueDate,
    estimatedTaxIdr,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Vehicle> instance, {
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
    if (data.containsKey('vehicle_type')) {
      context.handle(
        _vehicleTypeMeta,
        vehicleType.isAcceptableOrUnknown(
          data['vehicle_type']!,
          _vehicleTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vehicleTypeMeta);
    }
    if (data.containsKey('plate_number')) {
      context.handle(
        _plateNumberMeta,
        plateNumber.isAcceptableOrUnknown(
          data['plate_number']!,
          _plateNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plateNumberMeta);
    }
    if (data.containsKey('brand_model')) {
      context.handle(
        _brandModelMeta,
        brandModel.isAcceptableOrUnknown(data['brand_model']!, _brandModelMeta),
      );
    } else if (isInserting) {
      context.missing(_brandModelMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('initial_odometer_km')) {
      context.handle(
        _initialOdometerKmMeta,
        initialOdometerKm.isAcceptableOrUnknown(
          data['initial_odometer_km']!,
          _initialOdometerKmMeta,
        ),
      );
    }
    if (data.containsKey('current_odometer_km')) {
      context.handle(
        _currentOdometerKmMeta,
        currentOdometerKm.isAcceptableOrUnknown(
          data['current_odometer_km']!,
          _currentOdometerKmMeta,
        ),
      );
    }
    if (data.containsKey('annual_tax_due_date')) {
      context.handle(
        _annualTaxDueDateMeta,
        annualTaxDueDate.isAcceptableOrUnknown(
          data['annual_tax_due_date']!,
          _annualTaxDueDateMeta,
        ),
      );
    }
    if (data.containsKey('five_year_tax_due_date')) {
      context.handle(
        _fiveYearTaxDueDateMeta,
        fiveYearTaxDueDate.isAcceptableOrUnknown(
          data['five_year_tax_due_date']!,
          _fiveYearTaxDueDateMeta,
        ),
      );
    }
    if (data.containsKey('estimated_tax_idr')) {
      context.handle(
        _estimatedTaxIdrMeta,
        estimatedTaxIdr.isAcceptableOrUnknown(
          data['estimated_tax_idr']!,
          _estimatedTaxIdrMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Vehicle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Vehicle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      vehicleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_type'],
      )!,
      plateNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plate_number'],
      )!,
      brandModel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_model'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      initialOdometerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}initial_odometer_km'],
      )!,
      currentOdometerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_odometer_km'],
      )!,
      annualTaxDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}annual_tax_due_date'],
      ),
      fiveYearTaxDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}five_year_tax_due_date'],
      ),
      estimatedTaxIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_tax_idr'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $VehiclesTable createAlias(String alias) {
    return $VehiclesTable(attachedDatabase, alias);
  }
}

class Vehicle extends DataClass implements Insertable<Vehicle> {
  final String id;
  final String name;
  final String vehicleType;
  final String plateNumber;
  final String brandModel;
  final int year;
  final int initialOdometerKm;
  final int currentOdometerKm;
  final int? annualTaxDueDate;
  final int? fiveYearTaxDueDate;
  final int estimatedTaxIdr;
  final String note;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const Vehicle({
    required this.id,
    required this.name,
    required this.vehicleType,
    required this.plateNumber,
    required this.brandModel,
    required this.year,
    required this.initialOdometerKm,
    required this.currentOdometerKm,
    this.annualTaxDueDate,
    this.fiveYearTaxDueDate,
    required this.estimatedTaxIdr,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['vehicle_type'] = Variable<String>(vehicleType);
    map['plate_number'] = Variable<String>(plateNumber);
    map['brand_model'] = Variable<String>(brandModel);
    map['year'] = Variable<int>(year);
    map['initial_odometer_km'] = Variable<int>(initialOdometerKm);
    map['current_odometer_km'] = Variable<int>(currentOdometerKm);
    if (!nullToAbsent || annualTaxDueDate != null) {
      map['annual_tax_due_date'] = Variable<int>(annualTaxDueDate);
    }
    if (!nullToAbsent || fiveYearTaxDueDate != null) {
      map['five_year_tax_due_date'] = Variable<int>(fiveYearTaxDueDate);
    }
    map['estimated_tax_idr'] = Variable<int>(estimatedTaxIdr);
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      name: Value(name),
      vehicleType: Value(vehicleType),
      plateNumber: Value(plateNumber),
      brandModel: Value(brandModel),
      year: Value(year),
      initialOdometerKm: Value(initialOdometerKm),
      currentOdometerKm: Value(currentOdometerKm),
      annualTaxDueDate: annualTaxDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(annualTaxDueDate),
      fiveYearTaxDueDate: fiveYearTaxDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(fiveYearTaxDueDate),
      estimatedTaxIdr: Value(estimatedTaxIdr),
      note: Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory Vehicle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Vehicle(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      vehicleType: serializer.fromJson<String>(json['vehicleType']),
      plateNumber: serializer.fromJson<String>(json['plateNumber']),
      brandModel: serializer.fromJson<String>(json['brandModel']),
      year: serializer.fromJson<int>(json['year']),
      initialOdometerKm: serializer.fromJson<int>(json['initialOdometerKm']),
      currentOdometerKm: serializer.fromJson<int>(json['currentOdometerKm']),
      annualTaxDueDate: serializer.fromJson<int?>(json['annualTaxDueDate']),
      fiveYearTaxDueDate: serializer.fromJson<int?>(json['fiveYearTaxDueDate']),
      estimatedTaxIdr: serializer.fromJson<int>(json['estimatedTaxIdr']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'vehicleType': serializer.toJson<String>(vehicleType),
      'plateNumber': serializer.toJson<String>(plateNumber),
      'brandModel': serializer.toJson<String>(brandModel),
      'year': serializer.toJson<int>(year),
      'initialOdometerKm': serializer.toJson<int>(initialOdometerKm),
      'currentOdometerKm': serializer.toJson<int>(currentOdometerKm),
      'annualTaxDueDate': serializer.toJson<int?>(annualTaxDueDate),
      'fiveYearTaxDueDate': serializer.toJson<int?>(fiveYearTaxDueDate),
      'estimatedTaxIdr': serializer.toJson<int>(estimatedTaxIdr),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  Vehicle copyWith({
    String? id,
    String? name,
    String? vehicleType,
    String? plateNumber,
    String? brandModel,
    int? year,
    int? initialOdometerKm,
    int? currentOdometerKm,
    Value<int?> annualTaxDueDate = const Value.absent(),
    Value<int?> fiveYearTaxDueDate = const Value.absent(),
    int? estimatedTaxIdr,
    String? note,
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => Vehicle(
    id: id ?? this.id,
    name: name ?? this.name,
    vehicleType: vehicleType ?? this.vehicleType,
    plateNumber: plateNumber ?? this.plateNumber,
    brandModel: brandModel ?? this.brandModel,
    year: year ?? this.year,
    initialOdometerKm: initialOdometerKm ?? this.initialOdometerKm,
    currentOdometerKm: currentOdometerKm ?? this.currentOdometerKm,
    annualTaxDueDate: annualTaxDueDate.present
        ? annualTaxDueDate.value
        : this.annualTaxDueDate,
    fiveYearTaxDueDate: fiveYearTaxDueDate.present
        ? fiveYearTaxDueDate.value
        : this.fiveYearTaxDueDate,
    estimatedTaxIdr: estimatedTaxIdr ?? this.estimatedTaxIdr,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  Vehicle copyWithCompanion(VehiclesCompanion data) {
    return Vehicle(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      vehicleType: data.vehicleType.present
          ? data.vehicleType.value
          : this.vehicleType,
      plateNumber: data.plateNumber.present
          ? data.plateNumber.value
          : this.plateNumber,
      brandModel: data.brandModel.present
          ? data.brandModel.value
          : this.brandModel,
      year: data.year.present ? data.year.value : this.year,
      initialOdometerKm: data.initialOdometerKm.present
          ? data.initialOdometerKm.value
          : this.initialOdometerKm,
      currentOdometerKm: data.currentOdometerKm.present
          ? data.currentOdometerKm.value
          : this.currentOdometerKm,
      annualTaxDueDate: data.annualTaxDueDate.present
          ? data.annualTaxDueDate.value
          : this.annualTaxDueDate,
      fiveYearTaxDueDate: data.fiveYearTaxDueDate.present
          ? data.fiveYearTaxDueDate.value
          : this.fiveYearTaxDueDate,
      estimatedTaxIdr: data.estimatedTaxIdr.present
          ? data.estimatedTaxIdr.value
          : this.estimatedTaxIdr,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Vehicle(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('vehicleType: $vehicleType, ')
          ..write('plateNumber: $plateNumber, ')
          ..write('brandModel: $brandModel, ')
          ..write('year: $year, ')
          ..write('initialOdometerKm: $initialOdometerKm, ')
          ..write('currentOdometerKm: $currentOdometerKm, ')
          ..write('annualTaxDueDate: $annualTaxDueDate, ')
          ..write('fiveYearTaxDueDate: $fiveYearTaxDueDate, ')
          ..write('estimatedTaxIdr: $estimatedTaxIdr, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    vehicleType,
    plateNumber,
    brandModel,
    year,
    initialOdometerKm,
    currentOdometerKm,
    annualTaxDueDate,
    fiveYearTaxDueDate,
    estimatedTaxIdr,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Vehicle &&
          other.id == this.id &&
          other.name == this.name &&
          other.vehicleType == this.vehicleType &&
          other.plateNumber == this.plateNumber &&
          other.brandModel == this.brandModel &&
          other.year == this.year &&
          other.initialOdometerKm == this.initialOdometerKm &&
          other.currentOdometerKm == this.currentOdometerKm &&
          other.annualTaxDueDate == this.annualTaxDueDate &&
          other.fiveYearTaxDueDate == this.fiveYearTaxDueDate &&
          other.estimatedTaxIdr == this.estimatedTaxIdr &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class VehiclesCompanion extends UpdateCompanion<Vehicle> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> vehicleType;
  final Value<String> plateNumber;
  final Value<String> brandModel;
  final Value<int> year;
  final Value<int> initialOdometerKm;
  final Value<int> currentOdometerKm;
  final Value<int?> annualTaxDueDate;
  final Value<int?> fiveYearTaxDueDate;
  final Value<int> estimatedTaxIdr;
  final Value<String> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.vehicleType = const Value.absent(),
    this.plateNumber = const Value.absent(),
    this.brandModel = const Value.absent(),
    this.year = const Value.absent(),
    this.initialOdometerKm = const Value.absent(),
    this.currentOdometerKm = const Value.absent(),
    this.annualTaxDueDate = const Value.absent(),
    this.fiveYearTaxDueDate = const Value.absent(),
    this.estimatedTaxIdr = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehiclesCompanion.insert({
    required String id,
    required String name,
    required String vehicleType,
    required String plateNumber,
    required String brandModel,
    this.year = const Value.absent(),
    this.initialOdometerKm = const Value.absent(),
    this.currentOdometerKm = const Value.absent(),
    this.annualTaxDueDate = const Value.absent(),
    this.fiveYearTaxDueDate = const Value.absent(),
    this.estimatedTaxIdr = const Value.absent(),
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       vehicleType = Value(vehicleType),
       plateNumber = Value(plateNumber),
       brandModel = Value(brandModel),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<Vehicle> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? vehicleType,
    Expression<String>? plateNumber,
    Expression<String>? brandModel,
    Expression<int>? year,
    Expression<int>? initialOdometerKm,
    Expression<int>? currentOdometerKm,
    Expression<int>? annualTaxDueDate,
    Expression<int>? fiveYearTaxDueDate,
    Expression<int>? estimatedTaxIdr,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (vehicleType != null) 'vehicle_type': vehicleType,
      if (plateNumber != null) 'plate_number': plateNumber,
      if (brandModel != null) 'brand_model': brandModel,
      if (year != null) 'year': year,
      if (initialOdometerKm != null) 'initial_odometer_km': initialOdometerKm,
      if (currentOdometerKm != null) 'current_odometer_km': currentOdometerKm,
      if (annualTaxDueDate != null) 'annual_tax_due_date': annualTaxDueDate,
      if (fiveYearTaxDueDate != null)
        'five_year_tax_due_date': fiveYearTaxDueDate,
      if (estimatedTaxIdr != null) 'estimated_tax_idr': estimatedTaxIdr,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehiclesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? vehicleType,
    Value<String>? plateNumber,
    Value<String>? brandModel,
    Value<int>? year,
    Value<int>? initialOdometerKm,
    Value<int>? currentOdometerKm,
    Value<int?>? annualTaxDueDate,
    Value<int?>? fiveYearTaxDueDate,
    Value<int>? estimatedTaxIdr,
    Value<String>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      vehicleType: vehicleType ?? this.vehicleType,
      plateNumber: plateNumber ?? this.plateNumber,
      brandModel: brandModel ?? this.brandModel,
      year: year ?? this.year,
      initialOdometerKm: initialOdometerKm ?? this.initialOdometerKm,
      currentOdometerKm: currentOdometerKm ?? this.currentOdometerKm,
      annualTaxDueDate: annualTaxDueDate ?? this.annualTaxDueDate,
      fiveYearTaxDueDate: fiveYearTaxDueDate ?? this.fiveYearTaxDueDate,
      estimatedTaxIdr: estimatedTaxIdr ?? this.estimatedTaxIdr,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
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
    if (vehicleType.present) {
      map['vehicle_type'] = Variable<String>(vehicleType.value);
    }
    if (plateNumber.present) {
      map['plate_number'] = Variable<String>(plateNumber.value);
    }
    if (brandModel.present) {
      map['brand_model'] = Variable<String>(brandModel.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (initialOdometerKm.present) {
      map['initial_odometer_km'] = Variable<int>(initialOdometerKm.value);
    }
    if (currentOdometerKm.present) {
      map['current_odometer_km'] = Variable<int>(currentOdometerKm.value);
    }
    if (annualTaxDueDate.present) {
      map['annual_tax_due_date'] = Variable<int>(annualTaxDueDate.value);
    }
    if (fiveYearTaxDueDate.present) {
      map['five_year_tax_due_date'] = Variable<int>(fiveYearTaxDueDate.value);
    }
    if (estimatedTaxIdr.present) {
      map['estimated_tax_idr'] = Variable<int>(estimatedTaxIdr.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('vehicleType: $vehicleType, ')
          ..write('plateNumber: $plateNumber, ')
          ..write('brandModel: $brandModel, ')
          ..write('year: $year, ')
          ..write('initialOdometerKm: $initialOdometerKm, ')
          ..write('currentOdometerKm: $currentOdometerKm, ')
          ..write('annualTaxDueDate: $annualTaxDueDate, ')
          ..write('fiveYearTaxDueDate: $fiveYearTaxDueDate, ')
          ..write('estimatedTaxIdr: $estimatedTaxIdr, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehicleLogsTable extends VehicleLogs
    with TableInfo<$VehicleLogsTable, VehicleLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _logTypeMeta = const VerificationMeta(
    'logType',
  );
  @override
  late final GeneratedColumn<String> logType = GeneratedColumn<String>(
    'log_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _componentPointMeta = const VerificationMeta(
    'componentPoint',
  );
  @override
  late final GeneratedColumn<String> componentPoint = GeneratedColumn<String>(
    'component_point',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customCategoryLabelMeta =
      const VerificationMeta('customCategoryLabel');
  @override
  late final GeneratedColumn<String> customCategoryLabel =
      GeneratedColumn<String>(
        'custom_category_label',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _serviceDateMeta = const VerificationMeta(
    'serviceDate',
  );
  @override
  late final GeneratedColumn<int> serviceDate = GeneratedColumn<int>(
    'service_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerKmMeta = const VerificationMeta(
    'odometerKm',
  );
  @override
  late final GeneratedColumn<int> odometerKm = GeneratedColumn<int>(
    'odometer_km',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fuelLitresMeta = const VerificationMeta(
    'fuelLitres',
  );
  @override
  late final GeneratedColumn<double> fuelLitres = GeneratedColumn<double>(
    'fuel_litres',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pricePerLitreIdrMeta = const VerificationMeta(
    'pricePerLitreIdr',
  );
  @override
  late final GeneratedColumn<int> pricePerLitreIdr = GeneratedColumn<int>(
    'price_per_litre_idr',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFullTankMeta = const VerificationMeta(
    'isFullTank',
  );
  @override
  late final GeneratedColumn<bool> isFullTank = GeneratedColumn<bool>(
    'is_full_tank',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_full_tank" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _calculatedKmPerLitreMeta =
      const VerificationMeta('calculatedKmPerLitre');
  @override
  late final GeneratedColumn<double> calculatedKmPerLitre =
      GeneratedColumn<double>(
        'calculated_km_per_litre',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _totalCostIdrMeta = const VerificationMeta(
    'totalCostIdr',
  );
  @override
  late final GeneratedColumn<int> totalCostIdr = GeneratedColumn<int>(
    'total_cost_idr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _walletIdMeta = const VerificationMeta(
    'walletId',
  );
  @override
  late final GeneratedColumn<String> walletId = GeneratedColumn<String>(
    'wallet_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextDueDateMeta = const VerificationMeta(
    'nextDueDate',
  );
  @override
  late final GeneratedColumn<int> nextDueDate = GeneratedColumn<int>(
    'next_due_date',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextDueOdometerKmMeta = const VerificationMeta(
    'nextDueOdometerKm',
  );
  @override
  late final GeneratedColumn<int> nextDueOdometerKm = GeneratedColumn<int>(
    'next_due_odometer_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextDueEngineHoursMeta =
      const VerificationMeta('nextDueEngineHours');
  @override
  late final GeneratedColumn<double> nextDueEngineHours =
      GeneratedColumn<double>(
        'next_due_engine_hours',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _oilTopUpLitresMeta = const VerificationMeta(
    'oilTopUpLitres',
  );
  @override
  late final GeneratedColumn<double> oilTopUpLitres = GeneratedColumn<double>(
    'oil_top_up_litres',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _oilLevelStatusMeta = const VerificationMeta(
    'oilLevelStatus',
  );
  @override
  late final GeneratedColumn<String> oilLevelStatus = GeneratedColumn<String>(
    'oil_level_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isScheduleResolvedMeta =
      const VerificationMeta('isScheduleResolved');
  @override
  late final GeneratedColumn<bool> isScheduleResolved = GeneratedColumn<bool>(
    'is_schedule_resolved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_schedule_resolved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    logType,
    componentPoint,
    customCategoryLabel,
    serviceDate,
    odometerKm,
    fuelLitres,
    pricePerLitreIdr,
    isFullTank,
    calculatedKmPerLitre,
    totalCostIdr,
    walletId,
    nextDueDate,
    nextDueOdometerKm,
    nextDueEngineHours,
    oilTopUpLitres,
    oilLevelStatus,
    isScheduleResolved,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('log_type')) {
      context.handle(
        _logTypeMeta,
        logType.isAcceptableOrUnknown(data['log_type']!, _logTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_logTypeMeta);
    }
    if (data.containsKey('component_point')) {
      context.handle(
        _componentPointMeta,
        componentPoint.isAcceptableOrUnknown(
          data['component_point']!,
          _componentPointMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_componentPointMeta);
    }
    if (data.containsKey('custom_category_label')) {
      context.handle(
        _customCategoryLabelMeta,
        customCategoryLabel.isAcceptableOrUnknown(
          data['custom_category_label']!,
          _customCategoryLabelMeta,
        ),
      );
    }
    if (data.containsKey('service_date')) {
      context.handle(
        _serviceDateMeta,
        serviceDate.isAcceptableOrUnknown(
          data['service_date']!,
          _serviceDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serviceDateMeta);
    }
    if (data.containsKey('odometer_km')) {
      context.handle(
        _odometerKmMeta,
        odometerKm.isAcceptableOrUnknown(data['odometer_km']!, _odometerKmMeta),
      );
    } else if (isInserting) {
      context.missing(_odometerKmMeta);
    }
    if (data.containsKey('fuel_litres')) {
      context.handle(
        _fuelLitresMeta,
        fuelLitres.isAcceptableOrUnknown(data['fuel_litres']!, _fuelLitresMeta),
      );
    }
    if (data.containsKey('price_per_litre_idr')) {
      context.handle(
        _pricePerLitreIdrMeta,
        pricePerLitreIdr.isAcceptableOrUnknown(
          data['price_per_litre_idr']!,
          _pricePerLitreIdrMeta,
        ),
      );
    }
    if (data.containsKey('is_full_tank')) {
      context.handle(
        _isFullTankMeta,
        isFullTank.isAcceptableOrUnknown(
          data['is_full_tank']!,
          _isFullTankMeta,
        ),
      );
    }
    if (data.containsKey('calculated_km_per_litre')) {
      context.handle(
        _calculatedKmPerLitreMeta,
        calculatedKmPerLitre.isAcceptableOrUnknown(
          data['calculated_km_per_litre']!,
          _calculatedKmPerLitreMeta,
        ),
      );
    }
    if (data.containsKey('total_cost_idr')) {
      context.handle(
        _totalCostIdrMeta,
        totalCostIdr.isAcceptableOrUnknown(
          data['total_cost_idr']!,
          _totalCostIdrMeta,
        ),
      );
    }
    if (data.containsKey('wallet_id')) {
      context.handle(
        _walletIdMeta,
        walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta),
      );
    }
    if (data.containsKey('next_due_date')) {
      context.handle(
        _nextDueDateMeta,
        nextDueDate.isAcceptableOrUnknown(
          data['next_due_date']!,
          _nextDueDateMeta,
        ),
      );
    }
    if (data.containsKey('next_due_odometer_km')) {
      context.handle(
        _nextDueOdometerKmMeta,
        nextDueOdometerKm.isAcceptableOrUnknown(
          data['next_due_odometer_km']!,
          _nextDueOdometerKmMeta,
        ),
      );
    }
    if (data.containsKey('next_due_engine_hours')) {
      context.handle(
        _nextDueEngineHoursMeta,
        nextDueEngineHours.isAcceptableOrUnknown(
          data['next_due_engine_hours']!,
          _nextDueEngineHoursMeta,
        ),
      );
    }
    if (data.containsKey('oil_top_up_litres')) {
      context.handle(
        _oilTopUpLitresMeta,
        oilTopUpLitres.isAcceptableOrUnknown(
          data['oil_top_up_litres']!,
          _oilTopUpLitresMeta,
        ),
      );
    }
    if (data.containsKey('oil_level_status')) {
      context.handle(
        _oilLevelStatusMeta,
        oilLevelStatus.isAcceptableOrUnknown(
          data['oil_level_status']!,
          _oilLevelStatusMeta,
        ),
      );
    }
    if (data.containsKey('is_schedule_resolved')) {
      context.handle(
        _isScheduleResolvedMeta,
        isScheduleResolved.isAcceptableOrUnknown(
          data['is_schedule_resolved']!,
          _isScheduleResolvedMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      logType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}log_type'],
      )!,
      componentPoint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}component_point'],
      )!,
      customCategoryLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_category_label'],
      ),
      serviceDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}service_date'],
      )!,
      odometerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_km'],
      )!,
      fuelLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fuel_litres'],
      ),
      pricePerLitreIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_per_litre_idr'],
      ),
      isFullTank: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_full_tank'],
      )!,
      calculatedKmPerLitre: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calculated_km_per_litre'],
      ),
      totalCostIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_cost_idr'],
      )!,
      walletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wallet_id'],
      ),
      nextDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_due_date'],
      ),
      nextDueOdometerKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_due_odometer_km'],
      ),
      nextDueEngineHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}next_due_engine_hours'],
      ),
      oilTopUpLitres: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}oil_top_up_litres'],
      ),
      oilLevelStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oil_level_status'],
      ),
      isScheduleResolved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_schedule_resolved'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $VehicleLogsTable createAlias(String alias) {
    return $VehicleLogsTable(attachedDatabase, alias);
  }
}

class VehicleLog extends DataClass implements Insertable<VehicleLog> {
  final String id;
  final String vehicleId;
  final String logType;
  final String componentPoint;
  final String? customCategoryLabel;
  final int serviceDate;
  final int odometerKm;
  final double? fuelLitres;
  final int? pricePerLitreIdr;
  final bool isFullTank;
  final double? calculatedKmPerLitre;
  final int totalCostIdr;
  final String? walletId;
  final int? nextDueDate;
  final int? nextDueOdometerKm;
  final double? nextDueEngineHours;
  final double? oilTopUpLitres;
  final String? oilLevelStatus;
  final bool isScheduleResolved;
  final String note;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const VehicleLog({
    required this.id,
    required this.vehicleId,
    required this.logType,
    required this.componentPoint,
    this.customCategoryLabel,
    required this.serviceDate,
    required this.odometerKm,
    this.fuelLitres,
    this.pricePerLitreIdr,
    required this.isFullTank,
    this.calculatedKmPerLitre,
    required this.totalCostIdr,
    this.walletId,
    this.nextDueDate,
    this.nextDueOdometerKm,
    this.nextDueEngineHours,
    this.oilTopUpLitres,
    this.oilLevelStatus,
    required this.isScheduleResolved,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['log_type'] = Variable<String>(logType);
    map['component_point'] = Variable<String>(componentPoint);
    if (!nullToAbsent || customCategoryLabel != null) {
      map['custom_category_label'] = Variable<String>(customCategoryLabel);
    }
    map['service_date'] = Variable<int>(serviceDate);
    map['odometer_km'] = Variable<int>(odometerKm);
    if (!nullToAbsent || fuelLitres != null) {
      map['fuel_litres'] = Variable<double>(fuelLitres);
    }
    if (!nullToAbsent || pricePerLitreIdr != null) {
      map['price_per_litre_idr'] = Variable<int>(pricePerLitreIdr);
    }
    map['is_full_tank'] = Variable<bool>(isFullTank);
    if (!nullToAbsent || calculatedKmPerLitre != null) {
      map['calculated_km_per_litre'] = Variable<double>(calculatedKmPerLitre);
    }
    map['total_cost_idr'] = Variable<int>(totalCostIdr);
    if (!nullToAbsent || walletId != null) {
      map['wallet_id'] = Variable<String>(walletId);
    }
    if (!nullToAbsent || nextDueDate != null) {
      map['next_due_date'] = Variable<int>(nextDueDate);
    }
    if (!nullToAbsent || nextDueOdometerKm != null) {
      map['next_due_odometer_km'] = Variable<int>(nextDueOdometerKm);
    }
    if (!nullToAbsent || nextDueEngineHours != null) {
      map['next_due_engine_hours'] = Variable<double>(nextDueEngineHours);
    }
    if (!nullToAbsent || oilTopUpLitres != null) {
      map['oil_top_up_litres'] = Variable<double>(oilTopUpLitres);
    }
    if (!nullToAbsent || oilLevelStatus != null) {
      map['oil_level_status'] = Variable<String>(oilLevelStatus);
    }
    map['is_schedule_resolved'] = Variable<bool>(isScheduleResolved);
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  VehicleLogsCompanion toCompanion(bool nullToAbsent) {
    return VehicleLogsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      logType: Value(logType),
      componentPoint: Value(componentPoint),
      customCategoryLabel: customCategoryLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(customCategoryLabel),
      serviceDate: Value(serviceDate),
      odometerKm: Value(odometerKm),
      fuelLitres: fuelLitres == null && nullToAbsent
          ? const Value.absent()
          : Value(fuelLitres),
      pricePerLitreIdr: pricePerLitreIdr == null && nullToAbsent
          ? const Value.absent()
          : Value(pricePerLitreIdr),
      isFullTank: Value(isFullTank),
      calculatedKmPerLitre: calculatedKmPerLitre == null && nullToAbsent
          ? const Value.absent()
          : Value(calculatedKmPerLitre),
      totalCostIdr: Value(totalCostIdr),
      walletId: walletId == null && nullToAbsent
          ? const Value.absent()
          : Value(walletId),
      nextDueDate: nextDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(nextDueDate),
      nextDueOdometerKm: nextDueOdometerKm == null && nullToAbsent
          ? const Value.absent()
          : Value(nextDueOdometerKm),
      nextDueEngineHours: nextDueEngineHours == null && nullToAbsent
          ? const Value.absent()
          : Value(nextDueEngineHours),
      oilTopUpLitres: oilTopUpLitres == null && nullToAbsent
          ? const Value.absent()
          : Value(oilTopUpLitres),
      oilLevelStatus: oilLevelStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(oilLevelStatus),
      isScheduleResolved: Value(isScheduleResolved),
      note: Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory VehicleLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleLog(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      logType: serializer.fromJson<String>(json['logType']),
      componentPoint: serializer.fromJson<String>(json['componentPoint']),
      customCategoryLabel: serializer.fromJson<String?>(
        json['customCategoryLabel'],
      ),
      serviceDate: serializer.fromJson<int>(json['serviceDate']),
      odometerKm: serializer.fromJson<int>(json['odometerKm']),
      fuelLitres: serializer.fromJson<double?>(json['fuelLitres']),
      pricePerLitreIdr: serializer.fromJson<int?>(json['pricePerLitreIdr']),
      isFullTank: serializer.fromJson<bool>(json['isFullTank']),
      calculatedKmPerLitre: serializer.fromJson<double?>(
        json['calculatedKmPerLitre'],
      ),
      totalCostIdr: serializer.fromJson<int>(json['totalCostIdr']),
      walletId: serializer.fromJson<String?>(json['walletId']),
      nextDueDate: serializer.fromJson<int?>(json['nextDueDate']),
      nextDueOdometerKm: serializer.fromJson<int?>(json['nextDueOdometerKm']),
      nextDueEngineHours: serializer.fromJson<double?>(
        json['nextDueEngineHours'],
      ),
      oilTopUpLitres: serializer.fromJson<double?>(json['oilTopUpLitres']),
      oilLevelStatus: serializer.fromJson<String?>(json['oilLevelStatus']),
      isScheduleResolved: serializer.fromJson<bool>(json['isScheduleResolved']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'logType': serializer.toJson<String>(logType),
      'componentPoint': serializer.toJson<String>(componentPoint),
      'customCategoryLabel': serializer.toJson<String?>(customCategoryLabel),
      'serviceDate': serializer.toJson<int>(serviceDate),
      'odometerKm': serializer.toJson<int>(odometerKm),
      'fuelLitres': serializer.toJson<double?>(fuelLitres),
      'pricePerLitreIdr': serializer.toJson<int?>(pricePerLitreIdr),
      'isFullTank': serializer.toJson<bool>(isFullTank),
      'calculatedKmPerLitre': serializer.toJson<double?>(calculatedKmPerLitre),
      'totalCostIdr': serializer.toJson<int>(totalCostIdr),
      'walletId': serializer.toJson<String?>(walletId),
      'nextDueDate': serializer.toJson<int?>(nextDueDate),
      'nextDueOdometerKm': serializer.toJson<int?>(nextDueOdometerKm),
      'nextDueEngineHours': serializer.toJson<double?>(nextDueEngineHours),
      'oilTopUpLitres': serializer.toJson<double?>(oilTopUpLitres),
      'oilLevelStatus': serializer.toJson<String?>(oilLevelStatus),
      'isScheduleResolved': serializer.toJson<bool>(isScheduleResolved),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  VehicleLog copyWith({
    String? id,
    String? vehicleId,
    String? logType,
    String? componentPoint,
    Value<String?> customCategoryLabel = const Value.absent(),
    int? serviceDate,
    int? odometerKm,
    Value<double?> fuelLitres = const Value.absent(),
    Value<int?> pricePerLitreIdr = const Value.absent(),
    bool? isFullTank,
    Value<double?> calculatedKmPerLitre = const Value.absent(),
    int? totalCostIdr,
    Value<String?> walletId = const Value.absent(),
    Value<int?> nextDueDate = const Value.absent(),
    Value<int?> nextDueOdometerKm = const Value.absent(),
    Value<double?> nextDueEngineHours = const Value.absent(),
    Value<double?> oilTopUpLitres = const Value.absent(),
    Value<String?> oilLevelStatus = const Value.absent(),
    bool? isScheduleResolved,
    String? note,
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => VehicleLog(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    logType: logType ?? this.logType,
    componentPoint: componentPoint ?? this.componentPoint,
    customCategoryLabel: customCategoryLabel.present
        ? customCategoryLabel.value
        : this.customCategoryLabel,
    serviceDate: serviceDate ?? this.serviceDate,
    odometerKm: odometerKm ?? this.odometerKm,
    fuelLitres: fuelLitres.present ? fuelLitres.value : this.fuelLitres,
    pricePerLitreIdr: pricePerLitreIdr.present
        ? pricePerLitreIdr.value
        : this.pricePerLitreIdr,
    isFullTank: isFullTank ?? this.isFullTank,
    calculatedKmPerLitre: calculatedKmPerLitre.present
        ? calculatedKmPerLitre.value
        : this.calculatedKmPerLitre,
    totalCostIdr: totalCostIdr ?? this.totalCostIdr,
    walletId: walletId.present ? walletId.value : this.walletId,
    nextDueDate: nextDueDate.present ? nextDueDate.value : this.nextDueDate,
    nextDueOdometerKm: nextDueOdometerKm.present
        ? nextDueOdometerKm.value
        : this.nextDueOdometerKm,
    nextDueEngineHours: nextDueEngineHours.present
        ? nextDueEngineHours.value
        : this.nextDueEngineHours,
    oilTopUpLitres: oilTopUpLitres.present
        ? oilTopUpLitres.value
        : this.oilTopUpLitres,
    oilLevelStatus: oilLevelStatus.present
        ? oilLevelStatus.value
        : this.oilLevelStatus,
    isScheduleResolved: isScheduleResolved ?? this.isScheduleResolved,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  VehicleLog copyWithCompanion(VehicleLogsCompanion data) {
    return VehicleLog(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      logType: data.logType.present ? data.logType.value : this.logType,
      componentPoint: data.componentPoint.present
          ? data.componentPoint.value
          : this.componentPoint,
      customCategoryLabel: data.customCategoryLabel.present
          ? data.customCategoryLabel.value
          : this.customCategoryLabel,
      serviceDate: data.serviceDate.present
          ? data.serviceDate.value
          : this.serviceDate,
      odometerKm: data.odometerKm.present
          ? data.odometerKm.value
          : this.odometerKm,
      fuelLitres: data.fuelLitres.present
          ? data.fuelLitres.value
          : this.fuelLitres,
      pricePerLitreIdr: data.pricePerLitreIdr.present
          ? data.pricePerLitreIdr.value
          : this.pricePerLitreIdr,
      isFullTank: data.isFullTank.present
          ? data.isFullTank.value
          : this.isFullTank,
      calculatedKmPerLitre: data.calculatedKmPerLitre.present
          ? data.calculatedKmPerLitre.value
          : this.calculatedKmPerLitre,
      totalCostIdr: data.totalCostIdr.present
          ? data.totalCostIdr.value
          : this.totalCostIdr,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      nextDueDate: data.nextDueDate.present
          ? data.nextDueDate.value
          : this.nextDueDate,
      nextDueOdometerKm: data.nextDueOdometerKm.present
          ? data.nextDueOdometerKm.value
          : this.nextDueOdometerKm,
      nextDueEngineHours: data.nextDueEngineHours.present
          ? data.nextDueEngineHours.value
          : this.nextDueEngineHours,
      oilTopUpLitres: data.oilTopUpLitres.present
          ? data.oilTopUpLitres.value
          : this.oilTopUpLitres,
      oilLevelStatus: data.oilLevelStatus.present
          ? data.oilLevelStatus.value
          : this.oilLevelStatus,
      isScheduleResolved: data.isScheduleResolved.present
          ? data.isScheduleResolved.value
          : this.isScheduleResolved,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleLog(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('logType: $logType, ')
          ..write('componentPoint: $componentPoint, ')
          ..write('customCategoryLabel: $customCategoryLabel, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('fuelLitres: $fuelLitres, ')
          ..write('pricePerLitreIdr: $pricePerLitreIdr, ')
          ..write('isFullTank: $isFullTank, ')
          ..write('calculatedKmPerLitre: $calculatedKmPerLitre, ')
          ..write('totalCostIdr: $totalCostIdr, ')
          ..write('walletId: $walletId, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('nextDueOdometerKm: $nextDueOdometerKm, ')
          ..write('nextDueEngineHours: $nextDueEngineHours, ')
          ..write('oilTopUpLitres: $oilTopUpLitres, ')
          ..write('oilLevelStatus: $oilLevelStatus, ')
          ..write('isScheduleResolved: $isScheduleResolved, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    vehicleId,
    logType,
    componentPoint,
    customCategoryLabel,
    serviceDate,
    odometerKm,
    fuelLitres,
    pricePerLitreIdr,
    isFullTank,
    calculatedKmPerLitre,
    totalCostIdr,
    walletId,
    nextDueDate,
    nextDueOdometerKm,
    nextDueEngineHours,
    oilTopUpLitres,
    oilLevelStatus,
    isScheduleResolved,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleLog &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.logType == this.logType &&
          other.componentPoint == this.componentPoint &&
          other.customCategoryLabel == this.customCategoryLabel &&
          other.serviceDate == this.serviceDate &&
          other.odometerKm == this.odometerKm &&
          other.fuelLitres == this.fuelLitres &&
          other.pricePerLitreIdr == this.pricePerLitreIdr &&
          other.isFullTank == this.isFullTank &&
          other.calculatedKmPerLitre == this.calculatedKmPerLitre &&
          other.totalCostIdr == this.totalCostIdr &&
          other.walletId == this.walletId &&
          other.nextDueDate == this.nextDueDate &&
          other.nextDueOdometerKm == this.nextDueOdometerKm &&
          other.nextDueEngineHours == this.nextDueEngineHours &&
          other.oilTopUpLitres == this.oilTopUpLitres &&
          other.oilLevelStatus == this.oilLevelStatus &&
          other.isScheduleResolved == this.isScheduleResolved &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class VehicleLogsCompanion extends UpdateCompanion<VehicleLog> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> logType;
  final Value<String> componentPoint;
  final Value<String?> customCategoryLabel;
  final Value<int> serviceDate;
  final Value<int> odometerKm;
  final Value<double?> fuelLitres;
  final Value<int?> pricePerLitreIdr;
  final Value<bool> isFullTank;
  final Value<double?> calculatedKmPerLitre;
  final Value<int> totalCostIdr;
  final Value<String?> walletId;
  final Value<int?> nextDueDate;
  final Value<int?> nextDueOdometerKm;
  final Value<double?> nextDueEngineHours;
  final Value<double?> oilTopUpLitres;
  final Value<String?> oilLevelStatus;
  final Value<bool> isScheduleResolved;
  final Value<String> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const VehicleLogsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.logType = const Value.absent(),
    this.componentPoint = const Value.absent(),
    this.customCategoryLabel = const Value.absent(),
    this.serviceDate = const Value.absent(),
    this.odometerKm = const Value.absent(),
    this.fuelLitres = const Value.absent(),
    this.pricePerLitreIdr = const Value.absent(),
    this.isFullTank = const Value.absent(),
    this.calculatedKmPerLitre = const Value.absent(),
    this.totalCostIdr = const Value.absent(),
    this.walletId = const Value.absent(),
    this.nextDueDate = const Value.absent(),
    this.nextDueOdometerKm = const Value.absent(),
    this.nextDueEngineHours = const Value.absent(),
    this.oilTopUpLitres = const Value.absent(),
    this.oilLevelStatus = const Value.absent(),
    this.isScheduleResolved = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehicleLogsCompanion.insert({
    required String id,
    required String vehicleId,
    required String logType,
    required String componentPoint,
    this.customCategoryLabel = const Value.absent(),
    required int serviceDate,
    required int odometerKm,
    this.fuelLitres = const Value.absent(),
    this.pricePerLitreIdr = const Value.absent(),
    this.isFullTank = const Value.absent(),
    this.calculatedKmPerLitre = const Value.absent(),
    this.totalCostIdr = const Value.absent(),
    this.walletId = const Value.absent(),
    this.nextDueDate = const Value.absent(),
    this.nextDueOdometerKm = const Value.absent(),
    this.nextDueEngineHours = const Value.absent(),
    this.oilTopUpLitres = const Value.absent(),
    this.oilLevelStatus = const Value.absent(),
    this.isScheduleResolved = const Value.absent(),
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       logType = Value(logType),
       componentPoint = Value(componentPoint),
       serviceDate = Value(serviceDate),
       odometerKm = Value(odometerKm),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<VehicleLog> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? logType,
    Expression<String>? componentPoint,
    Expression<String>? customCategoryLabel,
    Expression<int>? serviceDate,
    Expression<int>? odometerKm,
    Expression<double>? fuelLitres,
    Expression<int>? pricePerLitreIdr,
    Expression<bool>? isFullTank,
    Expression<double>? calculatedKmPerLitre,
    Expression<int>? totalCostIdr,
    Expression<String>? walletId,
    Expression<int>? nextDueDate,
    Expression<int>? nextDueOdometerKm,
    Expression<double>? nextDueEngineHours,
    Expression<double>? oilTopUpLitres,
    Expression<String>? oilLevelStatus,
    Expression<bool>? isScheduleResolved,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (logType != null) 'log_type': logType,
      if (componentPoint != null) 'component_point': componentPoint,
      if (customCategoryLabel != null)
        'custom_category_label': customCategoryLabel,
      if (serviceDate != null) 'service_date': serviceDate,
      if (odometerKm != null) 'odometer_km': odometerKm,
      if (fuelLitres != null) 'fuel_litres': fuelLitres,
      if (pricePerLitreIdr != null) 'price_per_litre_idr': pricePerLitreIdr,
      if (isFullTank != null) 'is_full_tank': isFullTank,
      if (calculatedKmPerLitre != null)
        'calculated_km_per_litre': calculatedKmPerLitre,
      if (totalCostIdr != null) 'total_cost_idr': totalCostIdr,
      if (walletId != null) 'wallet_id': walletId,
      if (nextDueDate != null) 'next_due_date': nextDueDate,
      if (nextDueOdometerKm != null) 'next_due_odometer_km': nextDueOdometerKm,
      if (nextDueEngineHours != null)
        'next_due_engine_hours': nextDueEngineHours,
      if (oilTopUpLitres != null) 'oil_top_up_litres': oilTopUpLitres,
      if (oilLevelStatus != null) 'oil_level_status': oilLevelStatus,
      if (isScheduleResolved != null)
        'is_schedule_resolved': isScheduleResolved,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehicleLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? logType,
    Value<String>? componentPoint,
    Value<String?>? customCategoryLabel,
    Value<int>? serviceDate,
    Value<int>? odometerKm,
    Value<double?>? fuelLitres,
    Value<int?>? pricePerLitreIdr,
    Value<bool>? isFullTank,
    Value<double?>? calculatedKmPerLitre,
    Value<int>? totalCostIdr,
    Value<String?>? walletId,
    Value<int?>? nextDueDate,
    Value<int?>? nextDueOdometerKm,
    Value<double?>? nextDueEngineHours,
    Value<double?>? oilTopUpLitres,
    Value<String?>? oilLevelStatus,
    Value<bool>? isScheduleResolved,
    Value<String>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return VehicleLogsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      logType: logType ?? this.logType,
      componentPoint: componentPoint ?? this.componentPoint,
      customCategoryLabel: customCategoryLabel ?? this.customCategoryLabel,
      serviceDate: serviceDate ?? this.serviceDate,
      odometerKm: odometerKm ?? this.odometerKm,
      fuelLitres: fuelLitres ?? this.fuelLitres,
      pricePerLitreIdr: pricePerLitreIdr ?? this.pricePerLitreIdr,
      isFullTank: isFullTank ?? this.isFullTank,
      calculatedKmPerLitre: calculatedKmPerLitre ?? this.calculatedKmPerLitre,
      totalCostIdr: totalCostIdr ?? this.totalCostIdr,
      walletId: walletId ?? this.walletId,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      nextDueOdometerKm: nextDueOdometerKm ?? this.nextDueOdometerKm,
      nextDueEngineHours: nextDueEngineHours ?? this.nextDueEngineHours,
      oilTopUpLitres: oilTopUpLitres ?? this.oilTopUpLitres,
      oilLevelStatus: oilLevelStatus ?? this.oilLevelStatus,
      isScheduleResolved: isScheduleResolved ?? this.isScheduleResolved,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (logType.present) {
      map['log_type'] = Variable<String>(logType.value);
    }
    if (componentPoint.present) {
      map['component_point'] = Variable<String>(componentPoint.value);
    }
    if (customCategoryLabel.present) {
      map['custom_category_label'] = Variable<String>(
        customCategoryLabel.value,
      );
    }
    if (serviceDate.present) {
      map['service_date'] = Variable<int>(serviceDate.value);
    }
    if (odometerKm.present) {
      map['odometer_km'] = Variable<int>(odometerKm.value);
    }
    if (fuelLitres.present) {
      map['fuel_litres'] = Variable<double>(fuelLitres.value);
    }
    if (pricePerLitreIdr.present) {
      map['price_per_litre_idr'] = Variable<int>(pricePerLitreIdr.value);
    }
    if (isFullTank.present) {
      map['is_full_tank'] = Variable<bool>(isFullTank.value);
    }
    if (calculatedKmPerLitre.present) {
      map['calculated_km_per_litre'] = Variable<double>(
        calculatedKmPerLitre.value,
      );
    }
    if (totalCostIdr.present) {
      map['total_cost_idr'] = Variable<int>(totalCostIdr.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<String>(walletId.value);
    }
    if (nextDueDate.present) {
      map['next_due_date'] = Variable<int>(nextDueDate.value);
    }
    if (nextDueOdometerKm.present) {
      map['next_due_odometer_km'] = Variable<int>(nextDueOdometerKm.value);
    }
    if (nextDueEngineHours.present) {
      map['next_due_engine_hours'] = Variable<double>(nextDueEngineHours.value);
    }
    if (oilTopUpLitres.present) {
      map['oil_top_up_litres'] = Variable<double>(oilTopUpLitres.value);
    }
    if (oilLevelStatus.present) {
      map['oil_level_status'] = Variable<String>(oilLevelStatus.value);
    }
    if (isScheduleResolved.present) {
      map['is_schedule_resolved'] = Variable<bool>(isScheduleResolved.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleLogsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('logType: $logType, ')
          ..write('componentPoint: $componentPoint, ')
          ..write('customCategoryLabel: $customCategoryLabel, ')
          ..write('serviceDate: $serviceDate, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('fuelLitres: $fuelLitres, ')
          ..write('pricePerLitreIdr: $pricePerLitreIdr, ')
          ..write('isFullTank: $isFullTank, ')
          ..write('calculatedKmPerLitre: $calculatedKmPerLitre, ')
          ..write('totalCostIdr: $totalCostIdr, ')
          ..write('walletId: $walletId, ')
          ..write('nextDueDate: $nextDueDate, ')
          ..write('nextDueOdometerKm: $nextDueOdometerKm, ')
          ..write('nextDueEngineHours: $nextDueEngineHours, ')
          ..write('oilTopUpLitres: $oilTopUpLitres, ')
          ..write('oilLevelStatus: $oilLevelStatus, ')
          ..write('isScheduleResolved: $isScheduleResolved, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehicleTripsTable extends VehicleTrips
    with TableInfo<$VehicleTripsTable, VehicleTrip> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehicleTripsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<int> startTime = GeneratedColumn<int>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<int> endTime = GeneratedColumn<int>(
    'end_time',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _movingSecondsMeta = const VerificationMeta(
    'movingSeconds',
  );
  @override
  late final GeneratedColumn<int> movingSeconds = GeneratedColumn<int>(
    'moving_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idleSecondsMeta = const VerificationMeta(
    'idleSeconds',
  );
  @override
  late final GeneratedColumn<int> idleSeconds = GeneratedColumn<int>(
    'idle_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceKmMeta = const VerificationMeta(
    'distanceKm',
  );
  @override
  late final GeneratedColumn<double> distanceKm = GeneratedColumn<double>(
    'distance_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avgSpeedKmhMeta = const VerificationMeta(
    'avgSpeedKmh',
  );
  @override
  late final GeneratedColumn<double> avgSpeedKmh = GeneratedColumn<double>(
    'avg_speed_kmh',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxSpeedKmhMeta = const VerificationMeta(
    'maxSpeedKmh',
  );
  @override
  late final GeneratedColumn<double> maxSpeedKmh = GeneratedColumn<double>(
    'max_speed_kmh',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerStartKmMeta = const VerificationMeta(
    'odometerStartKm',
  );
  @override
  late final GeneratedColumn<int> odometerStartKm = GeneratedColumn<int>(
    'odometer_start_km',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerEndKmMeta = const VerificationMeta(
    'odometerEndKm',
  );
  @override
  late final GeneratedColumn<int> odometerEndKm = GeneratedColumn<int>(
    'odometer_end_km',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routePointsJsonMeta = const VerificationMeta(
    'routePointsJson',
  );
  @override
  late final GeneratedColumn<String> routePointsJson = GeneratedColumn<String>(
    'route_points_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _engineWearFactorMeta = const VerificationMeta(
    'engineWearFactor',
  );
  @override
  late final GeneratedColumn<double> engineWearFactor = GeneratedColumn<double>(
    'engine_wear_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    startTime,
    endTime,
    durationSeconds,
    movingSeconds,
    idleSeconds,
    distanceKm,
    avgSpeedKmh,
    maxSpeedKmh,
    odometerStartKm,
    odometerEndKm,
    routePointsJson,
    engineWearFactor,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicle_trips';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleTrip> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationSecondsMeta);
    }
    if (data.containsKey('moving_seconds')) {
      context.handle(
        _movingSecondsMeta,
        movingSeconds.isAcceptableOrUnknown(
          data['moving_seconds']!,
          _movingSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movingSecondsMeta);
    }
    if (data.containsKey('idle_seconds')) {
      context.handle(
        _idleSecondsMeta,
        idleSeconds.isAcceptableOrUnknown(
          data['idle_seconds']!,
          _idleSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idleSecondsMeta);
    }
    if (data.containsKey('distance_km')) {
      context.handle(
        _distanceKmMeta,
        distanceKm.isAcceptableOrUnknown(data['distance_km']!, _distanceKmMeta),
      );
    } else if (isInserting) {
      context.missing(_distanceKmMeta);
    }
    if (data.containsKey('avg_speed_kmh')) {
      context.handle(
        _avgSpeedKmhMeta,
        avgSpeedKmh.isAcceptableOrUnknown(
          data['avg_speed_kmh']!,
          _avgSpeedKmhMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_avgSpeedKmhMeta);
    }
    if (data.containsKey('max_speed_kmh')) {
      context.handle(
        _maxSpeedKmhMeta,
        maxSpeedKmh.isAcceptableOrUnknown(
          data['max_speed_kmh']!,
          _maxSpeedKmhMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxSpeedKmhMeta);
    }
    if (data.containsKey('odometer_start_km')) {
      context.handle(
        _odometerStartKmMeta,
        odometerStartKm.isAcceptableOrUnknown(
          data['odometer_start_km']!,
          _odometerStartKmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_odometerStartKmMeta);
    }
    if (data.containsKey('odometer_end_km')) {
      context.handle(
        _odometerEndKmMeta,
        odometerEndKm.isAcceptableOrUnknown(
          data['odometer_end_km']!,
          _odometerEndKmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_odometerEndKmMeta);
    }
    if (data.containsKey('route_points_json')) {
      context.handle(
        _routePointsJsonMeta,
        routePointsJson.isAcceptableOrUnknown(
          data['route_points_json']!,
          _routePointsJsonMeta,
        ),
      );
    }
    if (data.containsKey('engine_wear_factor')) {
      context.handle(
        _engineWearFactorMeta,
        engineWearFactor.isAcceptableOrUnknown(
          data['engine_wear_factor']!,
          _engineWearFactorMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleTrip map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleTrip(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_time'],
      )!,
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      )!,
      movingSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}moving_seconds'],
      )!,
      idleSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}idle_seconds'],
      )!,
      distanceKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_km'],
      )!,
      avgSpeedKmh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_speed_kmh'],
      )!,
      maxSpeedKmh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_speed_kmh'],
      )!,
      odometerStartKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_start_km'],
      )!,
      odometerEndKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_end_km'],
      )!,
      routePointsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route_points_json'],
      )!,
      engineWearFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}engine_wear_factor'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $VehicleTripsTable createAlias(String alias) {
    return $VehicleTripsTable(attachedDatabase, alias);
  }
}

class VehicleTrip extends DataClass implements Insertable<VehicleTrip> {
  final String id;
  final String vehicleId;
  final int startTime;
  final int endTime;
  final int durationSeconds;
  final int movingSeconds;
  final int idleSeconds;
  final double distanceKm;
  final double avgSpeedKmh;
  final double maxSpeedKmh;
  final int odometerStartKm;
  final int odometerEndKm;
  final String routePointsJson;
  final double engineWearFactor;
  final String note;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const VehicleTrip({
    required this.id,
    required this.vehicleId,
    required this.startTime,
    required this.endTime,
    required this.durationSeconds,
    required this.movingSeconds,
    required this.idleSeconds,
    required this.distanceKm,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
    required this.odometerStartKm,
    required this.odometerEndKm,
    required this.routePointsJson,
    required this.engineWearFactor,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['start_time'] = Variable<int>(startTime);
    map['end_time'] = Variable<int>(endTime);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    map['moving_seconds'] = Variable<int>(movingSeconds);
    map['idle_seconds'] = Variable<int>(idleSeconds);
    map['distance_km'] = Variable<double>(distanceKm);
    map['avg_speed_kmh'] = Variable<double>(avgSpeedKmh);
    map['max_speed_kmh'] = Variable<double>(maxSpeedKmh);
    map['odometer_start_km'] = Variable<int>(odometerStartKm);
    map['odometer_end_km'] = Variable<int>(odometerEndKm);
    map['route_points_json'] = Variable<String>(routePointsJson);
    map['engine_wear_factor'] = Variable<double>(engineWearFactor);
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  VehicleTripsCompanion toCompanion(bool nullToAbsent) {
    return VehicleTripsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      startTime: Value(startTime),
      endTime: Value(endTime),
      durationSeconds: Value(durationSeconds),
      movingSeconds: Value(movingSeconds),
      idleSeconds: Value(idleSeconds),
      distanceKm: Value(distanceKm),
      avgSpeedKmh: Value(avgSpeedKmh),
      maxSpeedKmh: Value(maxSpeedKmh),
      odometerStartKm: Value(odometerStartKm),
      odometerEndKm: Value(odometerEndKm),
      routePointsJson: Value(routePointsJson),
      engineWearFactor: Value(engineWearFactor),
      note: Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory VehicleTrip.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleTrip(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      startTime: serializer.fromJson<int>(json['startTime']),
      endTime: serializer.fromJson<int>(json['endTime']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      movingSeconds: serializer.fromJson<int>(json['movingSeconds']),
      idleSeconds: serializer.fromJson<int>(json['idleSeconds']),
      distanceKm: serializer.fromJson<double>(json['distanceKm']),
      avgSpeedKmh: serializer.fromJson<double>(json['avgSpeedKmh']),
      maxSpeedKmh: serializer.fromJson<double>(json['maxSpeedKmh']),
      odometerStartKm: serializer.fromJson<int>(json['odometerStartKm']),
      odometerEndKm: serializer.fromJson<int>(json['odometerEndKm']),
      routePointsJson: serializer.fromJson<String>(json['routePointsJson']),
      engineWearFactor: serializer.fromJson<double>(json['engineWearFactor']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'startTime': serializer.toJson<int>(startTime),
      'endTime': serializer.toJson<int>(endTime),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'movingSeconds': serializer.toJson<int>(movingSeconds),
      'idleSeconds': serializer.toJson<int>(idleSeconds),
      'distanceKm': serializer.toJson<double>(distanceKm),
      'avgSpeedKmh': serializer.toJson<double>(avgSpeedKmh),
      'maxSpeedKmh': serializer.toJson<double>(maxSpeedKmh),
      'odometerStartKm': serializer.toJson<int>(odometerStartKm),
      'odometerEndKm': serializer.toJson<int>(odometerEndKm),
      'routePointsJson': serializer.toJson<String>(routePointsJson),
      'engineWearFactor': serializer.toJson<double>(engineWearFactor),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  VehicleTrip copyWith({
    String? id,
    String? vehicleId,
    int? startTime,
    int? endTime,
    int? durationSeconds,
    int? movingSeconds,
    int? idleSeconds,
    double? distanceKm,
    double? avgSpeedKmh,
    double? maxSpeedKmh,
    int? odometerStartKm,
    int? odometerEndKm,
    String? routePointsJson,
    double? engineWearFactor,
    String? note,
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => VehicleTrip(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    startTime: startTime ?? this.startTime,
    endTime: endTime ?? this.endTime,
    durationSeconds: durationSeconds ?? this.durationSeconds,
    movingSeconds: movingSeconds ?? this.movingSeconds,
    idleSeconds: idleSeconds ?? this.idleSeconds,
    distanceKm: distanceKm ?? this.distanceKm,
    avgSpeedKmh: avgSpeedKmh ?? this.avgSpeedKmh,
    maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
    odometerStartKm: odometerStartKm ?? this.odometerStartKm,
    odometerEndKm: odometerEndKm ?? this.odometerEndKm,
    routePointsJson: routePointsJson ?? this.routePointsJson,
    engineWearFactor: engineWearFactor ?? this.engineWearFactor,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  VehicleTrip copyWithCompanion(VehicleTripsCompanion data) {
    return VehicleTrip(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      movingSeconds: data.movingSeconds.present
          ? data.movingSeconds.value
          : this.movingSeconds,
      idleSeconds: data.idleSeconds.present
          ? data.idleSeconds.value
          : this.idleSeconds,
      distanceKm: data.distanceKm.present
          ? data.distanceKm.value
          : this.distanceKm,
      avgSpeedKmh: data.avgSpeedKmh.present
          ? data.avgSpeedKmh.value
          : this.avgSpeedKmh,
      maxSpeedKmh: data.maxSpeedKmh.present
          ? data.maxSpeedKmh.value
          : this.maxSpeedKmh,
      odometerStartKm: data.odometerStartKm.present
          ? data.odometerStartKm.value
          : this.odometerStartKm,
      odometerEndKm: data.odometerEndKm.present
          ? data.odometerEndKm.value
          : this.odometerEndKm,
      routePointsJson: data.routePointsJson.present
          ? data.routePointsJson.value
          : this.routePointsJson,
      engineWearFactor: data.engineWearFactor.present
          ? data.engineWearFactor.value
          : this.engineWearFactor,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleTrip(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('movingSeconds: $movingSeconds, ')
          ..write('idleSeconds: $idleSeconds, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('avgSpeedKmh: $avgSpeedKmh, ')
          ..write('maxSpeedKmh: $maxSpeedKmh, ')
          ..write('odometerStartKm: $odometerStartKm, ')
          ..write('odometerEndKm: $odometerEndKm, ')
          ..write('routePointsJson: $routePointsJson, ')
          ..write('engineWearFactor: $engineWearFactor, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    vehicleId,
    startTime,
    endTime,
    durationSeconds,
    movingSeconds,
    idleSeconds,
    distanceKm,
    avgSpeedKmh,
    maxSpeedKmh,
    odometerStartKm,
    odometerEndKm,
    routePointsJson,
    engineWearFactor,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleTrip &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.durationSeconds == this.durationSeconds &&
          other.movingSeconds == this.movingSeconds &&
          other.idleSeconds == this.idleSeconds &&
          other.distanceKm == this.distanceKm &&
          other.avgSpeedKmh == this.avgSpeedKmh &&
          other.maxSpeedKmh == this.maxSpeedKmh &&
          other.odometerStartKm == this.odometerStartKm &&
          other.odometerEndKm == this.odometerEndKm &&
          other.routePointsJson == this.routePointsJson &&
          other.engineWearFactor == this.engineWearFactor &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class VehicleTripsCompanion extends UpdateCompanion<VehicleTrip> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<int> startTime;
  final Value<int> endTime;
  final Value<int> durationSeconds;
  final Value<int> movingSeconds;
  final Value<int> idleSeconds;
  final Value<double> distanceKm;
  final Value<double> avgSpeedKmh;
  final Value<double> maxSpeedKmh;
  final Value<int> odometerStartKm;
  final Value<int> odometerEndKm;
  final Value<String> routePointsJson;
  final Value<double> engineWearFactor;
  final Value<String> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const VehicleTripsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.movingSeconds = const Value.absent(),
    this.idleSeconds = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.avgSpeedKmh = const Value.absent(),
    this.maxSpeedKmh = const Value.absent(),
    this.odometerStartKm = const Value.absent(),
    this.odometerEndKm = const Value.absent(),
    this.routePointsJson = const Value.absent(),
    this.engineWearFactor = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehicleTripsCompanion.insert({
    required String id,
    required String vehicleId,
    required int startTime,
    required int endTime,
    required int durationSeconds,
    required int movingSeconds,
    required int idleSeconds,
    required double distanceKm,
    required double avgSpeedKmh,
    required double maxSpeedKmh,
    required int odometerStartKm,
    required int odometerEndKm,
    this.routePointsJson = const Value.absent(),
    this.engineWearFactor = const Value.absent(),
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       startTime = Value(startTime),
       endTime = Value(endTime),
       durationSeconds = Value(durationSeconds),
       movingSeconds = Value(movingSeconds),
       idleSeconds = Value(idleSeconds),
       distanceKm = Value(distanceKm),
       avgSpeedKmh = Value(avgSpeedKmh),
       maxSpeedKmh = Value(maxSpeedKmh),
       odometerStartKm = Value(odometerStartKm),
       odometerEndKm = Value(odometerEndKm),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<VehicleTrip> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<int>? startTime,
    Expression<int>? endTime,
    Expression<int>? durationSeconds,
    Expression<int>? movingSeconds,
    Expression<int>? idleSeconds,
    Expression<double>? distanceKm,
    Expression<double>? avgSpeedKmh,
    Expression<double>? maxSpeedKmh,
    Expression<int>? odometerStartKm,
    Expression<int>? odometerEndKm,
    Expression<String>? routePointsJson,
    Expression<double>? engineWearFactor,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (movingSeconds != null) 'moving_seconds': movingSeconds,
      if (idleSeconds != null) 'idle_seconds': idleSeconds,
      if (distanceKm != null) 'distance_km': distanceKm,
      if (avgSpeedKmh != null) 'avg_speed_kmh': avgSpeedKmh,
      if (maxSpeedKmh != null) 'max_speed_kmh': maxSpeedKmh,
      if (odometerStartKm != null) 'odometer_start_km': odometerStartKm,
      if (odometerEndKm != null) 'odometer_end_km': odometerEndKm,
      if (routePointsJson != null) 'route_points_json': routePointsJson,
      if (engineWearFactor != null) 'engine_wear_factor': engineWearFactor,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehicleTripsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<int>? startTime,
    Value<int>? endTime,
    Value<int>? durationSeconds,
    Value<int>? movingSeconds,
    Value<int>? idleSeconds,
    Value<double>? distanceKm,
    Value<double>? avgSpeedKmh,
    Value<double>? maxSpeedKmh,
    Value<int>? odometerStartKm,
    Value<int>? odometerEndKm,
    Value<String>? routePointsJson,
    Value<double>? engineWearFactor,
    Value<String>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return VehicleTripsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      movingSeconds: movingSeconds ?? this.movingSeconds,
      idleSeconds: idleSeconds ?? this.idleSeconds,
      distanceKm: distanceKm ?? this.distanceKm,
      avgSpeedKmh: avgSpeedKmh ?? this.avgSpeedKmh,
      maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
      odometerStartKm: odometerStartKm ?? this.odometerStartKm,
      odometerEndKm: odometerEndKm ?? this.odometerEndKm,
      routePointsJson: routePointsJson ?? this.routePointsJson,
      engineWearFactor: engineWearFactor ?? this.engineWearFactor,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<int>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<int>(endTime.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (movingSeconds.present) {
      map['moving_seconds'] = Variable<int>(movingSeconds.value);
    }
    if (idleSeconds.present) {
      map['idle_seconds'] = Variable<int>(idleSeconds.value);
    }
    if (distanceKm.present) {
      map['distance_km'] = Variable<double>(distanceKm.value);
    }
    if (avgSpeedKmh.present) {
      map['avg_speed_kmh'] = Variable<double>(avgSpeedKmh.value);
    }
    if (maxSpeedKmh.present) {
      map['max_speed_kmh'] = Variable<double>(maxSpeedKmh.value);
    }
    if (odometerStartKm.present) {
      map['odometer_start_km'] = Variable<int>(odometerStartKm.value);
    }
    if (odometerEndKm.present) {
      map['odometer_end_km'] = Variable<int>(odometerEndKm.value);
    }
    if (routePointsJson.present) {
      map['route_points_json'] = Variable<String>(routePointsJson.value);
    }
    if (engineWearFactor.present) {
      map['engine_wear_factor'] = Variable<double>(engineWearFactor.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehicleTripsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('movingSeconds: $movingSeconds, ')
          ..write('idleSeconds: $idleSeconds, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('avgSpeedKmh: $avgSpeedKmh, ')
          ..write('maxSpeedKmh: $maxSpeedKmh, ')
          ..write('odometerStartKm: $odometerStartKm, ')
          ..write('odometerEndKm: $odometerEndKm, ')
          ..write('routePointsJson: $routePointsJson, ')
          ..write('engineWearFactor: $engineWearFactor, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstallmentPlansTable extends InstallmentPlans
    with TableInfo<$InstallmentPlansTable, InstallmentPlan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstallmentPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _walletIdMeta = const VerificationMeta(
    'walletId',
  );
  @override
  late final GeneratedColumn<String> walletId = GeneratedColumn<String>(
    'wallet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _principalAmountIdrMeta =
      const VerificationMeta('principalAmountIdr');
  @override
  late final GeneratedColumn<int> principalAmountIdr = GeneratedColumn<int>(
    'principal_amount_idr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthlyAmountIdrMeta = const VerificationMeta(
    'monthlyAmountIdr',
  );
  @override
  late final GeneratedColumn<int> monthlyAmountIdr = GeneratedColumn<int>(
    'monthly_amount_idr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalMonthsMeta = const VerificationMeta(
    'totalMonths',
  );
  @override
  late final GeneratedColumn<int> totalMonths = GeneratedColumn<int>(
    'total_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidMonthsMeta = const VerificationMeta(
    'paidMonths',
  );
  @override
  late final GeneratedColumn<int> paidMonths = GeneratedColumn<int>(
    'paid_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<int> startDate = GeneratedColumn<int>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firstDueDateMeta = const VerificationMeta(
    'firstDueDate',
  );
  @override
  late final GeneratedColumn<int> firstDueDate = GeneratedColumn<int>(
    'first_due_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    walletId,
    title,
    principalAmountIdr,
    monthlyAmountIdr,
    totalMonths,
    paidMonths,
    startDate,
    firstDueDate,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'installment_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<InstallmentPlan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('wallet_id')) {
      context.handle(
        _walletIdMeta,
        walletId.isAcceptableOrUnknown(data['wallet_id']!, _walletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_walletIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('principal_amount_idr')) {
      context.handle(
        _principalAmountIdrMeta,
        principalAmountIdr.isAcceptableOrUnknown(
          data['principal_amount_idr']!,
          _principalAmountIdrMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_principalAmountIdrMeta);
    }
    if (data.containsKey('monthly_amount_idr')) {
      context.handle(
        _monthlyAmountIdrMeta,
        monthlyAmountIdr.isAcceptableOrUnknown(
          data['monthly_amount_idr']!,
          _monthlyAmountIdrMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyAmountIdrMeta);
    }
    if (data.containsKey('total_months')) {
      context.handle(
        _totalMonthsMeta,
        totalMonths.isAcceptableOrUnknown(
          data['total_months']!,
          _totalMonthsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalMonthsMeta);
    }
    if (data.containsKey('paid_months')) {
      context.handle(
        _paidMonthsMeta,
        paidMonths.isAcceptableOrUnknown(data['paid_months']!, _paidMonthsMeta),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('first_due_date')) {
      context.handle(
        _firstDueDateMeta,
        firstDueDate.isAcceptableOrUnknown(
          data['first_due_date']!,
          _firstDueDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_firstDueDateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InstallmentPlan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InstallmentPlan(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      walletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}wallet_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      principalAmountIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}principal_amount_idr'],
      )!,
      monthlyAmountIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_amount_idr'],
      )!,
      totalMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_months'],
      )!,
      paidMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_months'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_date'],
      )!,
      firstDueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_due_date'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $InstallmentPlansTable createAlias(String alias) {
    return $InstallmentPlansTable(attachedDatabase, alias);
  }
}

class InstallmentPlan extends DataClass implements Insertable<InstallmentPlan> {
  final String id;
  final String walletId;
  final String title;
  final int principalAmountIdr;
  final int monthlyAmountIdr;
  final int totalMonths;
  final int paidMonths;
  final int startDate;
  final int firstDueDate;
  final String note;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const InstallmentPlan({
    required this.id,
    required this.walletId,
    required this.title,
    required this.principalAmountIdr,
    required this.monthlyAmountIdr,
    required this.totalMonths,
    required this.paidMonths,
    required this.startDate,
    required this.firstDueDate,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['wallet_id'] = Variable<String>(walletId);
    map['title'] = Variable<String>(title);
    map['principal_amount_idr'] = Variable<int>(principalAmountIdr);
    map['monthly_amount_idr'] = Variable<int>(monthlyAmountIdr);
    map['total_months'] = Variable<int>(totalMonths);
    map['paid_months'] = Variable<int>(paidMonths);
    map['start_date'] = Variable<int>(startDate);
    map['first_due_date'] = Variable<int>(firstDueDate);
    map['note'] = Variable<String>(note);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  InstallmentPlansCompanion toCompanion(bool nullToAbsent) {
    return InstallmentPlansCompanion(
      id: Value(id),
      walletId: Value(walletId),
      title: Value(title),
      principalAmountIdr: Value(principalAmountIdr),
      monthlyAmountIdr: Value(monthlyAmountIdr),
      totalMonths: Value(totalMonths),
      paidMonths: Value(paidMonths),
      startDate: Value(startDate),
      firstDueDate: Value(firstDueDate),
      note: Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory InstallmentPlan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InstallmentPlan(
      id: serializer.fromJson<String>(json['id']),
      walletId: serializer.fromJson<String>(json['walletId']),
      title: serializer.fromJson<String>(json['title']),
      principalAmountIdr: serializer.fromJson<int>(json['principalAmountIdr']),
      monthlyAmountIdr: serializer.fromJson<int>(json['monthlyAmountIdr']),
      totalMonths: serializer.fromJson<int>(json['totalMonths']),
      paidMonths: serializer.fromJson<int>(json['paidMonths']),
      startDate: serializer.fromJson<int>(json['startDate']),
      firstDueDate: serializer.fromJson<int>(json['firstDueDate']),
      note: serializer.fromJson<String>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'walletId': serializer.toJson<String>(walletId),
      'title': serializer.toJson<String>(title),
      'principalAmountIdr': serializer.toJson<int>(principalAmountIdr),
      'monthlyAmountIdr': serializer.toJson<int>(monthlyAmountIdr),
      'totalMonths': serializer.toJson<int>(totalMonths),
      'paidMonths': serializer.toJson<int>(paidMonths),
      'startDate': serializer.toJson<int>(startDate),
      'firstDueDate': serializer.toJson<int>(firstDueDate),
      'note': serializer.toJson<String>(note),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  InstallmentPlan copyWith({
    String? id,
    String? walletId,
    String? title,
    int? principalAmountIdr,
    int? monthlyAmountIdr,
    int? totalMonths,
    int? paidMonths,
    int? startDate,
    int? firstDueDate,
    String? note,
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => InstallmentPlan(
    id: id ?? this.id,
    walletId: walletId ?? this.walletId,
    title: title ?? this.title,
    principalAmountIdr: principalAmountIdr ?? this.principalAmountIdr,
    monthlyAmountIdr: monthlyAmountIdr ?? this.monthlyAmountIdr,
    totalMonths: totalMonths ?? this.totalMonths,
    paidMonths: paidMonths ?? this.paidMonths,
    startDate: startDate ?? this.startDate,
    firstDueDate: firstDueDate ?? this.firstDueDate,
    note: note ?? this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  InstallmentPlan copyWithCompanion(InstallmentPlansCompanion data) {
    return InstallmentPlan(
      id: data.id.present ? data.id.value : this.id,
      walletId: data.walletId.present ? data.walletId.value : this.walletId,
      title: data.title.present ? data.title.value : this.title,
      principalAmountIdr: data.principalAmountIdr.present
          ? data.principalAmountIdr.value
          : this.principalAmountIdr,
      monthlyAmountIdr: data.monthlyAmountIdr.present
          ? data.monthlyAmountIdr.value
          : this.monthlyAmountIdr,
      totalMonths: data.totalMonths.present
          ? data.totalMonths.value
          : this.totalMonths,
      paidMonths: data.paidMonths.present
          ? data.paidMonths.value
          : this.paidMonths,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      firstDueDate: data.firstDueDate.present
          ? data.firstDueDate.value
          : this.firstDueDate,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstallmentPlan(')
          ..write('id: $id, ')
          ..write('walletId: $walletId, ')
          ..write('title: $title, ')
          ..write('principalAmountIdr: $principalAmountIdr, ')
          ..write('monthlyAmountIdr: $monthlyAmountIdr, ')
          ..write('totalMonths: $totalMonths, ')
          ..write('paidMonths: $paidMonths, ')
          ..write('startDate: $startDate, ')
          ..write('firstDueDate: $firstDueDate, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    walletId,
    title,
    principalAmountIdr,
    monthlyAmountIdr,
    totalMonths,
    paidMonths,
    startDate,
    firstDueDate,
    note,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InstallmentPlan &&
          other.id == this.id &&
          other.walletId == this.walletId &&
          other.title == this.title &&
          other.principalAmountIdr == this.principalAmountIdr &&
          other.monthlyAmountIdr == this.monthlyAmountIdr &&
          other.totalMonths == this.totalMonths &&
          other.paidMonths == this.paidMonths &&
          other.startDate == this.startDate &&
          other.firstDueDate == this.firstDueDate &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class InstallmentPlansCompanion extends UpdateCompanion<InstallmentPlan> {
  final Value<String> id;
  final Value<String> walletId;
  final Value<String> title;
  final Value<int> principalAmountIdr;
  final Value<int> monthlyAmountIdr;
  final Value<int> totalMonths;
  final Value<int> paidMonths;
  final Value<int> startDate;
  final Value<int> firstDueDate;
  final Value<String> note;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const InstallmentPlansCompanion({
    this.id = const Value.absent(),
    this.walletId = const Value.absent(),
    this.title = const Value.absent(),
    this.principalAmountIdr = const Value.absent(),
    this.monthlyAmountIdr = const Value.absent(),
    this.totalMonths = const Value.absent(),
    this.paidMonths = const Value.absent(),
    this.startDate = const Value.absent(),
    this.firstDueDate = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstallmentPlansCompanion.insert({
    required String id,
    required String walletId,
    required String title,
    required int principalAmountIdr,
    required int monthlyAmountIdr,
    required int totalMonths,
    this.paidMonths = const Value.absent(),
    required int startDate,
    required int firstDueDate,
    this.note = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       walletId = Value(walletId),
       title = Value(title),
       principalAmountIdr = Value(principalAmountIdr),
       monthlyAmountIdr = Value(monthlyAmountIdr),
       totalMonths = Value(totalMonths),
       startDate = Value(startDate),
       firstDueDate = Value(firstDueDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<InstallmentPlan> custom({
    Expression<String>? id,
    Expression<String>? walletId,
    Expression<String>? title,
    Expression<int>? principalAmountIdr,
    Expression<int>? monthlyAmountIdr,
    Expression<int>? totalMonths,
    Expression<int>? paidMonths,
    Expression<int>? startDate,
    Expression<int>? firstDueDate,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (walletId != null) 'wallet_id': walletId,
      if (title != null) 'title': title,
      if (principalAmountIdr != null)
        'principal_amount_idr': principalAmountIdr,
      if (monthlyAmountIdr != null) 'monthly_amount_idr': monthlyAmountIdr,
      if (totalMonths != null) 'total_months': totalMonths,
      if (paidMonths != null) 'paid_months': paidMonths,
      if (startDate != null) 'start_date': startDate,
      if (firstDueDate != null) 'first_due_date': firstDueDate,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstallmentPlansCompanion copyWith({
    Value<String>? id,
    Value<String>? walletId,
    Value<String>? title,
    Value<int>? principalAmountIdr,
    Value<int>? monthlyAmountIdr,
    Value<int>? totalMonths,
    Value<int>? paidMonths,
    Value<int>? startDate,
    Value<int>? firstDueDate,
    Value<String>? note,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return InstallmentPlansCompanion(
      id: id ?? this.id,
      walletId: walletId ?? this.walletId,
      title: title ?? this.title,
      principalAmountIdr: principalAmountIdr ?? this.principalAmountIdr,
      monthlyAmountIdr: monthlyAmountIdr ?? this.monthlyAmountIdr,
      totalMonths: totalMonths ?? this.totalMonths,
      paidMonths: paidMonths ?? this.paidMonths,
      startDate: startDate ?? this.startDate,
      firstDueDate: firstDueDate ?? this.firstDueDate,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (walletId.present) {
      map['wallet_id'] = Variable<String>(walletId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (principalAmountIdr.present) {
      map['principal_amount_idr'] = Variable<int>(principalAmountIdr.value);
    }
    if (monthlyAmountIdr.present) {
      map['monthly_amount_idr'] = Variable<int>(monthlyAmountIdr.value);
    }
    if (totalMonths.present) {
      map['total_months'] = Variable<int>(totalMonths.value);
    }
    if (paidMonths.present) {
      map['paid_months'] = Variable<int>(paidMonths.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<int>(startDate.value);
    }
    if (firstDueDate.present) {
      map['first_due_date'] = Variable<int>(firstDueDate.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstallmentPlansCompanion(')
          ..write('id: $id, ')
          ..write('walletId: $walletId, ')
          ..write('title: $title, ')
          ..write('principalAmountIdr: $principalAmountIdr, ')
          ..write('monthlyAmountIdr: $monthlyAmountIdr, ')
          ..write('totalMonths: $totalMonths, ')
          ..write('paidMonths: $paidMonths, ')
          ..write('startDate: $startDate, ')
          ..write('firstDueDate: $firstDueDate, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstallmentPaymentsTable extends InstallmentPayments
    with TableInfo<$InstallmentPaymentsTable, InstallmentPayment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstallmentPaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _installmentNumberMeta = const VerificationMeta(
    'installmentNumber',
  );
  @override
  late final GeneratedColumn<int> installmentNumber = GeneratedColumn<int>(
    'installment_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<int> dueDate = GeneratedColumn<int>(
    'due_date',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountIdrMeta = const VerificationMeta(
    'amountIdr',
  );
  @override
  late final GeneratedColumn<int> amountIdr = GeneratedColumn<int>(
    'amount_idr',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isPaidMeta = const VerificationMeta('isPaid');
  @override
  late final GeneratedColumn<bool> isPaid = GeneratedColumn<bool>(
    'is_paid',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_paid" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<int> paidAt = GeneratedColumn<int>(
    'paid_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentTxIdMeta = const VerificationMeta(
    'paymentTxId',
  );
  @override
  late final GeneratedColumn<String> paymentTxId = GeneratedColumn<String>(
    'payment_tx_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hlcMeta = const VerificationMeta('hlc');
  @override
  late final GeneratedColumn<String> hlc = GeneratedColumn<String>(
    'hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    planId,
    installmentNumber,
    dueDate,
    amountIdr,
    isPaid,
    paidAt,
    paymentTxId,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'installment_payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<InstallmentPayment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('installment_number')) {
      context.handle(
        _installmentNumberMeta,
        installmentNumber.isAcceptableOrUnknown(
          data['installment_number']!,
          _installmentNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_installmentNumberMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('amount_idr')) {
      context.handle(
        _amountIdrMeta,
        amountIdr.isAcceptableOrUnknown(data['amount_idr']!, _amountIdrMeta),
      );
    } else if (isInserting) {
      context.missing(_amountIdrMeta);
    }
    if (data.containsKey('is_paid')) {
      context.handle(
        _isPaidMeta,
        isPaid.isAcceptableOrUnknown(data['is_paid']!, _isPaidMeta),
      );
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    if (data.containsKey('payment_tx_id')) {
      context.handle(
        _paymentTxIdMeta,
        paymentTxId.isAcceptableOrUnknown(
          data['payment_tx_id']!,
          _paymentTxIdMeta,
        ),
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('hlc')) {
      context.handle(
        _hlcMeta,
        hlc.isAcceptableOrUnknown(data['hlc']!, _hlcMeta),
      );
    } else if (isInserting) {
      context.missing(_hlcMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InstallmentPayment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InstallmentPayment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      installmentNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}installment_number'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_date'],
      )!,
      amountIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_idr'],
      )!,
      isPaid: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_paid'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_at'],
      ),
      paymentTxId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_tx_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      hlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hlc'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $InstallmentPaymentsTable createAlias(String alias) {
    return $InstallmentPaymentsTable(attachedDatabase, alias);
  }
}

class InstallmentPayment extends DataClass
    implements Insertable<InstallmentPayment> {
  final String id;
  final String planId;
  final int installmentNumber;
  final int dueDate;
  final int amountIdr;
  final bool isPaid;
  final int? paidAt;
  final String? paymentTxId;
  final int createdAt;
  final int updatedAt;
  final String hlc;
  final String authorId;
  final String authorName;
  final bool isDeleted;
  const InstallmentPayment({
    required this.id,
    required this.planId,
    required this.installmentNumber,
    required this.dueDate,
    required this.amountIdr,
    required this.isPaid,
    this.paidAt,
    this.paymentTxId,
    required this.createdAt,
    required this.updatedAt,
    required this.hlc,
    required this.authorId,
    required this.authorName,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plan_id'] = Variable<String>(planId);
    map['installment_number'] = Variable<int>(installmentNumber);
    map['due_date'] = Variable<int>(dueDate);
    map['amount_idr'] = Variable<int>(amountIdr);
    map['is_paid'] = Variable<bool>(isPaid);
    if (!nullToAbsent || paidAt != null) {
      map['paid_at'] = Variable<int>(paidAt);
    }
    if (!nullToAbsent || paymentTxId != null) {
      map['payment_tx_id'] = Variable<String>(paymentTxId);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['hlc'] = Variable<String>(hlc);
    map['author_id'] = Variable<String>(authorId);
    map['author_name'] = Variable<String>(authorName);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  InstallmentPaymentsCompanion toCompanion(bool nullToAbsent) {
    return InstallmentPaymentsCompanion(
      id: Value(id),
      planId: Value(planId),
      installmentNumber: Value(installmentNumber),
      dueDate: Value(dueDate),
      amountIdr: Value(amountIdr),
      isPaid: Value(isPaid),
      paidAt: paidAt == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAt),
      paymentTxId: paymentTxId == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentTxId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      hlc: Value(hlc),
      authorId: Value(authorId),
      authorName: Value(authorName),
      isDeleted: Value(isDeleted),
    );
  }

  factory InstallmentPayment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InstallmentPayment(
      id: serializer.fromJson<String>(json['id']),
      planId: serializer.fromJson<String>(json['planId']),
      installmentNumber: serializer.fromJson<int>(json['installmentNumber']),
      dueDate: serializer.fromJson<int>(json['dueDate']),
      amountIdr: serializer.fromJson<int>(json['amountIdr']),
      isPaid: serializer.fromJson<bool>(json['isPaid']),
      paidAt: serializer.fromJson<int?>(json['paidAt']),
      paymentTxId: serializer.fromJson<String?>(json['paymentTxId']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      hlc: serializer.fromJson<String>(json['hlc']),
      authorId: serializer.fromJson<String>(json['authorId']),
      authorName: serializer.fromJson<String>(json['authorName']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'planId': serializer.toJson<String>(planId),
      'installmentNumber': serializer.toJson<int>(installmentNumber),
      'dueDate': serializer.toJson<int>(dueDate),
      'amountIdr': serializer.toJson<int>(amountIdr),
      'isPaid': serializer.toJson<bool>(isPaid),
      'paidAt': serializer.toJson<int?>(paidAt),
      'paymentTxId': serializer.toJson<String?>(paymentTxId),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'hlc': serializer.toJson<String>(hlc),
      'authorId': serializer.toJson<String>(authorId),
      'authorName': serializer.toJson<String>(authorName),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  InstallmentPayment copyWith({
    String? id,
    String? planId,
    int? installmentNumber,
    int? dueDate,
    int? amountIdr,
    bool? isPaid,
    Value<int?> paidAt = const Value.absent(),
    Value<String?> paymentTxId = const Value.absent(),
    int? createdAt,
    int? updatedAt,
    String? hlc,
    String? authorId,
    String? authorName,
    bool? isDeleted,
  }) => InstallmentPayment(
    id: id ?? this.id,
    planId: planId ?? this.planId,
    installmentNumber: installmentNumber ?? this.installmentNumber,
    dueDate: dueDate ?? this.dueDate,
    amountIdr: amountIdr ?? this.amountIdr,
    isPaid: isPaid ?? this.isPaid,
    paidAt: paidAt.present ? paidAt.value : this.paidAt,
    paymentTxId: paymentTxId.present ? paymentTxId.value : this.paymentTxId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    hlc: hlc ?? this.hlc,
    authorId: authorId ?? this.authorId,
    authorName: authorName ?? this.authorName,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  InstallmentPayment copyWithCompanion(InstallmentPaymentsCompanion data) {
    return InstallmentPayment(
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      installmentNumber: data.installmentNumber.present
          ? data.installmentNumber.value
          : this.installmentNumber,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      amountIdr: data.amountIdr.present ? data.amountIdr.value : this.amountIdr,
      isPaid: data.isPaid.present ? data.isPaid.value : this.isPaid,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
      paymentTxId: data.paymentTxId.present
          ? data.paymentTxId.value
          : this.paymentTxId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      hlc: data.hlc.present ? data.hlc.value : this.hlc,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstallmentPayment(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('installmentNumber: $installmentNumber, ')
          ..write('dueDate: $dueDate, ')
          ..write('amountIdr: $amountIdr, ')
          ..write('isPaid: $isPaid, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentTxId: $paymentTxId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    planId,
    installmentNumber,
    dueDate,
    amountIdr,
    isPaid,
    paidAt,
    paymentTxId,
    createdAt,
    updatedAt,
    hlc,
    authorId,
    authorName,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InstallmentPayment &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.installmentNumber == this.installmentNumber &&
          other.dueDate == this.dueDate &&
          other.amountIdr == this.amountIdr &&
          other.isPaid == this.isPaid &&
          other.paidAt == this.paidAt &&
          other.paymentTxId == this.paymentTxId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.hlc == this.hlc &&
          other.authorId == this.authorId &&
          other.authorName == this.authorName &&
          other.isDeleted == this.isDeleted);
}

class InstallmentPaymentsCompanion extends UpdateCompanion<InstallmentPayment> {
  final Value<String> id;
  final Value<String> planId;
  final Value<int> installmentNumber;
  final Value<int> dueDate;
  final Value<int> amountIdr;
  final Value<bool> isPaid;
  final Value<int?> paidAt;
  final Value<String?> paymentTxId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> hlc;
  final Value<String> authorId;
  final Value<String> authorName;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const InstallmentPaymentsCompanion({
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.installmentNumber = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.amountIdr = const Value.absent(),
    this.isPaid = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.paymentTxId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.hlc = const Value.absent(),
    this.authorId = const Value.absent(),
    this.authorName = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstallmentPaymentsCompanion.insert({
    required String id,
    required String planId,
    required int installmentNumber,
    required int dueDate,
    required int amountIdr,
    this.isPaid = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.paymentTxId = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    required String hlc,
    required String authorId,
    required String authorName,
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       planId = Value(planId),
       installmentNumber = Value(installmentNumber),
       dueDate = Value(dueDate),
       amountIdr = Value(amountIdr),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       hlc = Value(hlc),
       authorId = Value(authorId),
       authorName = Value(authorName);
  static Insertable<InstallmentPayment> custom({
    Expression<String>? id,
    Expression<String>? planId,
    Expression<int>? installmentNumber,
    Expression<int>? dueDate,
    Expression<int>? amountIdr,
    Expression<bool>? isPaid,
    Expression<int>? paidAt,
    Expression<String>? paymentTxId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? hlc,
    Expression<String>? authorId,
    Expression<String>? authorName,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (installmentNumber != null) 'installment_number': installmentNumber,
      if (dueDate != null) 'due_date': dueDate,
      if (amountIdr != null) 'amount_idr': amountIdr,
      if (isPaid != null) 'is_paid': isPaid,
      if (paidAt != null) 'paid_at': paidAt,
      if (paymentTxId != null) 'payment_tx_id': paymentTxId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (hlc != null) 'hlc': hlc,
      if (authorId != null) 'author_id': authorId,
      if (authorName != null) 'author_name': authorName,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstallmentPaymentsCompanion copyWith({
    Value<String>? id,
    Value<String>? planId,
    Value<int>? installmentNumber,
    Value<int>? dueDate,
    Value<int>? amountIdr,
    Value<bool>? isPaid,
    Value<int?>? paidAt,
    Value<String?>? paymentTxId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? hlc,
    Value<String>? authorId,
    Value<String>? authorName,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return InstallmentPaymentsCompanion(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      installmentNumber: installmentNumber ?? this.installmentNumber,
      dueDate: dueDate ?? this.dueDate,
      amountIdr: amountIdr ?? this.amountIdr,
      isPaid: isPaid ?? this.isPaid,
      paidAt: paidAt ?? this.paidAt,
      paymentTxId: paymentTxId ?? this.paymentTxId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      hlc: hlc ?? this.hlc,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (installmentNumber.present) {
      map['installment_number'] = Variable<int>(installmentNumber.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<int>(dueDate.value);
    }
    if (amountIdr.present) {
      map['amount_idr'] = Variable<int>(amountIdr.value);
    }
    if (isPaid.present) {
      map['is_paid'] = Variable<bool>(isPaid.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<int>(paidAt.value);
    }
    if (paymentTxId.present) {
      map['payment_tx_id'] = Variable<String>(paymentTxId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (hlc.present) {
      map['hlc'] = Variable<String>(hlc.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstallmentPaymentsCompanion(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('installmentNumber: $installmentNumber, ')
          ..write('dueDate: $dueDate, ')
          ..write('amountIdr: $amountIdr, ')
          ..write('isPaid: $isPaid, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentTxId: $paymentTxId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('hlc: $hlc, ')
          ..write('authorId: $authorId, ')
          ..write('authorName: $authorName, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrayerAlarmConfigsTable extends PrayerAlarmConfigs
    with TableInfo<$PrayerAlarmConfigsTable, PrayerAlarmConfig> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrayerAlarmConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _prayerKeyMeta = const VerificationMeta(
    'prayerKey',
  );
  @override
  late final GeneratedColumn<String> prayerKey = GeneratedColumn<String>(
    'prayer_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _offsetMinutesMeta = const VerificationMeta(
    'offsetMinutes',
  );
  @override
  late final GeneratedColumn<int> offsetMinutes = GeneratedColumn<int>(
    'offset_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(-10),
  );
  static const VerificationMeta _vibrateMeta = const VerificationMeta(
    'vibrate',
  );
  @override
  late final GeneratedColumn<bool> vibrate = GeneratedColumn<bool>(
    'vibrate',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("vibrate" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _soundEnabledMeta = const VerificationMeta(
    'soundEnabled',
  );
  @override
  late final GeneratedColumn<bool> soundEnabled = GeneratedColumn<bool>(
    'sound_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sound_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    prayerKey,
    isEnabled,
    offsetMinutes,
    vibrate,
    soundEnabled,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'prayer_alarm_configs';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrayerAlarmConfig> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('prayer_key')) {
      context.handle(
        _prayerKeyMeta,
        prayerKey.isAcceptableOrUnknown(data['prayer_key']!, _prayerKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_prayerKeyMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('offset_minutes')) {
      context.handle(
        _offsetMinutesMeta,
        offsetMinutes.isAcceptableOrUnknown(
          data['offset_minutes']!,
          _offsetMinutesMeta,
        ),
      );
    }
    if (data.containsKey('vibrate')) {
      context.handle(
        _vibrateMeta,
        vibrate.isAcceptableOrUnknown(data['vibrate']!, _vibrateMeta),
      );
    }
    if (data.containsKey('sound_enabled')) {
      context.handle(
        _soundEnabledMeta,
        soundEnabled.isAcceptableOrUnknown(
          data['sound_enabled']!,
          _soundEnabledMeta,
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
  Set<GeneratedColumn> get $primaryKey => {prayerKey};
  @override
  PrayerAlarmConfig map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrayerAlarmConfig(
      prayerKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prayer_key'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      offsetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}offset_minutes'],
      )!,
      vibrate: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}vibrate'],
      )!,
      soundEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sound_enabled'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PrayerAlarmConfigsTable createAlias(String alias) {
    return $PrayerAlarmConfigsTable(attachedDatabase, alias);
  }
}

class PrayerAlarmConfig extends DataClass
    implements Insertable<PrayerAlarmConfig> {
  final String prayerKey;
  final bool isEnabled;
  final int offsetMinutes;
  final bool vibrate;
  final bool soundEnabled;
  final int updatedAt;
  const PrayerAlarmConfig({
    required this.prayerKey,
    required this.isEnabled,
    required this.offsetMinutes,
    required this.vibrate,
    required this.soundEnabled,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['prayer_key'] = Variable<String>(prayerKey);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['offset_minutes'] = Variable<int>(offsetMinutes);
    map['vibrate'] = Variable<bool>(vibrate);
    map['sound_enabled'] = Variable<bool>(soundEnabled);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  PrayerAlarmConfigsCompanion toCompanion(bool nullToAbsent) {
    return PrayerAlarmConfigsCompanion(
      prayerKey: Value(prayerKey),
      isEnabled: Value(isEnabled),
      offsetMinutes: Value(offsetMinutes),
      vibrate: Value(vibrate),
      soundEnabled: Value(soundEnabled),
      updatedAt: Value(updatedAt),
    );
  }

  factory PrayerAlarmConfig.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrayerAlarmConfig(
      prayerKey: serializer.fromJson<String>(json['prayerKey']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      offsetMinutes: serializer.fromJson<int>(json['offsetMinutes']),
      vibrate: serializer.fromJson<bool>(json['vibrate']),
      soundEnabled: serializer.fromJson<bool>(json['soundEnabled']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'prayerKey': serializer.toJson<String>(prayerKey),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'offsetMinutes': serializer.toJson<int>(offsetMinutes),
      'vibrate': serializer.toJson<bool>(vibrate),
      'soundEnabled': serializer.toJson<bool>(soundEnabled),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  PrayerAlarmConfig copyWith({
    String? prayerKey,
    bool? isEnabled,
    int? offsetMinutes,
    bool? vibrate,
    bool? soundEnabled,
    int? updatedAt,
  }) => PrayerAlarmConfig(
    prayerKey: prayerKey ?? this.prayerKey,
    isEnabled: isEnabled ?? this.isEnabled,
    offsetMinutes: offsetMinutes ?? this.offsetMinutes,
    vibrate: vibrate ?? this.vibrate,
    soundEnabled: soundEnabled ?? this.soundEnabled,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PrayerAlarmConfig copyWithCompanion(PrayerAlarmConfigsCompanion data) {
    return PrayerAlarmConfig(
      prayerKey: data.prayerKey.present ? data.prayerKey.value : this.prayerKey,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      offsetMinutes: data.offsetMinutes.present
          ? data.offsetMinutes.value
          : this.offsetMinutes,
      vibrate: data.vibrate.present ? data.vibrate.value : this.vibrate,
      soundEnabled: data.soundEnabled.present
          ? data.soundEnabled.value
          : this.soundEnabled,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrayerAlarmConfig(')
          ..write('prayerKey: $prayerKey, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('vibrate: $vibrate, ')
          ..write('soundEnabled: $soundEnabled, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    prayerKey,
    isEnabled,
    offsetMinutes,
    vibrate,
    soundEnabled,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrayerAlarmConfig &&
          other.prayerKey == this.prayerKey &&
          other.isEnabled == this.isEnabled &&
          other.offsetMinutes == this.offsetMinutes &&
          other.vibrate == this.vibrate &&
          other.soundEnabled == this.soundEnabled &&
          other.updatedAt == this.updatedAt);
}

class PrayerAlarmConfigsCompanion extends UpdateCompanion<PrayerAlarmConfig> {
  final Value<String> prayerKey;
  final Value<bool> isEnabled;
  final Value<int> offsetMinutes;
  final Value<bool> vibrate;
  final Value<bool> soundEnabled;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const PrayerAlarmConfigsCompanion({
    this.prayerKey = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.vibrate = const Value.absent(),
    this.soundEnabled = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrayerAlarmConfigsCompanion.insert({
    required String prayerKey,
    this.isEnabled = const Value.absent(),
    this.offsetMinutes = const Value.absent(),
    this.vibrate = const Value.absent(),
    this.soundEnabled = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : prayerKey = Value(prayerKey),
       updatedAt = Value(updatedAt);
  static Insertable<PrayerAlarmConfig> custom({
    Expression<String>? prayerKey,
    Expression<bool>? isEnabled,
    Expression<int>? offsetMinutes,
    Expression<bool>? vibrate,
    Expression<bool>? soundEnabled,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (prayerKey != null) 'prayer_key': prayerKey,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (offsetMinutes != null) 'offset_minutes': offsetMinutes,
      if (vibrate != null) 'vibrate': vibrate,
      if (soundEnabled != null) 'sound_enabled': soundEnabled,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrayerAlarmConfigsCompanion copyWith({
    Value<String>? prayerKey,
    Value<bool>? isEnabled,
    Value<int>? offsetMinutes,
    Value<bool>? vibrate,
    Value<bool>? soundEnabled,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return PrayerAlarmConfigsCompanion(
      prayerKey: prayerKey ?? this.prayerKey,
      isEnabled: isEnabled ?? this.isEnabled,
      offsetMinutes: offsetMinutes ?? this.offsetMinutes,
      vibrate: vibrate ?? this.vibrate,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (prayerKey.present) {
      map['prayer_key'] = Variable<String>(prayerKey.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (offsetMinutes.present) {
      map['offset_minutes'] = Variable<int>(offsetMinutes.value);
    }
    if (vibrate.present) {
      map['vibrate'] = Variable<bool>(vibrate.value);
    }
    if (soundEnabled.present) {
      map['sound_enabled'] = Variable<bool>(soundEnabled.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrayerAlarmConfigsCompanion(')
          ..write('prayerKey: $prayerKey, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('offsetMinutes: $offsetMinutes, ')
          ..write('vibrate: $vibrate, ')
          ..write('soundEnabled: $soundEnabled, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncHistoryLogsTable extends SyncHistoryLogs
    with TableInfo<$SyncHistoryLogsTable, SyncHistoryLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncHistoryLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peerDeviceIdMeta = const VerificationMeta(
    'peerDeviceId',
  );
  @override
  late final GeneratedColumn<String> peerDeviceId = GeneratedColumn<String>(
    'peer_device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peerNameMeta = const VerificationMeta(
    'peerName',
  );
  @override
  late final GeneratedColumn<String> peerName = GeneratedColumn<String>(
    'peer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peerRoleMeta = const VerificationMeta(
    'peerRole',
  );
  @override
  late final GeneratedColumn<String> peerRole = GeneratedColumn<String>(
    'peer_role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<int> syncedAt = GeneratedColumn<int>(
    'synced_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sentCountMeta = const VerificationMeta(
    'sentCount',
  );
  @override
  late final GeneratedColumn<int> sentCount = GeneratedColumn<int>(
    'sent_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receivedCountMeta = const VerificationMeta(
    'receivedCount',
  );
  @override
  late final GeneratedColumn<int> receivedCount = GeneratedColumn<int>(
    'received_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastPeerHlcMeta = const VerificationMeta(
    'lastPeerHlc',
  );
  @override
  late final GeneratedColumn<String> lastPeerHlc = GeneratedColumn<String>(
    'last_peer_hlc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncMethodMeta = const VerificationMeta(
    'syncMethod',
  );
  @override
  late final GeneratedColumn<String> syncMethod = GeneratedColumn<String>(
    'sync_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    peerDeviceId,
    peerName,
    peerRole,
    syncedAt,
    sentCount,
    receivedCount,
    lastPeerHlc,
    syncMethod,
    summary,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_history_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncHistoryLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('peer_device_id')) {
      context.handle(
        _peerDeviceIdMeta,
        peerDeviceId.isAcceptableOrUnknown(
          data['peer_device_id']!,
          _peerDeviceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_peerDeviceIdMeta);
    }
    if (data.containsKey('peer_name')) {
      context.handle(
        _peerNameMeta,
        peerName.isAcceptableOrUnknown(data['peer_name']!, _peerNameMeta),
      );
    } else if (isInserting) {
      context.missing(_peerNameMeta);
    }
    if (data.containsKey('peer_role')) {
      context.handle(
        _peerRoleMeta,
        peerRole.isAcceptableOrUnknown(data['peer_role']!, _peerRoleMeta),
      );
    } else if (isInserting) {
      context.missing(_peerRoleMeta);
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_syncedAtMeta);
    }
    if (data.containsKey('sent_count')) {
      context.handle(
        _sentCountMeta,
        sentCount.isAcceptableOrUnknown(data['sent_count']!, _sentCountMeta),
      );
    } else if (isInserting) {
      context.missing(_sentCountMeta);
    }
    if (data.containsKey('received_count')) {
      context.handle(
        _receivedCountMeta,
        receivedCount.isAcceptableOrUnknown(
          data['received_count']!,
          _receivedCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receivedCountMeta);
    }
    if (data.containsKey('last_peer_hlc')) {
      context.handle(
        _lastPeerHlcMeta,
        lastPeerHlc.isAcceptableOrUnknown(
          data['last_peer_hlc']!,
          _lastPeerHlcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastPeerHlcMeta);
    }
    if (data.containsKey('sync_method')) {
      context.handle(
        _syncMethodMeta,
        syncMethod.isAcceptableOrUnknown(data['sync_method']!, _syncMethodMeta),
      );
    } else if (isInserting) {
      context.missing(_syncMethodMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncHistoryLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncHistoryLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      peerDeviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_device_id'],
      )!,
      peerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_name'],
      )!,
      peerRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_role'],
      )!,
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}synced_at'],
      )!,
      sentCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sent_count'],
      )!,
      receivedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}received_count'],
      )!,
      lastPeerHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_peer_hlc'],
      )!,
      syncMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_method'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
    );
  }

  @override
  $SyncHistoryLogsTable createAlias(String alias) {
    return $SyncHistoryLogsTable(attachedDatabase, alias);
  }
}

class SyncHistoryLog extends DataClass implements Insertable<SyncHistoryLog> {
  final String id;
  final String peerDeviceId;
  final String peerName;
  final String peerRole;
  final int syncedAt;
  final int sentCount;
  final int receivedCount;
  final String lastPeerHlc;
  final String syncMethod;
  final String summary;
  const SyncHistoryLog({
    required this.id,
    required this.peerDeviceId,
    required this.peerName,
    required this.peerRole,
    required this.syncedAt,
    required this.sentCount,
    required this.receivedCount,
    required this.lastPeerHlc,
    required this.syncMethod,
    required this.summary,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['peer_device_id'] = Variable<String>(peerDeviceId);
    map['peer_name'] = Variable<String>(peerName);
    map['peer_role'] = Variable<String>(peerRole);
    map['synced_at'] = Variable<int>(syncedAt);
    map['sent_count'] = Variable<int>(sentCount);
    map['received_count'] = Variable<int>(receivedCount);
    map['last_peer_hlc'] = Variable<String>(lastPeerHlc);
    map['sync_method'] = Variable<String>(syncMethod);
    map['summary'] = Variable<String>(summary);
    return map;
  }

  SyncHistoryLogsCompanion toCompanion(bool nullToAbsent) {
    return SyncHistoryLogsCompanion(
      id: Value(id),
      peerDeviceId: Value(peerDeviceId),
      peerName: Value(peerName),
      peerRole: Value(peerRole),
      syncedAt: Value(syncedAt),
      sentCount: Value(sentCount),
      receivedCount: Value(receivedCount),
      lastPeerHlc: Value(lastPeerHlc),
      syncMethod: Value(syncMethod),
      summary: Value(summary),
    );
  }

  factory SyncHistoryLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncHistoryLog(
      id: serializer.fromJson<String>(json['id']),
      peerDeviceId: serializer.fromJson<String>(json['peerDeviceId']),
      peerName: serializer.fromJson<String>(json['peerName']),
      peerRole: serializer.fromJson<String>(json['peerRole']),
      syncedAt: serializer.fromJson<int>(json['syncedAt']),
      sentCount: serializer.fromJson<int>(json['sentCount']),
      receivedCount: serializer.fromJson<int>(json['receivedCount']),
      lastPeerHlc: serializer.fromJson<String>(json['lastPeerHlc']),
      syncMethod: serializer.fromJson<String>(json['syncMethod']),
      summary: serializer.fromJson<String>(json['summary']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'peerDeviceId': serializer.toJson<String>(peerDeviceId),
      'peerName': serializer.toJson<String>(peerName),
      'peerRole': serializer.toJson<String>(peerRole),
      'syncedAt': serializer.toJson<int>(syncedAt),
      'sentCount': serializer.toJson<int>(sentCount),
      'receivedCount': serializer.toJson<int>(receivedCount),
      'lastPeerHlc': serializer.toJson<String>(lastPeerHlc),
      'syncMethod': serializer.toJson<String>(syncMethod),
      'summary': serializer.toJson<String>(summary),
    };
  }

  SyncHistoryLog copyWith({
    String? id,
    String? peerDeviceId,
    String? peerName,
    String? peerRole,
    int? syncedAt,
    int? sentCount,
    int? receivedCount,
    String? lastPeerHlc,
    String? syncMethod,
    String? summary,
  }) => SyncHistoryLog(
    id: id ?? this.id,
    peerDeviceId: peerDeviceId ?? this.peerDeviceId,
    peerName: peerName ?? this.peerName,
    peerRole: peerRole ?? this.peerRole,
    syncedAt: syncedAt ?? this.syncedAt,
    sentCount: sentCount ?? this.sentCount,
    receivedCount: receivedCount ?? this.receivedCount,
    lastPeerHlc: lastPeerHlc ?? this.lastPeerHlc,
    syncMethod: syncMethod ?? this.syncMethod,
    summary: summary ?? this.summary,
  );
  SyncHistoryLog copyWithCompanion(SyncHistoryLogsCompanion data) {
    return SyncHistoryLog(
      id: data.id.present ? data.id.value : this.id,
      peerDeviceId: data.peerDeviceId.present
          ? data.peerDeviceId.value
          : this.peerDeviceId,
      peerName: data.peerName.present ? data.peerName.value : this.peerName,
      peerRole: data.peerRole.present ? data.peerRole.value : this.peerRole,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
      sentCount: data.sentCount.present ? data.sentCount.value : this.sentCount,
      receivedCount: data.receivedCount.present
          ? data.receivedCount.value
          : this.receivedCount,
      lastPeerHlc: data.lastPeerHlc.present
          ? data.lastPeerHlc.value
          : this.lastPeerHlc,
      syncMethod: data.syncMethod.present
          ? data.syncMethod.value
          : this.syncMethod,
      summary: data.summary.present ? data.summary.value : this.summary,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncHistoryLog(')
          ..write('id: $id, ')
          ..write('peerDeviceId: $peerDeviceId, ')
          ..write('peerName: $peerName, ')
          ..write('peerRole: $peerRole, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('sentCount: $sentCount, ')
          ..write('receivedCount: $receivedCount, ')
          ..write('lastPeerHlc: $lastPeerHlc, ')
          ..write('syncMethod: $syncMethod, ')
          ..write('summary: $summary')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    peerDeviceId,
    peerName,
    peerRole,
    syncedAt,
    sentCount,
    receivedCount,
    lastPeerHlc,
    syncMethod,
    summary,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncHistoryLog &&
          other.id == this.id &&
          other.peerDeviceId == this.peerDeviceId &&
          other.peerName == this.peerName &&
          other.peerRole == this.peerRole &&
          other.syncedAt == this.syncedAt &&
          other.sentCount == this.sentCount &&
          other.receivedCount == this.receivedCount &&
          other.lastPeerHlc == this.lastPeerHlc &&
          other.syncMethod == this.syncMethod &&
          other.summary == this.summary);
}

class SyncHistoryLogsCompanion extends UpdateCompanion<SyncHistoryLog> {
  final Value<String> id;
  final Value<String> peerDeviceId;
  final Value<String> peerName;
  final Value<String> peerRole;
  final Value<int> syncedAt;
  final Value<int> sentCount;
  final Value<int> receivedCount;
  final Value<String> lastPeerHlc;
  final Value<String> syncMethod;
  final Value<String> summary;
  final Value<int> rowid;
  const SyncHistoryLogsCompanion({
    this.id = const Value.absent(),
    this.peerDeviceId = const Value.absent(),
    this.peerName = const Value.absent(),
    this.peerRole = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.sentCount = const Value.absent(),
    this.receivedCount = const Value.absent(),
    this.lastPeerHlc = const Value.absent(),
    this.syncMethod = const Value.absent(),
    this.summary = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncHistoryLogsCompanion.insert({
    required String id,
    required String peerDeviceId,
    required String peerName,
    required String peerRole,
    required int syncedAt,
    required int sentCount,
    required int receivedCount,
    required String lastPeerHlc,
    required String syncMethod,
    required String summary,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       peerDeviceId = Value(peerDeviceId),
       peerName = Value(peerName),
       peerRole = Value(peerRole),
       syncedAt = Value(syncedAt),
       sentCount = Value(sentCount),
       receivedCount = Value(receivedCount),
       lastPeerHlc = Value(lastPeerHlc),
       syncMethod = Value(syncMethod),
       summary = Value(summary);
  static Insertable<SyncHistoryLog> custom({
    Expression<String>? id,
    Expression<String>? peerDeviceId,
    Expression<String>? peerName,
    Expression<String>? peerRole,
    Expression<int>? syncedAt,
    Expression<int>? sentCount,
    Expression<int>? receivedCount,
    Expression<String>? lastPeerHlc,
    Expression<String>? syncMethod,
    Expression<String>? summary,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (peerDeviceId != null) 'peer_device_id': peerDeviceId,
      if (peerName != null) 'peer_name': peerName,
      if (peerRole != null) 'peer_role': peerRole,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (sentCount != null) 'sent_count': sentCount,
      if (receivedCount != null) 'received_count': receivedCount,
      if (lastPeerHlc != null) 'last_peer_hlc': lastPeerHlc,
      if (syncMethod != null) 'sync_method': syncMethod,
      if (summary != null) 'summary': summary,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncHistoryLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? peerDeviceId,
    Value<String>? peerName,
    Value<String>? peerRole,
    Value<int>? syncedAt,
    Value<int>? sentCount,
    Value<int>? receivedCount,
    Value<String>? lastPeerHlc,
    Value<String>? syncMethod,
    Value<String>? summary,
    Value<int>? rowid,
  }) {
    return SyncHistoryLogsCompanion(
      id: id ?? this.id,
      peerDeviceId: peerDeviceId ?? this.peerDeviceId,
      peerName: peerName ?? this.peerName,
      peerRole: peerRole ?? this.peerRole,
      syncedAt: syncedAt ?? this.syncedAt,
      sentCount: sentCount ?? this.sentCount,
      receivedCount: receivedCount ?? this.receivedCount,
      lastPeerHlc: lastPeerHlc ?? this.lastPeerHlc,
      syncMethod: syncMethod ?? this.syncMethod,
      summary: summary ?? this.summary,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (peerDeviceId.present) {
      map['peer_device_id'] = Variable<String>(peerDeviceId.value);
    }
    if (peerName.present) {
      map['peer_name'] = Variable<String>(peerName.value);
    }
    if (peerRole.present) {
      map['peer_role'] = Variable<String>(peerRole.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<int>(syncedAt.value);
    }
    if (sentCount.present) {
      map['sent_count'] = Variable<int>(sentCount.value);
    }
    if (receivedCount.present) {
      map['received_count'] = Variable<int>(receivedCount.value);
    }
    if (lastPeerHlc.present) {
      map['last_peer_hlc'] = Variable<String>(lastPeerHlc.value);
    }
    if (syncMethod.present) {
      map['sync_method'] = Variable<String>(syncMethod.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncHistoryLogsCompanion(')
          ..write('id: $id, ')
          ..write('peerDeviceId: $peerDeviceId, ')
          ..write('peerName: $peerName, ')
          ..write('peerRole: $peerRole, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('sentCount: $sentCount, ')
          ..write('receivedCount: $receivedCount, ')
          ..write('lastPeerHlc: $lastPeerHlc, ')
          ..write('syncMethod: $syncMethod, ')
          ..write('summary: $summary, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WalletsTable wallets = $WalletsTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $AssetsTable assets = $AssetsTable(this);
  late final $StockOpnameSessionsTable stockOpnameSessions =
      $StockOpnameSessionsTable(this);
  late final $StockOpnameItemsTable stockOpnameItems = $StockOpnameItemsTable(
    this,
  );
  late final $VehiclesTable vehicles = $VehiclesTable(this);
  late final $VehicleLogsTable vehicleLogs = $VehicleLogsTable(this);
  late final $VehicleTripsTable vehicleTrips = $VehicleTripsTable(this);
  late final $InstallmentPlansTable installmentPlans = $InstallmentPlansTable(
    this,
  );
  late final $InstallmentPaymentsTable installmentPayments =
      $InstallmentPaymentsTable(this);
  late final $PrayerAlarmConfigsTable prayerAlarmConfigs =
      $PrayerAlarmConfigsTable(this);
  late final $SyncHistoryLogsTable syncHistoryLogs = $SyncHistoryLogsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    wallets,
    transactions,
    assets,
    stockOpnameSessions,
    stockOpnameItems,
    vehicles,
    vehicleLogs,
    vehicleTrips,
    installmentPlans,
    installmentPayments,
    prayerAlarmConfigs,
    syncHistoryLogs,
  ];
}

typedef $$WalletsTableCreateCompanionBuilder = WalletsCompanion Function({
  required String id,
  required String name,
  Value<String> walletType,
  Value<int> initialBalanceIdr,
  Value<String> colorHex,
  Value<String> ownerRole,
  Value<int> creditLimitIdr,
  Value<int?> statementDay,
  Value<int?> dueDay,
  required int createdAt,
  required int updatedAt,
  required String hlc,
  required String authorId,
  required String authorName,
  Value<bool> isDeleted,
  Value<int> rowid,
});
typedef $$WalletsTableUpdateCompanionBuilder = WalletsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> walletType,
  Value<int> initialBalanceIdr,
  Value<String> colorHex,
  Value<String> ownerRole,
  Value<int> creditLimitIdr,
  Value<int?> statementDay,
  Value<int?> dueDay,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<String> hlc,
  Value<String> authorId,
  Value<String> authorName,
  Value<bool> isDeleted,
  Value<int> rowid,
});

class $$WalletsTableFilterComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableFilterComposer({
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

  ColumnFilters<String> get walletType => $composableBuilder(
    column: $table.walletType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get initialBalanceIdr => $composableBuilder(
    column: $table.initialBalanceIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerRole => $composableBuilder(
    column: $table.ownerRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditLimitIdr => $composableBuilder(
    column: $table.creditLimitIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get statementDay => $composableBuilder(
    column: $table.statementDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueDay => $composableBuilder(
    column: $table.dueDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WalletsTableOrderingComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableOrderingComposer({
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

  ColumnOrderings<String> get walletType => $composableBuilder(
    column: $table.walletType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get initialBalanceIdr => $composableBuilder(
    column: $table.initialBalanceIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerRole => $composableBuilder(
    column: $table.ownerRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditLimitIdr => $composableBuilder(
    column: $table.creditLimitIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get statementDay => $composableBuilder(
    column: $table.statementDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueDay => $composableBuilder(
    column: $table.dueDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WalletsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WalletsTable> {
  $$WalletsTableAnnotationComposer({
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

  GeneratedColumn<String> get walletType => $composableBuilder(
    column: $table.walletType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get initialBalanceIdr => $composableBuilder(
    column: $table.initialBalanceIdr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<String> get ownerRole =>
      $composableBuilder(column: $table.ownerRole, builder: (column) => column);

  GeneratedColumn<int> get creditLimitIdr => $composableBuilder(
    column: $table.creditLimitIdr,
    builder: (column) => column,
  );

  GeneratedColumn<int> get statementDay => $composableBuilder(
    column: $table.statementDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dueDay =>
      $composableBuilder(column: $table.dueDay, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$WalletsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WalletsTable,
          Wallet,
          $$WalletsTableFilterComposer,
          $$WalletsTableOrderingComposer,
          $$WalletsTableAnnotationComposer,
          $$WalletsTableCreateCompanionBuilder,
          $$WalletsTableUpdateCompanionBuilder,
          (Wallet, BaseReferences<_$AppDatabase, $WalletsTable, Wallet>),
          Wallet,
          PrefetchHooks Function()
        > {
  $$WalletsTableTableManager(_$AppDatabase db, $WalletsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WalletsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WalletsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WalletsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> walletType = const Value.absent(),
                Value<int> initialBalanceIdr = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<String> ownerRole = const Value.absent(),
                Value<int> creditLimitIdr = const Value.absent(),
                Value<int?> statementDay = const Value.absent(),
                Value<int?> dueDay = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WalletsCompanion(
                id: id,
                name: name,
                walletType: walletType,
                initialBalanceIdr: initialBalanceIdr,
                colorHex: colorHex,
                ownerRole: ownerRole,
                creditLimitIdr: creditLimitIdr,
                statementDay: statementDay,
                dueDay: dueDay,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> walletType = const Value.absent(),
                Value<int> initialBalanceIdr = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<String> ownerRole = const Value.absent(),
                Value<int> creditLimitIdr = const Value.absent(),
                Value<int?> statementDay = const Value.absent(),
                Value<int?> dueDay = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WalletsCompanion.insert(
                id: id,
                name: name,
                walletType: walletType,
                initialBalanceIdr: initialBalanceIdr,
                colorHex: colorHex,
                ownerRole: ownerRole,
                creditLimitIdr: creditLimitIdr,
                statementDay: statementDay,
                dueDay: dueDay,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WalletsTable, Wallet>(table),
                  BaseReferences<_$AppDatabase, $WalletsTable, Wallet>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WalletsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WalletsTable,
      Wallet,
      $$WalletsTableFilterComposer,
      $$WalletsTableOrderingComposer,
      $$WalletsTableAnnotationComposer,
      $$WalletsTableCreateCompanionBuilder,
      $$WalletsTableUpdateCompanionBuilder,
      (Wallet, BaseReferences<_$AppDatabase, $WalletsTable, Wallet>),
      Wallet,
      PrefetchHooks Function()
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      required String id,
      required String type,
      required int amountIdr,
      required String category,
      required String walletId,
      required int transactionDate,
      Value<String> note,
      Value<String?> linkedSourceType,
      Value<String?> linkedSourceId,
      required int createdAt,
      required int updatedAt,
      required String hlc,
      required String authorId,
      required String authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<int> amountIdr,
      Value<String> category,
      Value<String> walletId,
      Value<int> transactionDate,
      Value<String> note,
      Value<String?> linkedSourceType,
      Value<String?> linkedSourceId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> hlc,
      Value<String> authorId,
      Value<String> authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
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

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountIdr => $composableBuilder(
    column: $table.amountIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get walletId => $composableBuilder(
    column: $table.walletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedSourceType => $composableBuilder(
    column: $table.linkedSourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedSourceId => $composableBuilder(
    column: $table.linkedSourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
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

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountIdr => $composableBuilder(
    column: $table.amountIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get walletId => $composableBuilder(
    column: $table.walletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedSourceType => $composableBuilder(
    column: $table.linkedSourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedSourceId => $composableBuilder(
    column: $table.linkedSourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get amountIdr =>
      $composableBuilder(column: $table.amountIdr, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<int> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get linkedSourceType => $composableBuilder(
    column: $table.linkedSourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedSourceId => $composableBuilder(
    column: $table.linkedSourceId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          FinanceTransaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (
            FinanceTransaction,
            BaseReferences<
              _$AppDatabase,
              $TransactionsTable,
              FinanceTransaction
            >,
          ),
          FinanceTransaction,
          PrefetchHooks Function()
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> amountIdr = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> walletId = const Value.absent(),
                Value<int> transactionDate = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String?> linkedSourceType = const Value.absent(),
                Value<String?> linkedSourceId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                type: type,
                amountIdr: amountIdr,
                category: category,
                walletId: walletId,
                transactionDate: transactionDate,
                note: note,
                linkedSourceType: linkedSourceType,
                linkedSourceId: linkedSourceId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                required int amountIdr,
                required String category,
                required String walletId,
                required int transactionDate,
                Value<String> note = const Value.absent(),
                Value<String?> linkedSourceType = const Value.absent(),
                Value<String?> linkedSourceId = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                type: type,
                amountIdr: amountIdr,
                category: category,
                walletId: walletId,
                transactionDate: transactionDate,
                note: note,
                linkedSourceType: linkedSourceType,
                linkedSourceId: linkedSourceId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, FinanceTransaction>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TransactionsTable,
                    FinanceTransaction
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      FinanceTransaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (
        FinanceTransaction,
        BaseReferences<_$AppDatabase, $TransactionsTable, FinanceTransaction>,
      ),
      FinanceTransaction,
      PrefetchHooks Function()
    >;
typedef $$AssetsTableCreateCompanionBuilder = AssetsCompanion Function({
  required String id,
  required String name,
  required String category,
  required String roomLocation,
  required int purchaseDate,
  Value<int> purchasePriceIdr,
  Value<int> expectedQty,
  Value<int> lastActualQty,
  Value<String> condition,
  Value<int?> lastOpnameAt,
  Value<String> note,
  required int createdAt,
  required int updatedAt,
  required String hlc,
  required String authorId,
  required String authorName,
  Value<bool> isDeleted,
  Value<int> rowid,
});
typedef $$AssetsTableUpdateCompanionBuilder = AssetsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> category,
  Value<String> roomLocation,
  Value<int> purchaseDate,
  Value<int> purchasePriceIdr,
  Value<int> expectedQty,
  Value<int> lastActualQty,
  Value<String> condition,
  Value<int?> lastOpnameAt,
  Value<String> note,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<String> hlc,
  Value<String> authorId,
  Value<String> authorName,
  Value<bool> isDeleted,
  Value<int> rowid,
});

class $$AssetsTableFilterComposer
    extends Composer<_$AppDatabase, $AssetsTable> {
  $$AssetsTableFilterComposer({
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

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomLocation => $composableBuilder(
    column: $table.roomLocation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get purchasePriceIdr => $composableBuilder(
    column: $table.purchasePriceIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedQty => $composableBuilder(
    column: $table.expectedQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastActualQty => $composableBuilder(
    column: $table.lastActualQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastOpnameAt => $composableBuilder(
    column: $table.lastOpnameAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AssetsTableOrderingComposer
    extends Composer<_$AppDatabase, $AssetsTable> {
  $$AssetsTableOrderingComposer({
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

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomLocation => $composableBuilder(
    column: $table.roomLocation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get purchasePriceIdr => $composableBuilder(
    column: $table.purchasePriceIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedQty => $composableBuilder(
    column: $table.expectedQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastActualQty => $composableBuilder(
    column: $table.lastActualQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastOpnameAt => $composableBuilder(
    column: $table.lastOpnameAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AssetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AssetsTable> {
  $$AssetsTableAnnotationComposer({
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

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get roomLocation => $composableBuilder(
    column: $table.roomLocation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get purchasePriceIdr => $composableBuilder(
    column: $table.purchasePriceIdr,
    builder: (column) => column,
  );

  GeneratedColumn<int> get expectedQty => $composableBuilder(
    column: $table.expectedQty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastActualQty => $composableBuilder(
    column: $table.lastActualQty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<int> get lastOpnameAt => $composableBuilder(
    column: $table.lastOpnameAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$AssetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AssetsTable,
          Asset,
          $$AssetsTableFilterComposer,
          $$AssetsTableOrderingComposer,
          $$AssetsTableAnnotationComposer,
          $$AssetsTableCreateCompanionBuilder,
          $$AssetsTableUpdateCompanionBuilder,
          (Asset, BaseReferences<_$AppDatabase, $AssetsTable, Asset>),
          Asset,
          PrefetchHooks Function()
        > {
  $$AssetsTableTableManager(_$AppDatabase db, $AssetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AssetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AssetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AssetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> roomLocation = const Value.absent(),
                Value<int> purchaseDate = const Value.absent(),
                Value<int> purchasePriceIdr = const Value.absent(),
                Value<int> expectedQty = const Value.absent(),
                Value<int> lastActualQty = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<int?> lastOpnameAt = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AssetsCompanion(
                id: id,
                name: name,
                category: category,
                roomLocation: roomLocation,
                purchaseDate: purchaseDate,
                purchasePriceIdr: purchasePriceIdr,
                expectedQty: expectedQty,
                lastActualQty: lastActualQty,
                condition: condition,
                lastOpnameAt: lastOpnameAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String category,
                required String roomLocation,
                required int purchaseDate,
                Value<int> purchasePriceIdr = const Value.absent(),
                Value<int> expectedQty = const Value.absent(),
                Value<int> lastActualQty = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<int?> lastOpnameAt = const Value.absent(),
                Value<String> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AssetsCompanion.insert(
                id: id,
                name: name,
                category: category,
                roomLocation: roomLocation,
                purchaseDate: purchaseDate,
                purchasePriceIdr: purchasePriceIdr,
                expectedQty: expectedQty,
                lastActualQty: lastActualQty,
                condition: condition,
                lastOpnameAt: lastOpnameAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AssetsTable, Asset>(table),
                  BaseReferences<_$AppDatabase, $AssetsTable, Asset>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AssetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AssetsTable,
      Asset,
      $$AssetsTableFilterComposer,
      $$AssetsTableOrderingComposer,
      $$AssetsTableAnnotationComposer,
      $$AssetsTableCreateCompanionBuilder,
      $$AssetsTableUpdateCompanionBuilder,
      (Asset, BaseReferences<_$AppDatabase, $AssetsTable, Asset>),
      Asset,
      PrefetchHooks Function()
    >;
typedef $$StockOpnameSessionsTableCreateCompanionBuilder =
    StockOpnameSessionsCompanion Function({
      required String id,
      required String title,
      required int sessionDate,
      Value<String?> roomFilter,
      Value<String> status,
      Value<String> note,
      required int createdAt,
      required int updatedAt,
      required String hlc,
      required String authorId,
      required String authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$StockOpnameSessionsTableUpdateCompanionBuilder =
    StockOpnameSessionsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<int> sessionDate,
      Value<String?> roomFilter,
      Value<String> status,
      Value<String> note,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> hlc,
      Value<String> authorId,
      Value<String> authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$StockOpnameSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $StockOpnameSessionsTable> {
  $$StockOpnameSessionsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomFilter => $composableBuilder(
    column: $table.roomFilter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StockOpnameSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $StockOpnameSessionsTable> {
  $$StockOpnameSessionsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomFilter => $composableBuilder(
    column: $table.roomFilter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StockOpnameSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StockOpnameSessionsTable> {
  $$StockOpnameSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get sessionDate => $composableBuilder(
    column: $table.sessionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get roomFilter => $composableBuilder(
    column: $table.roomFilter,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$StockOpnameSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StockOpnameSessionsTable,
          StockOpnameSession,
          $$StockOpnameSessionsTableFilterComposer,
          $$StockOpnameSessionsTableOrderingComposer,
          $$StockOpnameSessionsTableAnnotationComposer,
          $$StockOpnameSessionsTableCreateCompanionBuilder,
          $$StockOpnameSessionsTableUpdateCompanionBuilder,
          (
            StockOpnameSession,
            BaseReferences<
              _$AppDatabase,
              $StockOpnameSessionsTable,
              StockOpnameSession
            >,
          ),
          StockOpnameSession,
          PrefetchHooks Function()
        > {
  $$StockOpnameSessionsTableTableManager(
    _$AppDatabase db,
    $StockOpnameSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StockOpnameSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StockOpnameSessionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StockOpnameSessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> sessionDate = const Value.absent(),
                Value<String?> roomFilter = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StockOpnameSessionsCompanion(
                id: id,
                title: title,
                sessionDate: sessionDate,
                roomFilter: roomFilter,
                status: status,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required int sessionDate,
                Value<String?> roomFilter = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StockOpnameSessionsCompanion.insert(
                id: id,
                title: title,
                sessionDate: sessionDate,
                roomFilter: roomFilter,
                status: status,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StockOpnameSessionsTable, StockOpnameSession>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $StockOpnameSessionsTable,
                    StockOpnameSession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StockOpnameSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StockOpnameSessionsTable,
      StockOpnameSession,
      $$StockOpnameSessionsTableFilterComposer,
      $$StockOpnameSessionsTableOrderingComposer,
      $$StockOpnameSessionsTableAnnotationComposer,
      $$StockOpnameSessionsTableCreateCompanionBuilder,
      $$StockOpnameSessionsTableUpdateCompanionBuilder,
      (
        StockOpnameSession,
        BaseReferences<
          _$AppDatabase,
          $StockOpnameSessionsTable,
          StockOpnameSession
        >,
      ),
      StockOpnameSession,
      PrefetchHooks Function()
    >;
typedef $$StockOpnameItemsTableCreateCompanionBuilder =
    StockOpnameItemsCompanion Function({
      required String id,
      required String sessionId,
      required String assetId,
      required int expectedQty,
      required int actualQty,
      Value<String> condition,
      Value<bool> isChecked,
      required int checkedAt,
      Value<String> note,
      required int createdAt,
      required int updatedAt,
      required String hlc,
      required String authorId,
      required String authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$StockOpnameItemsTableUpdateCompanionBuilder =
    StockOpnameItemsCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<String> assetId,
      Value<int> expectedQty,
      Value<int> actualQty,
      Value<String> condition,
      Value<bool> isChecked,
      Value<int> checkedAt,
      Value<String> note,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> hlc,
      Value<String> authorId,
      Value<String> authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$StockOpnameItemsTableFilterComposer
    extends Composer<_$AppDatabase, $StockOpnameItemsTable> {
  $$StockOpnameItemsTableFilterComposer({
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

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assetId => $composableBuilder(
    column: $table.assetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expectedQty => $composableBuilder(
    column: $table.expectedQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualQty => $composableBuilder(
    column: $table.actualQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isChecked => $composableBuilder(
    column: $table.isChecked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get checkedAt => $composableBuilder(
    column: $table.checkedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StockOpnameItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $StockOpnameItemsTable> {
  $$StockOpnameItemsTableOrderingComposer({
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

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assetId => $composableBuilder(
    column: $table.assetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expectedQty => $composableBuilder(
    column: $table.expectedQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualQty => $composableBuilder(
    column: $table.actualQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isChecked => $composableBuilder(
    column: $table.isChecked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get checkedAt => $composableBuilder(
    column: $table.checkedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StockOpnameItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StockOpnameItemsTable> {
  $$StockOpnameItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get assetId =>
      $composableBuilder(column: $table.assetId, builder: (column) => column);

  GeneratedColumn<int> get expectedQty => $composableBuilder(
    column: $table.expectedQty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualQty =>
      $composableBuilder(column: $table.actualQty, builder: (column) => column);

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<bool> get isChecked =>
      $composableBuilder(column: $table.isChecked, builder: (column) => column);

  GeneratedColumn<int> get checkedAt =>
      $composableBuilder(column: $table.checkedAt, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$StockOpnameItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StockOpnameItemsTable,
          StockOpnameItem,
          $$StockOpnameItemsTableFilterComposer,
          $$StockOpnameItemsTableOrderingComposer,
          $$StockOpnameItemsTableAnnotationComposer,
          $$StockOpnameItemsTableCreateCompanionBuilder,
          $$StockOpnameItemsTableUpdateCompanionBuilder,
          (
            StockOpnameItem,
            BaseReferences<
              _$AppDatabase,
              $StockOpnameItemsTable,
              StockOpnameItem
            >,
          ),
          StockOpnameItem,
          PrefetchHooks Function()
        > {
  $$StockOpnameItemsTableTableManager(
    _$AppDatabase db,
    $StockOpnameItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StockOpnameItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StockOpnameItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StockOpnameItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<String> assetId = const Value.absent(),
                Value<int> expectedQty = const Value.absent(),
                Value<int> actualQty = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<bool> isChecked = const Value.absent(),
                Value<int> checkedAt = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StockOpnameItemsCompanion(
                id: id,
                sessionId: sessionId,
                assetId: assetId,
                expectedQty: expectedQty,
                actualQty: actualQty,
                condition: condition,
                isChecked: isChecked,
                checkedAt: checkedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required String assetId,
                required int expectedQty,
                required int actualQty,
                Value<String> condition = const Value.absent(),
                Value<bool> isChecked = const Value.absent(),
                required int checkedAt,
                Value<String> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StockOpnameItemsCompanion.insert(
                id: id,
                sessionId: sessionId,
                assetId: assetId,
                expectedQty: expectedQty,
                actualQty: actualQty,
                condition: condition,
                isChecked: isChecked,
                checkedAt: checkedAt,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StockOpnameItemsTable, StockOpnameItem>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StockOpnameItemsTable,
                    StockOpnameItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StockOpnameItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StockOpnameItemsTable,
      StockOpnameItem,
      $$StockOpnameItemsTableFilterComposer,
      $$StockOpnameItemsTableOrderingComposer,
      $$StockOpnameItemsTableAnnotationComposer,
      $$StockOpnameItemsTableCreateCompanionBuilder,
      $$StockOpnameItemsTableUpdateCompanionBuilder,
      (
        StockOpnameItem,
        BaseReferences<_$AppDatabase, $StockOpnameItemsTable, StockOpnameItem>,
      ),
      StockOpnameItem,
      PrefetchHooks Function()
    >;
typedef $$VehiclesTableCreateCompanionBuilder = VehiclesCompanion Function({
  required String id,
  required String name,
  required String vehicleType,
  required String plateNumber,
  required String brandModel,
  Value<int> year,
  Value<int> initialOdometerKm,
  Value<int> currentOdometerKm,
  Value<int?> annualTaxDueDate,
  Value<int?> fiveYearTaxDueDate,
  Value<int> estimatedTaxIdr,
  Value<String> note,
  required int createdAt,
  required int updatedAt,
  required String hlc,
  required String authorId,
  required String authorName,
  Value<bool> isDeleted,
  Value<int> rowid,
});
typedef $$VehiclesTableUpdateCompanionBuilder = VehiclesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> vehicleType,
  Value<String> plateNumber,
  Value<String> brandModel,
  Value<int> year,
  Value<int> initialOdometerKm,
  Value<int> currentOdometerKm,
  Value<int?> annualTaxDueDate,
  Value<int?> fiveYearTaxDueDate,
  Value<int> estimatedTaxIdr,
  Value<String> note,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<String> hlc,
  Value<String> authorId,
  Value<String> authorName,
  Value<bool> isDeleted,
  Value<int> rowid,
});

class $$VehiclesTableFilterComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableFilterComposer({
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

  ColumnFilters<String> get vehicleType => $composableBuilder(
    column: $table.vehicleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plateNumber => $composableBuilder(
    column: $table.plateNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandModel => $composableBuilder(
    column: $table.brandModel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get initialOdometerKm => $composableBuilder(
    column: $table.initialOdometerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentOdometerKm => $composableBuilder(
    column: $table.currentOdometerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get annualTaxDueDate => $composableBuilder(
    column: $table.annualTaxDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fiveYearTaxDueDate => $composableBuilder(
    column: $table.fiveYearTaxDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedTaxIdr => $composableBuilder(
    column: $table.estimatedTaxIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VehiclesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableOrderingComposer({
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

  ColumnOrderings<String> get vehicleType => $composableBuilder(
    column: $table.vehicleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plateNumber => $composableBuilder(
    column: $table.plateNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandModel => $composableBuilder(
    column: $table.brandModel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get initialOdometerKm => $composableBuilder(
    column: $table.initialOdometerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentOdometerKm => $composableBuilder(
    column: $table.currentOdometerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get annualTaxDueDate => $composableBuilder(
    column: $table.annualTaxDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fiveYearTaxDueDate => $composableBuilder(
    column: $table.fiveYearTaxDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedTaxIdr => $composableBuilder(
    column: $table.estimatedTaxIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehiclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableAnnotationComposer({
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

  GeneratedColumn<String> get vehicleType => $composableBuilder(
    column: $table.vehicleType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get plateNumber => $composableBuilder(
    column: $table.plateNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get brandModel => $composableBuilder(
    column: $table.brandModel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get initialOdometerKm => $composableBuilder(
    column: $table.initialOdometerKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentOdometerKm => $composableBuilder(
    column: $table.currentOdometerKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get annualTaxDueDate => $composableBuilder(
    column: $table.annualTaxDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fiveYearTaxDueDate => $composableBuilder(
    column: $table.fiveYearTaxDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedTaxIdr => $composableBuilder(
    column: $table.estimatedTaxIdr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$VehiclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiclesTable,
          Vehicle,
          $$VehiclesTableFilterComposer,
          $$VehiclesTableOrderingComposer,
          $$VehiclesTableAnnotationComposer,
          $$VehiclesTableCreateCompanionBuilder,
          $$VehiclesTableUpdateCompanionBuilder,
          (Vehicle, BaseReferences<_$AppDatabase, $VehiclesTable, Vehicle>),
          Vehicle,
          PrefetchHooks Function()
        > {
  $$VehiclesTableTableManager(_$AppDatabase db, $VehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> vehicleType = const Value.absent(),
                Value<String> plateNumber = const Value.absent(),
                Value<String> brandModel = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<int> initialOdometerKm = const Value.absent(),
                Value<int> currentOdometerKm = const Value.absent(),
                Value<int?> annualTaxDueDate = const Value.absent(),
                Value<int?> fiveYearTaxDueDate = const Value.absent(),
                Value<int> estimatedTaxIdr = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                name: name,
                vehicleType: vehicleType,
                plateNumber: plateNumber,
                brandModel: brandModel,
                year: year,
                initialOdometerKm: initialOdometerKm,
                currentOdometerKm: currentOdometerKm,
                annualTaxDueDate: annualTaxDueDate,
                fiveYearTaxDueDate: fiveYearTaxDueDate,
                estimatedTaxIdr: estimatedTaxIdr,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String vehicleType,
                required String plateNumber,
                required String brandModel,
                Value<int> year = const Value.absent(),
                Value<int> initialOdometerKm = const Value.absent(),
                Value<int> currentOdometerKm = const Value.absent(),
                Value<int?> annualTaxDueDate = const Value.absent(),
                Value<int?> fiveYearTaxDueDate = const Value.absent(),
                Value<int> estimatedTaxIdr = const Value.absent(),
                Value<String> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                name: name,
                vehicleType: vehicleType,
                plateNumber: plateNumber,
                brandModel: brandModel,
                year: year,
                initialOdometerKm: initialOdometerKm,
                currentOdometerKm: currentOdometerKm,
                annualTaxDueDate: annualTaxDueDate,
                fiveYearTaxDueDate: fiveYearTaxDueDate,
                estimatedTaxIdr: estimatedTaxIdr,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehiclesTable, Vehicle>(table),
                  BaseReferences<_$AppDatabase, $VehiclesTable, Vehicle>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiclesTable,
      Vehicle,
      $$VehiclesTableFilterComposer,
      $$VehiclesTableOrderingComposer,
      $$VehiclesTableAnnotationComposer,
      $$VehiclesTableCreateCompanionBuilder,
      $$VehiclesTableUpdateCompanionBuilder,
      (Vehicle, BaseReferences<_$AppDatabase, $VehiclesTable, Vehicle>),
      Vehicle,
      PrefetchHooks Function()
    >;
typedef $$VehicleLogsTableCreateCompanionBuilder =
    VehicleLogsCompanion Function({
      required String id,
      required String vehicleId,
      required String logType,
      required String componentPoint,
      Value<String?> customCategoryLabel,
      required int serviceDate,
      required int odometerKm,
      Value<double?> fuelLitres,
      Value<int?> pricePerLitreIdr,
      Value<bool> isFullTank,
      Value<double?> calculatedKmPerLitre,
      Value<int> totalCostIdr,
      Value<String?> walletId,
      Value<int?> nextDueDate,
      Value<int?> nextDueOdometerKm,
      Value<double?> nextDueEngineHours,
      Value<double?> oilTopUpLitres,
      Value<String?> oilLevelStatus,
      Value<bool> isScheduleResolved,
      Value<String> note,
      required int createdAt,
      required int updatedAt,
      required String hlc,
      required String authorId,
      required String authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$VehicleLogsTableUpdateCompanionBuilder =
    VehicleLogsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> logType,
      Value<String> componentPoint,
      Value<String?> customCategoryLabel,
      Value<int> serviceDate,
      Value<int> odometerKm,
      Value<double?> fuelLitres,
      Value<int?> pricePerLitreIdr,
      Value<bool> isFullTank,
      Value<double?> calculatedKmPerLitre,
      Value<int> totalCostIdr,
      Value<String?> walletId,
      Value<int?> nextDueDate,
      Value<int?> nextDueOdometerKm,
      Value<double?> nextDueEngineHours,
      Value<double?> oilTopUpLitres,
      Value<String?> oilLevelStatus,
      Value<bool> isScheduleResolved,
      Value<String> note,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> hlc,
      Value<String> authorId,
      Value<String> authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$VehicleLogsTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleLogsTable> {
  $$VehicleLogsTableFilterComposer({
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

  ColumnFilters<String> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logType => $composableBuilder(
    column: $table.logType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get componentPoint => $composableBuilder(
    column: $table.componentPoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customCategoryLabel => $composableBuilder(
    column: $table.customCategoryLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerKm => $composableBuilder(
    column: $table.odometerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fuelLitres => $composableBuilder(
    column: $table.fuelLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pricePerLitreIdr => $composableBuilder(
    column: $table.pricePerLitreIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFullTank => $composableBuilder(
    column: $table.isFullTank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calculatedKmPerLitre => $composableBuilder(
    column: $table.calculatedKmPerLitre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalCostIdr => $composableBuilder(
    column: $table.totalCostIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get walletId => $composableBuilder(
    column: $table.walletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextDueOdometerKm => $composableBuilder(
    column: $table.nextDueOdometerKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nextDueEngineHours => $composableBuilder(
    column: $table.nextDueEngineHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get oilTopUpLitres => $composableBuilder(
    column: $table.oilTopUpLitres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oilLevelStatus => $composableBuilder(
    column: $table.oilLevelStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isScheduleResolved => $composableBuilder(
    column: $table.isScheduleResolved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VehicleLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleLogsTable> {
  $$VehicleLogsTableOrderingComposer({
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

  ColumnOrderings<String> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logType => $composableBuilder(
    column: $table.logType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get componentPoint => $composableBuilder(
    column: $table.componentPoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customCategoryLabel => $composableBuilder(
    column: $table.customCategoryLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerKm => $composableBuilder(
    column: $table.odometerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fuelLitres => $composableBuilder(
    column: $table.fuelLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pricePerLitreIdr => $composableBuilder(
    column: $table.pricePerLitreIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFullTank => $composableBuilder(
    column: $table.isFullTank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calculatedKmPerLitre => $composableBuilder(
    column: $table.calculatedKmPerLitre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalCostIdr => $composableBuilder(
    column: $table.totalCostIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get walletId => $composableBuilder(
    column: $table.walletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextDueOdometerKm => $composableBuilder(
    column: $table.nextDueOdometerKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nextDueEngineHours => $composableBuilder(
    column: $table.nextDueEngineHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get oilTopUpLitres => $composableBuilder(
    column: $table.oilTopUpLitres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oilLevelStatus => $composableBuilder(
    column: $table.oilLevelStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isScheduleResolved => $composableBuilder(
    column: $table.isScheduleResolved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehicleLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleLogsTable> {
  $$VehicleLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<String> get logType =>
      $composableBuilder(column: $table.logType, builder: (column) => column);

  GeneratedColumn<String> get componentPoint => $composableBuilder(
    column: $table.componentPoint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customCategoryLabel => $composableBuilder(
    column: $table.customCategoryLabel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get serviceDate => $composableBuilder(
    column: $table.serviceDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerKm => $composableBuilder(
    column: $table.odometerKm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fuelLitres => $composableBuilder(
    column: $table.fuelLitres,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pricePerLitreIdr => $composableBuilder(
    column: $table.pricePerLitreIdr,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFullTank => $composableBuilder(
    column: $table.isFullTank,
    builder: (column) => column,
  );

  GeneratedColumn<double> get calculatedKmPerLitre => $composableBuilder(
    column: $table.calculatedKmPerLitre,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalCostIdr => $composableBuilder(
    column: $table.totalCostIdr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<int> get nextDueDate => $composableBuilder(
    column: $table.nextDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nextDueOdometerKm => $composableBuilder(
    column: $table.nextDueOdometerKm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get nextDueEngineHours => $composableBuilder(
    column: $table.nextDueEngineHours,
    builder: (column) => column,
  );

  GeneratedColumn<double> get oilTopUpLitres => $composableBuilder(
    column: $table.oilTopUpLitres,
    builder: (column) => column,
  );

  GeneratedColumn<String> get oilLevelStatus => $composableBuilder(
    column: $table.oilLevelStatus,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isScheduleResolved => $composableBuilder(
    column: $table.isScheduleResolved,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$VehicleLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleLogsTable,
          VehicleLog,
          $$VehicleLogsTableFilterComposer,
          $$VehicleLogsTableOrderingComposer,
          $$VehicleLogsTableAnnotationComposer,
          $$VehicleLogsTableCreateCompanionBuilder,
          $$VehicleLogsTableUpdateCompanionBuilder,
          (
            VehicleLog,
            BaseReferences<_$AppDatabase, $VehicleLogsTable, VehicleLog>,
          ),
          VehicleLog,
          PrefetchHooks Function()
        > {
  $$VehicleLogsTableTableManager(_$AppDatabase db, $VehicleLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehicleLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehicleLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehicleLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> logType = const Value.absent(),
                Value<String> componentPoint = const Value.absent(),
                Value<String?> customCategoryLabel = const Value.absent(),
                Value<int> serviceDate = const Value.absent(),
                Value<int> odometerKm = const Value.absent(),
                Value<double?> fuelLitres = const Value.absent(),
                Value<int?> pricePerLitreIdr = const Value.absent(),
                Value<bool> isFullTank = const Value.absent(),
                Value<double?> calculatedKmPerLitre = const Value.absent(),
                Value<int> totalCostIdr = const Value.absent(),
                Value<String?> walletId = const Value.absent(),
                Value<int?> nextDueDate = const Value.absent(),
                Value<int?> nextDueOdometerKm = const Value.absent(),
                Value<double?> nextDueEngineHours = const Value.absent(),
                Value<double?> oilTopUpLitres = const Value.absent(),
                Value<String?> oilLevelStatus = const Value.absent(),
                Value<bool> isScheduleResolved = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleLogsCompanion(
                id: id,
                vehicleId: vehicleId,
                logType: logType,
                componentPoint: componentPoint,
                customCategoryLabel: customCategoryLabel,
                serviceDate: serviceDate,
                odometerKm: odometerKm,
                fuelLitres: fuelLitres,
                pricePerLitreIdr: pricePerLitreIdr,
                isFullTank: isFullTank,
                calculatedKmPerLitre: calculatedKmPerLitre,
                totalCostIdr: totalCostIdr,
                walletId: walletId,
                nextDueDate: nextDueDate,
                nextDueOdometerKm: nextDueOdometerKm,
                nextDueEngineHours: nextDueEngineHours,
                oilTopUpLitres: oilTopUpLitres,
                oilLevelStatus: oilLevelStatus,
                isScheduleResolved: isScheduleResolved,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String logType,
                required String componentPoint,
                Value<String?> customCategoryLabel = const Value.absent(),
                required int serviceDate,
                required int odometerKm,
                Value<double?> fuelLitres = const Value.absent(),
                Value<int?> pricePerLitreIdr = const Value.absent(),
                Value<bool> isFullTank = const Value.absent(),
                Value<double?> calculatedKmPerLitre = const Value.absent(),
                Value<int> totalCostIdr = const Value.absent(),
                Value<String?> walletId = const Value.absent(),
                Value<int?> nextDueDate = const Value.absent(),
                Value<int?> nextDueOdometerKm = const Value.absent(),
                Value<double?> nextDueEngineHours = const Value.absent(),
                Value<double?> oilTopUpLitres = const Value.absent(),
                Value<String?> oilLevelStatus = const Value.absent(),
                Value<bool> isScheduleResolved = const Value.absent(),
                Value<String> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleLogsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                logType: logType,
                componentPoint: componentPoint,
                customCategoryLabel: customCategoryLabel,
                serviceDate: serviceDate,
                odometerKm: odometerKm,
                fuelLitres: fuelLitres,
                pricePerLitreIdr: pricePerLitreIdr,
                isFullTank: isFullTank,
                calculatedKmPerLitre: calculatedKmPerLitre,
                totalCostIdr: totalCostIdr,
                walletId: walletId,
                nextDueDate: nextDueDate,
                nextDueOdometerKm: nextDueOdometerKm,
                nextDueEngineHours: nextDueEngineHours,
                oilTopUpLitres: oilTopUpLitres,
                oilLevelStatus: oilLevelStatus,
                isScheduleResolved: isScheduleResolved,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehicleLogsTable, VehicleLog>(table),
                  BaseReferences<_$AppDatabase, $VehicleLogsTable, VehicleLog>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VehicleLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleLogsTable,
      VehicleLog,
      $$VehicleLogsTableFilterComposer,
      $$VehicleLogsTableOrderingComposer,
      $$VehicleLogsTableAnnotationComposer,
      $$VehicleLogsTableCreateCompanionBuilder,
      $$VehicleLogsTableUpdateCompanionBuilder,
      (
        VehicleLog,
        BaseReferences<_$AppDatabase, $VehicleLogsTable, VehicleLog>,
      ),
      VehicleLog,
      PrefetchHooks Function()
    >;
typedef $$VehicleTripsTableCreateCompanionBuilder =
    VehicleTripsCompanion Function({
      required String id,
      required String vehicleId,
      required int startTime,
      required int endTime,
      required int durationSeconds,
      required int movingSeconds,
      required int idleSeconds,
      required double distanceKm,
      required double avgSpeedKmh,
      required double maxSpeedKmh,
      required int odometerStartKm,
      required int odometerEndKm,
      Value<String> routePointsJson,
      Value<double> engineWearFactor,
      Value<String> note,
      required int createdAt,
      required int updatedAt,
      required String hlc,
      required String authorId,
      required String authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$VehicleTripsTableUpdateCompanionBuilder =
    VehicleTripsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<int> startTime,
      Value<int> endTime,
      Value<int> durationSeconds,
      Value<int> movingSeconds,
      Value<int> idleSeconds,
      Value<double> distanceKm,
      Value<double> avgSpeedKmh,
      Value<double> maxSpeedKmh,
      Value<int> odometerStartKm,
      Value<int> odometerEndKm,
      Value<String> routePointsJson,
      Value<double> engineWearFactor,
      Value<String> note,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> hlc,
      Value<String> authorId,
      Value<String> authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$VehicleTripsTableFilterComposer
    extends Composer<_$AppDatabase, $VehicleTripsTable> {
  $$VehicleTripsTableFilterComposer({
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

  ColumnFilters<String> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get movingSeconds => $composableBuilder(
    column: $table.movingSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get idleSeconds => $composableBuilder(
    column: $table.idleSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgSpeedKmh => $composableBuilder(
    column: $table.avgSpeedKmh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxSpeedKmh => $composableBuilder(
    column: $table.maxSpeedKmh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerStartKm => $composableBuilder(
    column: $table.odometerStartKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerEndKm => $composableBuilder(
    column: $table.odometerEndKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get routePointsJson => $composableBuilder(
    column: $table.routePointsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get engineWearFactor => $composableBuilder(
    column: $table.engineWearFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VehicleTripsTableOrderingComposer
    extends Composer<_$AppDatabase, $VehicleTripsTable> {
  $$VehicleTripsTableOrderingComposer({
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

  ColumnOrderings<String> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get movingSeconds => $composableBuilder(
    column: $table.movingSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get idleSeconds => $composableBuilder(
    column: $table.idleSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgSpeedKmh => $composableBuilder(
    column: $table.avgSpeedKmh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxSpeedKmh => $composableBuilder(
    column: $table.maxSpeedKmh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerStartKm => $composableBuilder(
    column: $table.odometerStartKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerEndKm => $composableBuilder(
    column: $table.odometerEndKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get routePointsJson => $composableBuilder(
    column: $table.routePointsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get engineWearFactor => $composableBuilder(
    column: $table.engineWearFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehicleTripsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehicleTripsTable> {
  $$VehicleTripsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  GeneratedColumn<int> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<int> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get movingSeconds => $composableBuilder(
    column: $table.movingSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get idleSeconds => $composableBuilder(
    column: $table.idleSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<double> get distanceKm => $composableBuilder(
    column: $table.distanceKm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get avgSpeedKmh => $composableBuilder(
    column: $table.avgSpeedKmh,
    builder: (column) => column,
  );

  GeneratedColumn<double> get maxSpeedKmh => $composableBuilder(
    column: $table.maxSpeedKmh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerStartKm => $composableBuilder(
    column: $table.odometerStartKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerEndKm => $composableBuilder(
    column: $table.odometerEndKm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get routePointsJson => $composableBuilder(
    column: $table.routePointsJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get engineWearFactor => $composableBuilder(
    column: $table.engineWearFactor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$VehicleTripsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehicleTripsTable,
          VehicleTrip,
          $$VehicleTripsTableFilterComposer,
          $$VehicleTripsTableOrderingComposer,
          $$VehicleTripsTableAnnotationComposer,
          $$VehicleTripsTableCreateCompanionBuilder,
          $$VehicleTripsTableUpdateCompanionBuilder,
          (
            VehicleTrip,
            BaseReferences<_$AppDatabase, $VehicleTripsTable, VehicleTrip>,
          ),
          VehicleTrip,
          PrefetchHooks Function()
        > {
  $$VehicleTripsTableTableManager(_$AppDatabase db, $VehicleTripsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehicleTripsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehicleTripsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehicleTripsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<int> startTime = const Value.absent(),
                Value<int> endTime = const Value.absent(),
                Value<int> durationSeconds = const Value.absent(),
                Value<int> movingSeconds = const Value.absent(),
                Value<int> idleSeconds = const Value.absent(),
                Value<double> distanceKm = const Value.absent(),
                Value<double> avgSpeedKmh = const Value.absent(),
                Value<double> maxSpeedKmh = const Value.absent(),
                Value<int> odometerStartKm = const Value.absent(),
                Value<int> odometerEndKm = const Value.absent(),
                Value<String> routePointsJson = const Value.absent(),
                Value<double> engineWearFactor = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleTripsCompanion(
                id: id,
                vehicleId: vehicleId,
                startTime: startTime,
                endTime: endTime,
                durationSeconds: durationSeconds,
                movingSeconds: movingSeconds,
                idleSeconds: idleSeconds,
                distanceKm: distanceKm,
                avgSpeedKmh: avgSpeedKmh,
                maxSpeedKmh: maxSpeedKmh,
                odometerStartKm: odometerStartKm,
                odometerEndKm: odometerEndKm,
                routePointsJson: routePointsJson,
                engineWearFactor: engineWearFactor,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required int startTime,
                required int endTime,
                required int durationSeconds,
                required int movingSeconds,
                required int idleSeconds,
                required double distanceKm,
                required double avgSpeedKmh,
                required double maxSpeedKmh,
                required int odometerStartKm,
                required int odometerEndKm,
                Value<String> routePointsJson = const Value.absent(),
                Value<double> engineWearFactor = const Value.absent(),
                Value<String> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehicleTripsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                startTime: startTime,
                endTime: endTime,
                durationSeconds: durationSeconds,
                movingSeconds: movingSeconds,
                idleSeconds: idleSeconds,
                distanceKm: distanceKm,
                avgSpeedKmh: avgSpeedKmh,
                maxSpeedKmh: maxSpeedKmh,
                odometerStartKm: odometerStartKm,
                odometerEndKm: odometerEndKm,
                routePointsJson: routePointsJson,
                engineWearFactor: engineWearFactor,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VehicleTripsTable, VehicleTrip>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VehicleTripsTable,
                    VehicleTrip
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VehicleTripsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehicleTripsTable,
      VehicleTrip,
      $$VehicleTripsTableFilterComposer,
      $$VehicleTripsTableOrderingComposer,
      $$VehicleTripsTableAnnotationComposer,
      $$VehicleTripsTableCreateCompanionBuilder,
      $$VehicleTripsTableUpdateCompanionBuilder,
      (
        VehicleTrip,
        BaseReferences<_$AppDatabase, $VehicleTripsTable, VehicleTrip>,
      ),
      VehicleTrip,
      PrefetchHooks Function()
    >;
typedef $$InstallmentPlansTableCreateCompanionBuilder =
    InstallmentPlansCompanion Function({
      required String id,
      required String walletId,
      required String title,
      required int principalAmountIdr,
      required int monthlyAmountIdr,
      required int totalMonths,
      Value<int> paidMonths,
      required int startDate,
      required int firstDueDate,
      Value<String> note,
      required int createdAt,
      required int updatedAt,
      required String hlc,
      required String authorId,
      required String authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$InstallmentPlansTableUpdateCompanionBuilder =
    InstallmentPlansCompanion Function({
      Value<String> id,
      Value<String> walletId,
      Value<String> title,
      Value<int> principalAmountIdr,
      Value<int> monthlyAmountIdr,
      Value<int> totalMonths,
      Value<int> paidMonths,
      Value<int> startDate,
      Value<int> firstDueDate,
      Value<String> note,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> hlc,
      Value<String> authorId,
      Value<String> authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$InstallmentPlansTableFilterComposer
    extends Composer<_$AppDatabase, $InstallmentPlansTable> {
  $$InstallmentPlansTableFilterComposer({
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

  ColumnFilters<String> get walletId => $composableBuilder(
    column: $table.walletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get principalAmountIdr => $composableBuilder(
    column: $table.principalAmountIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthlyAmountIdr => $composableBuilder(
    column: $table.monthlyAmountIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalMonths => $composableBuilder(
    column: $table.totalMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidMonths => $composableBuilder(
    column: $table.paidMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get firstDueDate => $composableBuilder(
    column: $table.firstDueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InstallmentPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $InstallmentPlansTable> {
  $$InstallmentPlansTableOrderingComposer({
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

  ColumnOrderings<String> get walletId => $composableBuilder(
    column: $table.walletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get principalAmountIdr => $composableBuilder(
    column: $table.principalAmountIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthlyAmountIdr => $composableBuilder(
    column: $table.monthlyAmountIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalMonths => $composableBuilder(
    column: $table.totalMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidMonths => $composableBuilder(
    column: $table.paidMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstDueDate => $composableBuilder(
    column: $table.firstDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstallmentPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstallmentPlansTable> {
  $$InstallmentPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get walletId =>
      $composableBuilder(column: $table.walletId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get principalAmountIdr => $composableBuilder(
    column: $table.principalAmountIdr,
    builder: (column) => column,
  );

  GeneratedColumn<int> get monthlyAmountIdr => $composableBuilder(
    column: $table.monthlyAmountIdr,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalMonths => $composableBuilder(
    column: $table.totalMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidMonths => $composableBuilder(
    column: $table.paidMonths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get firstDueDate => $composableBuilder(
    column: $table.firstDueDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$InstallmentPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstallmentPlansTable,
          InstallmentPlan,
          $$InstallmentPlansTableFilterComposer,
          $$InstallmentPlansTableOrderingComposer,
          $$InstallmentPlansTableAnnotationComposer,
          $$InstallmentPlansTableCreateCompanionBuilder,
          $$InstallmentPlansTableUpdateCompanionBuilder,
          (
            InstallmentPlan,
            BaseReferences<
              _$AppDatabase,
              $InstallmentPlansTable,
              InstallmentPlan
            >,
          ),
          InstallmentPlan,
          PrefetchHooks Function()
        > {
  $$InstallmentPlansTableTableManager(
    _$AppDatabase db,
    $InstallmentPlansTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstallmentPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstallmentPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstallmentPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> walletId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> principalAmountIdr = const Value.absent(),
                Value<int> monthlyAmountIdr = const Value.absent(),
                Value<int> totalMonths = const Value.absent(),
                Value<int> paidMonths = const Value.absent(),
                Value<int> startDate = const Value.absent(),
                Value<int> firstDueDate = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstallmentPlansCompanion(
                id: id,
                walletId: walletId,
                title: title,
                principalAmountIdr: principalAmountIdr,
                monthlyAmountIdr: monthlyAmountIdr,
                totalMonths: totalMonths,
                paidMonths: paidMonths,
                startDate: startDate,
                firstDueDate: firstDueDate,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String walletId,
                required String title,
                required int principalAmountIdr,
                required int monthlyAmountIdr,
                required int totalMonths,
                Value<int> paidMonths = const Value.absent(),
                required int startDate,
                required int firstDueDate,
                Value<String> note = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstallmentPlansCompanion.insert(
                id: id,
                walletId: walletId,
                title: title,
                principalAmountIdr: principalAmountIdr,
                monthlyAmountIdr: monthlyAmountIdr,
                totalMonths: totalMonths,
                paidMonths: paidMonths,
                startDate: startDate,
                firstDueDate: firstDueDate,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InstallmentPlansTable, InstallmentPlan>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $InstallmentPlansTable,
                    InstallmentPlan
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InstallmentPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstallmentPlansTable,
      InstallmentPlan,
      $$InstallmentPlansTableFilterComposer,
      $$InstallmentPlansTableOrderingComposer,
      $$InstallmentPlansTableAnnotationComposer,
      $$InstallmentPlansTableCreateCompanionBuilder,
      $$InstallmentPlansTableUpdateCompanionBuilder,
      (
        InstallmentPlan,
        BaseReferences<_$AppDatabase, $InstallmentPlansTable, InstallmentPlan>,
      ),
      InstallmentPlan,
      PrefetchHooks Function()
    >;
typedef $$InstallmentPaymentsTableCreateCompanionBuilder =
    InstallmentPaymentsCompanion Function({
      required String id,
      required String planId,
      required int installmentNumber,
      required int dueDate,
      required int amountIdr,
      Value<bool> isPaid,
      Value<int?> paidAt,
      Value<String?> paymentTxId,
      required int createdAt,
      required int updatedAt,
      required String hlc,
      required String authorId,
      required String authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$InstallmentPaymentsTableUpdateCompanionBuilder =
    InstallmentPaymentsCompanion Function({
      Value<String> id,
      Value<String> planId,
      Value<int> installmentNumber,
      Value<int> dueDate,
      Value<int> amountIdr,
      Value<bool> isPaid,
      Value<int?> paidAt,
      Value<String?> paymentTxId,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> hlc,
      Value<String> authorId,
      Value<String> authorName,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$InstallmentPaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $InstallmentPaymentsTable> {
  $$InstallmentPaymentsTableFilterComposer({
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

  ColumnFilters<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get installmentNumber => $composableBuilder(
    column: $table.installmentNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountIdr => $composableBuilder(
    column: $table.amountIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPaid => $composableBuilder(
    column: $table.isPaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentTxId => $composableBuilder(
    column: $table.paymentTxId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InstallmentPaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $InstallmentPaymentsTable> {
  $$InstallmentPaymentsTableOrderingComposer({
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

  ColumnOrderings<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get installmentNumber => $composableBuilder(
    column: $table.installmentNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountIdr => $composableBuilder(
    column: $table.amountIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPaid => $composableBuilder(
    column: $table.isPaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentTxId => $composableBuilder(
    column: $table.paymentTxId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hlc => $composableBuilder(
    column: $table.hlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InstallmentPaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstallmentPaymentsTable> {
  $$InstallmentPaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get planId =>
      $composableBuilder(column: $table.planId, builder: (column) => column);

  GeneratedColumn<int> get installmentNumber => $composableBuilder(
    column: $table.installmentNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<int> get amountIdr =>
      $composableBuilder(column: $table.amountIdr, builder: (column) => column);

  GeneratedColumn<bool> get isPaid =>
      $composableBuilder(column: $table.isPaid, builder: (column) => column);

  GeneratedColumn<int> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  GeneratedColumn<String> get paymentTxId => $composableBuilder(
    column: $table.paymentTxId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get hlc =>
      $composableBuilder(column: $table.hlc, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$InstallmentPaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstallmentPaymentsTable,
          InstallmentPayment,
          $$InstallmentPaymentsTableFilterComposer,
          $$InstallmentPaymentsTableOrderingComposer,
          $$InstallmentPaymentsTableAnnotationComposer,
          $$InstallmentPaymentsTableCreateCompanionBuilder,
          $$InstallmentPaymentsTableUpdateCompanionBuilder,
          (
            InstallmentPayment,
            BaseReferences<
              _$AppDatabase,
              $InstallmentPaymentsTable,
              InstallmentPayment
            >,
          ),
          InstallmentPayment,
          PrefetchHooks Function()
        > {
  $$InstallmentPaymentsTableTableManager(
    _$AppDatabase db,
    $InstallmentPaymentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstallmentPaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstallmentPaymentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InstallmentPaymentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> planId = const Value.absent(),
                Value<int> installmentNumber = const Value.absent(),
                Value<int> dueDate = const Value.absent(),
                Value<int> amountIdr = const Value.absent(),
                Value<bool> isPaid = const Value.absent(),
                Value<int?> paidAt = const Value.absent(),
                Value<String?> paymentTxId = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> hlc = const Value.absent(),
                Value<String> authorId = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstallmentPaymentsCompanion(
                id: id,
                planId: planId,
                installmentNumber: installmentNumber,
                dueDate: dueDate,
                amountIdr: amountIdr,
                isPaid: isPaid,
                paidAt: paidAt,
                paymentTxId: paymentTxId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String planId,
                required int installmentNumber,
                required int dueDate,
                required int amountIdr,
                Value<bool> isPaid = const Value.absent(),
                Value<int?> paidAt = const Value.absent(),
                Value<String?> paymentTxId = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                required String hlc,
                required String authorId,
                required String authorName,
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstallmentPaymentsCompanion.insert(
                id: id,
                planId: planId,
                installmentNumber: installmentNumber,
                dueDate: dueDate,
                amountIdr: amountIdr,
                isPaid: isPaid,
                paidAt: paidAt,
                paymentTxId: paymentTxId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                hlc: hlc,
                authorId: authorId,
                authorName: authorName,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InstallmentPaymentsTable, InstallmentPayment>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $InstallmentPaymentsTable,
                    InstallmentPayment
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InstallmentPaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstallmentPaymentsTable,
      InstallmentPayment,
      $$InstallmentPaymentsTableFilterComposer,
      $$InstallmentPaymentsTableOrderingComposer,
      $$InstallmentPaymentsTableAnnotationComposer,
      $$InstallmentPaymentsTableCreateCompanionBuilder,
      $$InstallmentPaymentsTableUpdateCompanionBuilder,
      (
        InstallmentPayment,
        BaseReferences<
          _$AppDatabase,
          $InstallmentPaymentsTable,
          InstallmentPayment
        >,
      ),
      InstallmentPayment,
      PrefetchHooks Function()
    >;
typedef $$PrayerAlarmConfigsTableCreateCompanionBuilder =
    PrayerAlarmConfigsCompanion Function({
      required String prayerKey,
      Value<bool> isEnabled,
      Value<int> offsetMinutes,
      Value<bool> vibrate,
      Value<bool> soundEnabled,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$PrayerAlarmConfigsTableUpdateCompanionBuilder =
    PrayerAlarmConfigsCompanion Function({
      Value<String> prayerKey,
      Value<bool> isEnabled,
      Value<int> offsetMinutes,
      Value<bool> vibrate,
      Value<bool> soundEnabled,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$PrayerAlarmConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $PrayerAlarmConfigsTable> {
  $$PrayerAlarmConfigsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get prayerKey => $composableBuilder(
    column: $table.prayerKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get vibrate => $composableBuilder(
    column: $table.vibrate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrayerAlarmConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $PrayerAlarmConfigsTable> {
  $$PrayerAlarmConfigsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get prayerKey => $composableBuilder(
    column: $table.prayerKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get vibrate => $composableBuilder(
    column: $table.vibrate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrayerAlarmConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrayerAlarmConfigsTable> {
  $$PrayerAlarmConfigsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get prayerKey =>
      $composableBuilder(column: $table.prayerKey, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<int> get offsetMinutes => $composableBuilder(
    column: $table.offsetMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get vibrate =>
      $composableBuilder(column: $table.vibrate, builder: (column) => column);

  GeneratedColumn<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PrayerAlarmConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrayerAlarmConfigsTable,
          PrayerAlarmConfig,
          $$PrayerAlarmConfigsTableFilterComposer,
          $$PrayerAlarmConfigsTableOrderingComposer,
          $$PrayerAlarmConfigsTableAnnotationComposer,
          $$PrayerAlarmConfigsTableCreateCompanionBuilder,
          $$PrayerAlarmConfigsTableUpdateCompanionBuilder,
          (
            PrayerAlarmConfig,
            BaseReferences<
              _$AppDatabase,
              $PrayerAlarmConfigsTable,
              PrayerAlarmConfig
            >,
          ),
          PrayerAlarmConfig,
          PrefetchHooks Function()
        > {
  $$PrayerAlarmConfigsTableTableManager(
    _$AppDatabase db,
    $PrayerAlarmConfigsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrayerAlarmConfigsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrayerAlarmConfigsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrayerAlarmConfigsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> prayerKey = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> offsetMinutes = const Value.absent(),
                Value<bool> vibrate = const Value.absent(),
                Value<bool> soundEnabled = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrayerAlarmConfigsCompanion(
                prayerKey: prayerKey,
                isEnabled: isEnabled,
                offsetMinutes: offsetMinutes,
                vibrate: vibrate,
                soundEnabled: soundEnabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String prayerKey,
                Value<bool> isEnabled = const Value.absent(),
                Value<int> offsetMinutes = const Value.absent(),
                Value<bool> vibrate = const Value.absent(),
                Value<bool> soundEnabled = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PrayerAlarmConfigsCompanion.insert(
                prayerKey: prayerKey,
                isEnabled: isEnabled,
                offsetMinutes: offsetMinutes,
                vibrate: vibrate,
                soundEnabled: soundEnabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrayerAlarmConfigsTable, PrayerAlarmConfig>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PrayerAlarmConfigsTable,
                    PrayerAlarmConfig
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrayerAlarmConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrayerAlarmConfigsTable,
      PrayerAlarmConfig,
      $$PrayerAlarmConfigsTableFilterComposer,
      $$PrayerAlarmConfigsTableOrderingComposer,
      $$PrayerAlarmConfigsTableAnnotationComposer,
      $$PrayerAlarmConfigsTableCreateCompanionBuilder,
      $$PrayerAlarmConfigsTableUpdateCompanionBuilder,
      (
        PrayerAlarmConfig,
        BaseReferences<
          _$AppDatabase,
          $PrayerAlarmConfigsTable,
          PrayerAlarmConfig
        >,
      ),
      PrayerAlarmConfig,
      PrefetchHooks Function()
    >;
typedef $$SyncHistoryLogsTableCreateCompanionBuilder =
    SyncHistoryLogsCompanion Function({
      required String id,
      required String peerDeviceId,
      required String peerName,
      required String peerRole,
      required int syncedAt,
      required int sentCount,
      required int receivedCount,
      required String lastPeerHlc,
      required String syncMethod,
      required String summary,
      Value<int> rowid,
    });
typedef $$SyncHistoryLogsTableUpdateCompanionBuilder =
    SyncHistoryLogsCompanion Function({
      Value<String> id,
      Value<String> peerDeviceId,
      Value<String> peerName,
      Value<String> peerRole,
      Value<int> syncedAt,
      Value<int> sentCount,
      Value<int> receivedCount,
      Value<String> lastPeerHlc,
      Value<String> syncMethod,
      Value<String> summary,
      Value<int> rowid,
    });

class $$SyncHistoryLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncHistoryLogsTable> {
  $$SyncHistoryLogsTableFilterComposer({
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

  ColumnFilters<String> get peerDeviceId => $composableBuilder(
    column: $table.peerDeviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peerName => $composableBuilder(
    column: $table.peerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peerRole => $composableBuilder(
    column: $table.peerRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sentCount => $composableBuilder(
    column: $table.sentCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get receivedCount => $composableBuilder(
    column: $table.receivedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastPeerHlc => $composableBuilder(
    column: $table.lastPeerHlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncMethod => $composableBuilder(
    column: $table.syncMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncHistoryLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncHistoryLogsTable> {
  $$SyncHistoryLogsTableOrderingComposer({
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

  ColumnOrderings<String> get peerDeviceId => $composableBuilder(
    column: $table.peerDeviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peerName => $composableBuilder(
    column: $table.peerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peerRole => $composableBuilder(
    column: $table.peerRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sentCount => $composableBuilder(
    column: $table.sentCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receivedCount => $composableBuilder(
    column: $table.receivedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastPeerHlc => $composableBuilder(
    column: $table.lastPeerHlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncMethod => $composableBuilder(
    column: $table.syncMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncHistoryLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncHistoryLogsTable> {
  $$SyncHistoryLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get peerDeviceId => $composableBuilder(
    column: $table.peerDeviceId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get peerName =>
      $composableBuilder(column: $table.peerName, builder: (column) => column);

  GeneratedColumn<String> get peerRole =>
      $composableBuilder(column: $table.peerRole, builder: (column) => column);

  GeneratedColumn<int> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  GeneratedColumn<int> get sentCount =>
      $composableBuilder(column: $table.sentCount, builder: (column) => column);

  GeneratedColumn<int> get receivedCount => $composableBuilder(
    column: $table.receivedCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastPeerHlc => $composableBuilder(
    column: $table.lastPeerHlc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncMethod => $composableBuilder(
    column: $table.syncMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);
}

class $$SyncHistoryLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncHistoryLogsTable,
          SyncHistoryLog,
          $$SyncHistoryLogsTableFilterComposer,
          $$SyncHistoryLogsTableOrderingComposer,
          $$SyncHistoryLogsTableAnnotationComposer,
          $$SyncHistoryLogsTableCreateCompanionBuilder,
          $$SyncHistoryLogsTableUpdateCompanionBuilder,
          (
            SyncHistoryLog,
            BaseReferences<
              _$AppDatabase,
              $SyncHistoryLogsTable,
              SyncHistoryLog
            >,
          ),
          SyncHistoryLog,
          PrefetchHooks Function()
        > {
  $$SyncHistoryLogsTableTableManager(
    _$AppDatabase db,
    $SyncHistoryLogsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncHistoryLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncHistoryLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncHistoryLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> peerDeviceId = const Value.absent(),
                Value<String> peerName = const Value.absent(),
                Value<String> peerRole = const Value.absent(),
                Value<int> syncedAt = const Value.absent(),
                Value<int> sentCount = const Value.absent(),
                Value<int> receivedCount = const Value.absent(),
                Value<String> lastPeerHlc = const Value.absent(),
                Value<String> syncMethod = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncHistoryLogsCompanion(
                id: id,
                peerDeviceId: peerDeviceId,
                peerName: peerName,
                peerRole: peerRole,
                syncedAt: syncedAt,
                sentCount: sentCount,
                receivedCount: receivedCount,
                lastPeerHlc: lastPeerHlc,
                syncMethod: syncMethod,
                summary: summary,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String peerDeviceId,
                required String peerName,
                required String peerRole,
                required int syncedAt,
                required int sentCount,
                required int receivedCount,
                required String lastPeerHlc,
                required String syncMethod,
                required String summary,
                Value<int> rowid = const Value.absent(),
              }) => SyncHistoryLogsCompanion.insert(
                id: id,
                peerDeviceId: peerDeviceId,
                peerName: peerName,
                peerRole: peerRole,
                syncedAt: syncedAt,
                sentCount: sentCount,
                receivedCount: receivedCount,
                lastPeerHlc: lastPeerHlc,
                syncMethod: syncMethod,
                summary: summary,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncHistoryLogsTable, SyncHistoryLog>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncHistoryLogsTable,
                    SyncHistoryLog
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncHistoryLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncHistoryLogsTable,
      SyncHistoryLog,
      $$SyncHistoryLogsTableFilterComposer,
      $$SyncHistoryLogsTableOrderingComposer,
      $$SyncHistoryLogsTableAnnotationComposer,
      $$SyncHistoryLogsTableCreateCompanionBuilder,
      $$SyncHistoryLogsTableUpdateCompanionBuilder,
      (
        SyncHistoryLog,
        BaseReferences<_$AppDatabase, $SyncHistoryLogsTable, SyncHistoryLog>,
      ),
      SyncHistoryLog,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WalletsTableTableManager get wallets =>
      $$WalletsTableTableManager(_db, _db.wallets);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$AssetsTableTableManager get assets =>
      $$AssetsTableTableManager(_db, _db.assets);
  $$StockOpnameSessionsTableTableManager get stockOpnameSessions =>
      $$StockOpnameSessionsTableTableManager(_db, _db.stockOpnameSessions);
  $$StockOpnameItemsTableTableManager get stockOpnameItems =>
      $$StockOpnameItemsTableTableManager(_db, _db.stockOpnameItems);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db, _db.vehicles);
  $$VehicleLogsTableTableManager get vehicleLogs =>
      $$VehicleLogsTableTableManager(_db, _db.vehicleLogs);
  $$VehicleTripsTableTableManager get vehicleTrips =>
      $$VehicleTripsTableTableManager(_db, _db.vehicleTrips);
  $$InstallmentPlansTableTableManager get installmentPlans =>
      $$InstallmentPlansTableTableManager(_db, _db.installmentPlans);
  $$InstallmentPaymentsTableTableManager get installmentPayments =>
      $$InstallmentPaymentsTableTableManager(_db, _db.installmentPayments);
  $$PrayerAlarmConfigsTableTableManager get prayerAlarmConfigs =>
      $$PrayerAlarmConfigsTableTableManager(_db, _db.prayerAlarmConfigs);
  $$SyncHistoryLogsTableTableManager get syncHistoryLogs =>
      $$SyncHistoryLogsTableTableManager(_db, _db.syncHistoryLogs);
}
