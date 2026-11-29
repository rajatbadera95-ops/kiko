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

abstract class MenuItem
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MenuItem._({
    this.id,
    required this.restaurantId,
    required this.category,
    required this.name,
    required this.description,
    required this.calories,
    required this.servesPeople,
    this.tag,
    required this.originalPrice,
    this.offerPrice,
    required this.isVeg,
    required this.customizationJson,
    required this.imageUrl,
  });

  factory MenuItem({
    int? id,
    required int restaurantId,
    required String category,
    required String name,
    required String description,
    required int calories,
    required String servesPeople,
    String? tag,
    required double originalPrice,
    double? offerPrice,
    required bool isVeg,
    required String customizationJson,
    required String imageUrl,
  }) = _MenuItemImpl;

  factory MenuItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return MenuItem(
      id: jsonSerialization['id'] as int?,
      restaurantId: jsonSerialization['restaurantId'] as int,
      category: jsonSerialization['category'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      calories: jsonSerialization['calories'] as int,
      servesPeople: jsonSerialization['servesPeople'] as String,
      tag: jsonSerialization['tag'] as String?,
      originalPrice: (jsonSerialization['originalPrice'] as num).toDouble(),
      offerPrice: (jsonSerialization['offerPrice'] as num?)?.toDouble(),
      isVeg: _is.BoolJsonExtension.fromJson(jsonSerialization['isVeg']),
      customizationJson: jsonSerialization['customizationJson'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String,
    );
  }

  static final t = MenuItemTable();

  static const db = MenuItemRepository._();

  @override
  int? id;

  int restaurantId;

  String category;

  String name;

  String description;

  int calories;

  String servesPeople;

  String? tag;

  double originalPrice;

  double? offerPrice;

  bool isVeg;

  String customizationJson;

  String imageUrl;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MenuItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MenuItem copyWith({
    int? id,
    int? restaurantId,
    String? category,
    String? name,
    String? description,
    int? calories,
    String? servesPeople,
    String? tag,
    double? originalPrice,
    double? offerPrice,
    bool? isVeg,
    String? customizationJson,
    String? imageUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MenuItem',
      if (id != null) 'id': id,
      'restaurantId': restaurantId,
      'category': category,
      'name': name,
      'description': description,
      'calories': calories,
      'servesPeople': servesPeople,
      if (tag != null) 'tag': tag,
      'originalPrice': originalPrice,
      if (offerPrice != null) 'offerPrice': offerPrice,
      'isVeg': isVeg,
      'customizationJson': customizationJson,
      'imageUrl': imageUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MenuItem',
      if (id != null) 'id': id,
      'restaurantId': restaurantId,
      'category': category,
      'name': name,
      'description': description,
      'calories': calories,
      'servesPeople': servesPeople,
      if (tag != null) 'tag': tag,
      'originalPrice': originalPrice,
      if (offerPrice != null) 'offerPrice': offerPrice,
      'isVeg': isVeg,
      'customizationJson': customizationJson,
      'imageUrl': imageUrl,
    };
  }

  static MenuItemInclude include() {
    return MenuItemInclude._();
  }

  static MenuItemIncludeList includeList({
    _is.WhereExpressionBuilder<MenuItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MenuItemTable>? orderBy,
    _is.OrderByListBuilder<MenuItemTable>? orderByList,
    MenuItemInclude? include,
  }) {
    return MenuItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MenuItem.t),
      orderByList: orderByList?.call(MenuItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MenuItemImpl extends MenuItem {
  _MenuItemImpl({
    int? id,
    required int restaurantId,
    required String category,
    required String name,
    required String description,
    required int calories,
    required String servesPeople,
    String? tag,
    required double originalPrice,
    double? offerPrice,
    required bool isVeg,
    required String customizationJson,
    required String imageUrl,
  }) : super._(
         id: id,
         restaurantId: restaurantId,
         category: category,
         name: name,
         description: description,
         calories: calories,
         servesPeople: servesPeople,
         tag: tag,
         originalPrice: originalPrice,
         offerPrice: offerPrice,
         isVeg: isVeg,
         customizationJson: customizationJson,
         imageUrl: imageUrl,
       );

  /// Returns a shallow copy of this [MenuItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MenuItem copyWith({
    Object? id = _Undefined,
    int? restaurantId,
    String? category,
    String? name,
    String? description,
    int? calories,
    String? servesPeople,
    Object? tag = _Undefined,
    double? originalPrice,
    Object? offerPrice = _Undefined,
    bool? isVeg,
    String? customizationJson,
    String? imageUrl,
  }) {
    return MenuItem(
      id: id is int? ? id : this.id,
      restaurantId: restaurantId ?? this.restaurantId,
      category: category ?? this.category,
      name: name ?? this.name,
      description: description ?? this.description,
      calories: calories ?? this.calories,
      servesPeople: servesPeople ?? this.servesPeople,
      tag: tag is String? ? tag : this.tag,
      originalPrice: originalPrice ?? this.originalPrice,
      offerPrice: offerPrice is double? ? offerPrice : this.offerPrice,
      isVeg: isVeg ?? this.isVeg,
      customizationJson: customizationJson ?? this.customizationJson,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

class MenuItemUpdateTable extends _is.UpdateTable<MenuItemTable> {
  MenuItemUpdateTable(super.table);

  _is.ColumnValue<int, int> restaurantId(int value) => _is.ColumnValue(
    table.restaurantId,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> calories(int value) => _is.ColumnValue(
    table.calories,
    value,
  );

  _is.ColumnValue<String, String> servesPeople(String value) => _is.ColumnValue(
    table.servesPeople,
    value,
  );

  _is.ColumnValue<String, String> tag(String? value) => _is.ColumnValue(
    table.tag,
    value,
  );

  _is.ColumnValue<double, double> originalPrice(double value) =>
      _is.ColumnValue(
        table.originalPrice,
        value,
      );

  _is.ColumnValue<double, double> offerPrice(double? value) => _is.ColumnValue(
    table.offerPrice,
    value,
  );

  _is.ColumnValue<bool, bool> isVeg(bool value) => _is.ColumnValue(
    table.isVeg,
    value,
  );

  _is.ColumnValue<String, String> customizationJson(String value) =>
      _is.ColumnValue(
        table.customizationJson,
        value,
      );

  _is.ColumnValue<String, String> imageUrl(String value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );
}

class MenuItemTable extends _is.Table<int?> {
  MenuItemTable({super.tableRelation}) : super(tableName: 'menu_items') {
    updateTable = MenuItemUpdateTable(this);
    restaurantId = _is.ColumnInt(
      'restaurantId',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    calories = _is.ColumnInt(
      'calories',
      this,
    );
    servesPeople = _is.ColumnString(
      'servesPeople',
      this,
    );
    tag = _is.ColumnString(
      'tag',
      this,
    );
    originalPrice = _is.ColumnDouble(
      'originalPrice',
      this,
    );
    offerPrice = _is.ColumnDouble(
      'offerPrice',
      this,
    );
    isVeg = _is.ColumnBool(
      'isVeg',
      this,
    );
    customizationJson = _is.ColumnString(
      'customizationJson',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
  }

  late final MenuItemUpdateTable updateTable;

  late final _is.ColumnInt restaurantId;

  late final _is.ColumnString category;

  late final _is.ColumnString name;

  late final _is.ColumnString description;

  late final _is.ColumnInt calories;

  late final _is.ColumnString servesPeople;

  late final _is.ColumnString tag;

  late final _is.ColumnDouble originalPrice;

  late final _is.ColumnDouble offerPrice;

  late final _is.ColumnBool isVeg;

  late final _is.ColumnString customizationJson;

  late final _is.ColumnString imageUrl;

  @override
  List<_is.Column> get columns => [
    id,
    restaurantId,
    category,
    name,
    description,
    calories,
    servesPeople,
    tag,
    originalPrice,
    offerPrice,
    isVeg,
    customizationJson,
    imageUrl,
  ];
}

class MenuItemInclude extends _is.IncludeObject {
  MenuItemInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MenuItem.t;
}

class MenuItemIncludeList extends _is.IncludeList {
  MenuItemIncludeList._({
    _is.WhereExpressionBuilder<MenuItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MenuItem.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MenuItem.t;
}

class MenuItemRepository {
  const MenuItemRepository._();

  /// Returns a list of [MenuItem]s matching the given query parameters.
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
  Future<List<MenuItem>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MenuItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MenuItemTable>? orderBy,
    _is.OrderByListBuilder<MenuItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MenuItem>(
      where: where?.call(MenuItem.t),
      orderBy: orderBy?.call(MenuItem.t),
      orderByList: orderByList?.call(MenuItem.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MenuItem]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MenuItem.t`.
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
  _ida.Stream<List<MenuItem>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MenuItemTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MenuItemTable>? orderBy,
    _is.OrderByListBuilder<MenuItemTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MenuItem>(
      where: where?.call(MenuItem.t),
      orderBy: orderBy?.call(MenuItem.t),
      orderByList: orderByList?.call(MenuItem.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MenuItem] matching the given query parameters.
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
  Future<MenuItem?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MenuItemTable>? where,
    int? offset,
    _is.OrderByBuilder<MenuItemTable>? orderBy,
    _is.OrderByListBuilder<MenuItemTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MenuItem>(
      where: where?.call(MenuItem.t),
      orderBy: orderBy?.call(MenuItem.t),
      orderByList: orderByList?.call(MenuItem.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MenuItem] by its [id] or null if no such row exists.
  Future<MenuItem?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MenuItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MenuItem]s in the list and returns the inserted rows.
  ///
  /// The returned [MenuItem]s will have their `id` fields set.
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
  Future<List<MenuItem>> insert(
    _is.DatabaseSession session,
    List<MenuItem> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MenuItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MenuItem] and returns the inserted row.
  ///
  /// The returned [MenuItem] will have its `id` field set.
  Future<MenuItem> insertRow(
    _is.DatabaseSession session,
    MenuItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MenuItem>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MenuItem]s in the list and returns the resulting rows.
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
  /// The returned [MenuItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MenuItem>> upsert(
    _is.DatabaseSession session,
    List<MenuItem> rows, {
    required _is.ColumnSelections<MenuItemTable> conflictColumns,
    _is.ColumnSelections<MenuItemTable>? updateColumns,
    _is.WhereExpressionBuilder<MenuItemTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MenuItem>(
      rows,
      conflictColumns: conflictColumns(MenuItem.t),
      updateColumns: updateColumns?.call(MenuItem.t),
      updateWhere: updateWhere?.call(MenuItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MenuItem] and returns the resulting row.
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
  /// The returned [MenuItem] will have its `id` field set.
  Future<MenuItem?> upsertRow(
    _is.DatabaseSession session,
    MenuItem row, {
    required _is.ColumnSelections<MenuItemTable> conflictColumns,
    _is.ColumnSelections<MenuItemTable>? updateColumns,
    _is.WhereExpressionBuilder<MenuItemTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MenuItem>(
      row,
      conflictColumns: conflictColumns(MenuItem.t),
      updateColumns: updateColumns?.call(MenuItem.t),
      updateWhere: updateWhere?.call(MenuItem.t),
      transaction: transaction,
    );
  }

  /// Updates all [MenuItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MenuItem>> update(
    _is.DatabaseSession session,
    List<MenuItem> rows, {
    _is.ColumnSelections<MenuItemTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MenuItem>(
      rows,
      columns: columns?.call(MenuItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MenuItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MenuItem> updateRow(
    _is.DatabaseSession session,
    MenuItem row, {
    _is.ColumnSelections<MenuItemTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MenuItem>(
      row,
      columns: columns?.call(MenuItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MenuItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MenuItem?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MenuItemUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MenuItem>(
      id,
      columnValues: columnValues(MenuItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MenuItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MenuItem>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MenuItemUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MenuItemTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MenuItemTable>? orderBy,
    _is.OrderByListBuilder<MenuItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MenuItem>(
      columnValues: columnValues(MenuItem.t.updateTable),
      where: where(MenuItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MenuItem.t),
      orderByList: orderByList?.call(MenuItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MenuItem]s in the list and returns the deleted rows.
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
  Future<List<MenuItem>> delete(
    _is.DatabaseSession session,
    List<MenuItem> rows, {
    _is.OrderByBuilder<MenuItemTable>? orderBy,
    _is.OrderByListBuilder<MenuItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MenuItem>(
      rows,
      orderBy: orderBy?.call(MenuItem.t),
      orderByList: orderByList?.call(MenuItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MenuItem].
  Future<MenuItem> deleteRow(
    _is.DatabaseSession session,
    MenuItem row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MenuItem>(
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
  Future<List<MenuItem>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MenuItemTable> where,
    _is.OrderByBuilder<MenuItemTable>? orderBy,
    _is.OrderByListBuilder<MenuItemTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MenuItem>(
      where: where(MenuItem.t),
      orderBy: orderBy?.call(MenuItem.t),
      orderByList: orderByList?.call(MenuItem.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MenuItemTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MenuItem>(
      where: where?.call(MenuItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MenuItem] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MenuItemTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MenuItem>(
      where: where(MenuItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
