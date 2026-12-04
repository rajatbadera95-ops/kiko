/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class UserAddress
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserAddress._({
    this.id,
    required this.userId,
    required this.label,
    required this.address,
    required this.latitude,
    required this.longitude,
    bool? isDefault,
  }) : isDefault = isDefault ?? false;

  factory UserAddress({
    int? id,
    required int userId,
    required String label,
    required String address,
    required double latitude,
    required double longitude,
    bool? isDefault,
  }) = _UserAddressImpl;

  factory UserAddress.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserAddress(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      label: jsonSerialization['label'] as String,
      address: jsonSerialization['address'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      isDefault: jsonSerialization['isDefault'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDefault']),
    );
  }

  static final t = UserAddressTable();

  static const db = UserAddressRepository._();

  @override
  int? id;

  int userId;

  String label;

  String address;

  double latitude;

  double longitude;

  bool isDefault;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserAddress]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserAddress copyWith({
    int? id,
    int? userId,
    String? label,
    String? address,
    double? latitude,
    double? longitude,
    bool? isDefault,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserAddress',
      if (id != null) 'id': id,
      'userId': userId,
      'label': label,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'isDefault': isDefault,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserAddress',
      if (id != null) 'id': id,
      'userId': userId,
      'label': label,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'isDefault': isDefault,
    };
  }

  static UserAddressInclude include() {
    return UserAddressInclude._();
  }

  static UserAddressIncludeList includeList({
    _is.WhereExpressionBuilder<UserAddressTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAddressTable>? orderBy,
    _is.OrderByListBuilder<UserAddressTable>? orderByList,
    UserAddressInclude? include,
  }) {
    return UserAddressIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserAddress.t),
      orderByList: orderByList?.call(UserAddress.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserAddressImpl extends UserAddress {
  _UserAddressImpl({
    int? id,
    required int userId,
    required String label,
    required String address,
    required double latitude,
    required double longitude,
    bool? isDefault,
  }) : super._(
         id: id,
         userId: userId,
         label: label,
         address: address,
         latitude: latitude,
         longitude: longitude,
         isDefault: isDefault,
       );

  /// Returns a shallow copy of this [UserAddress]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  UserAddress copyWith({
    Object? id = _Undefined,
    int? userId,
    String? label,
    String? address,
    double? latitude,
    double? longitude,
    bool? isDefault,
  }) {
    return UserAddress(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      label: label ?? this.label,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}

class UserAddressUpdateTable extends _is.UpdateTable<UserAddressTable> {
  UserAddressUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> label(String value) => _is.ColumnValue(
    table.label,
    value,
  );

  _is.ColumnValue<String, String> address(String value) => _is.ColumnValue(
    table.address,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<bool, bool> isDefault(bool value) => _is.ColumnValue(
    table.isDefault,
    value,
  );
}

class UserAddressTable extends _is.Table<int?> {
  UserAddressTable({super.tableRelation}) : super(tableName: 'user_addresses') {
    updateTable = UserAddressUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    label = _is.ColumnString(
      'label',
      this,
    );
    address = _is.ColumnString(
      'address',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    isDefault = _is.ColumnBool(
      'isDefault',
      this,
      hasDefault: true,
    );
  }

  late final UserAddressUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString label;

  late final _is.ColumnString address;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnBool isDefault;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    label,
    address,
    latitude,
    longitude,
    isDefault,
  ];
}

class UserAddressInclude extends _is.IncludeObject {
  UserAddressInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserAddress.t;
}

class UserAddressIncludeList extends _is.IncludeList {
  UserAddressIncludeList._({
    _is.WhereExpressionBuilder<UserAddressTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserAddress.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserAddress.t;
}

class UserAddressRepository {
  const UserAddressRepository._();

  /// Returns a list of [UserAddress]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<UserAddress>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAddressTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAddressTable>? orderBy,
    _is.OrderByListBuilder<UserAddressTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserAddress>(
      where: where?.call(UserAddress.t),
      orderBy: orderBy?.call(UserAddress.t),
      orderByList: orderByList?.call(UserAddress.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserAddress]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `UserAddress.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<UserAddress>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAddressTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAddressTable>? orderBy,
    _is.OrderByListBuilder<UserAddressTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserAddress>(
      where: where?.call(UserAddress.t),
      orderBy: orderBy?.call(UserAddress.t),
      orderByList: orderByList?.call(UserAddress.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserAddress] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<UserAddress?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAddressTable>? where,
    int? offset,
    _is.OrderByBuilder<UserAddressTable>? orderBy,
    _is.OrderByListBuilder<UserAddressTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserAddress>(
      where: where?.call(UserAddress.t),
      orderBy: orderBy?.call(UserAddress.t),
      orderByList: orderByList?.call(UserAddress.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserAddress] by its [id] or null if no such row exists.
  Future<UserAddress?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserAddress>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserAddress]s in the list and returns the inserted rows.
  ///
  /// The returned [UserAddress]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAddress>> insert(
    _is.DatabaseSession session,
    List<UserAddress> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserAddress>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserAddress] and returns the inserted row.
  ///
  /// The returned [UserAddress] will have its `id` field set.
  Future<UserAddress> insertRow(
    _is.DatabaseSession session,
    UserAddress row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserAddress>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserAddress]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [UserAddress]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAddress>> upsert(
    _is.DatabaseSession session,
    List<UserAddress> rows, {
    required _is.ColumnSelections<UserAddressTable> conflictColumns,
    _is.ColumnSelections<UserAddressTable>? updateColumns,
    _is.WhereExpressionBuilder<UserAddressTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserAddress>(
      rows,
      conflictColumns: conflictColumns(UserAddress.t),
      updateColumns: updateColumns?.call(UserAddress.t),
      updateWhere: updateWhere?.call(UserAddress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserAddress] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [UserAddress] will have its `id` field set.
  Future<UserAddress?> upsertRow(
    _is.DatabaseSession session,
    UserAddress row, {
    required _is.ColumnSelections<UserAddressTable> conflictColumns,
    _is.ColumnSelections<UserAddressTable>? updateColumns,
    _is.WhereExpressionBuilder<UserAddressTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserAddress>(
      row,
      conflictColumns: conflictColumns(UserAddress.t),
      updateColumns: updateColumns?.call(UserAddress.t),
      updateWhere: updateWhere?.call(UserAddress.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserAddress]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAddress>> update(
    _is.DatabaseSession session,
    List<UserAddress> rows, {
    _is.ColumnSelections<UserAddressTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserAddress>(
      rows,
      columns: columns?.call(UserAddress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserAddress]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserAddress> updateRow(
    _is.DatabaseSession session,
    UserAddress row, {
    _is.ColumnSelections<UserAddressTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserAddress>(
      row,
      columns: columns?.call(UserAddress.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserAddress] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserAddress?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserAddressUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserAddress>(
      id,
      columnValues: columnValues(UserAddress.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserAddress]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAddress>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserAddressUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserAddressTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserAddressTable>? orderBy,
    _is.OrderByListBuilder<UserAddressTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserAddress>(
      columnValues: columnValues(UserAddress.t.updateTable),
      where: where(UserAddress.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserAddress.t),
      orderByList: orderByList?.call(UserAddress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserAddress]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAddress>> delete(
    _is.DatabaseSession session,
    List<UserAddress> rows, {
    _is.OrderByBuilder<UserAddressTable>? orderBy,
    _is.OrderByListBuilder<UserAddressTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserAddress>(
      rows,
      orderBy: orderBy?.call(UserAddress.t),
      orderByList: orderByList?.call(UserAddress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserAddress].
  Future<UserAddress> deleteRow(
    _is.DatabaseSession session,
    UserAddress row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserAddress>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserAddress>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserAddressTable> where,
    _is.OrderByBuilder<UserAddressTable>? orderBy,
    _is.OrderByListBuilder<UserAddressTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserAddress>(
      where: where(UserAddress.t),
      orderBy: orderBy?.call(UserAddress.t),
      orderByList: orderByList?.call(UserAddress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserAddressTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserAddress>(
      where: where?.call(UserAddress.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserAddress] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserAddressTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserAddress>(
      where: where(UserAddress.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
