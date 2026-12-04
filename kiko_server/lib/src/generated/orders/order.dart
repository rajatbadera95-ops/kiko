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
import 'package:kiko_server/src/generated/protocol.dart' as _ihby9cwl;
import 'package:serverpod/serverpod.dart' as _is;

abstract class Order implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Order._({
    this.id,
    required this.userId,
    required this.restaurantId,
    required this.deliveryAddress,
    required this.destLat,
    required this.destLng,
    bool? cutleryRequired,
    this.chefSuggestion,
    double? donationAmount,
    required this.appliedCoupons,
    String? deliveryMode,
    this.scheduledTime,
    String? paymentMethod,
    this.paymentTxnId,
    this.fcmToken,
    bool? isPaid,
    required this.itemTotal,
    required this.discountTotal,
    required this.taxAndFees,
    required this.finalAmount,
    String? status,
    this.riderName,
    this.riderPhone,
    this.rating,
  }) : cutleryRequired = cutleryRequired ?? false,
       donationAmount = donationAmount ?? 0.0,
       deliveryMode = deliveryMode ?? 'NOW',
       paymentMethod = paymentMethod ?? 'UPI',
       isPaid = isPaid ?? false,
       status = status ?? 'PLACED';

  factory Order({
    int? id,
    required int userId,
    required int restaurantId,
    required String deliveryAddress,
    required double destLat,
    required double destLng,
    bool? cutleryRequired,
    String? chefSuggestion,
    double? donationAmount,
    required List<String> appliedCoupons,
    String? deliveryMode,
    DateTime? scheduledTime,
    String? paymentMethod,
    String? paymentTxnId,
    String? fcmToken,
    bool? isPaid,
    required double itemTotal,
    required double discountTotal,
    required double taxAndFees,
    required double finalAmount,
    String? status,
    String? riderName,
    String? riderPhone,
    int? rating,
  }) = _OrderImpl;

  factory Order.fromJson(Map<String, dynamic> jsonSerialization) {
    return Order(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      restaurantId: jsonSerialization['restaurantId'] as int,
      deliveryAddress: jsonSerialization['deliveryAddress'] as String,
      destLat: (jsonSerialization['destLat'] as num).toDouble(),
      destLng: (jsonSerialization['destLng'] as num).toDouble(),
      cutleryRequired: jsonSerialization['cutleryRequired'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['cutleryRequired'],
            ),
      chefSuggestion: jsonSerialization['chefSuggestion'] as String?,
      donationAmount: (jsonSerialization['donationAmount'] as num?)?.toDouble(),
      appliedCoupons: _ihby9cwl.Protocol().deserialize<List<String>>(
        jsonSerialization['appliedCoupons'],
      ),
      deliveryMode: jsonSerialization['deliveryMode'] as String?,
      scheduledTime: jsonSerialization['scheduledTime'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledTime'],
            ),
      paymentMethod: jsonSerialization['paymentMethod'] as String?,
      paymentTxnId: jsonSerialization['paymentTxnId'] as String?,
      fcmToken: jsonSerialization['fcmToken'] as String?,
      isPaid: jsonSerialization['isPaid'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPaid']),
      itemTotal: (jsonSerialization['itemTotal'] as num).toDouble(),
      discountTotal: (jsonSerialization['discountTotal'] as num).toDouble(),
      taxAndFees: (jsonSerialization['taxAndFees'] as num).toDouble(),
      finalAmount: (jsonSerialization['finalAmount'] as num).toDouble(),
      status: jsonSerialization['status'] as String?,
      riderName: jsonSerialization['riderName'] as String?,
      riderPhone: jsonSerialization['riderPhone'] as String?,
      rating: jsonSerialization['rating'] as int?,
    );
  }

  static final t = OrderTable();

  static const db = OrderRepository._();

  @override
  int? id;

  int userId;

  int restaurantId;

  String deliveryAddress;

  double destLat;

  double destLng;

  bool cutleryRequired;

  String? chefSuggestion;

  double donationAmount;

  List<String> appliedCoupons;

  String deliveryMode;

  DateTime? scheduledTime;

  String paymentMethod;

  String? paymentTxnId;

  String? fcmToken;

  bool isPaid;

  double itemTotal;

  double discountTotal;

  double taxAndFees;

  double finalAmount;

  String status;

  String? riderName;

  String? riderPhone;

  int? rating;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Order copyWith({
    int? id,
    int? userId,
    int? restaurantId,
    String? deliveryAddress,
    double? destLat,
    double? destLng,
    bool? cutleryRequired,
    String? chefSuggestion,
    double? donationAmount,
    List<String>? appliedCoupons,
    String? deliveryMode,
    DateTime? scheduledTime = const _is.$UndefinedDateTime(),
    String? paymentMethod,
    String? paymentTxnId,
    String? fcmToken,
    bool? isPaid,
    double? itemTotal,
    double? discountTotal,
    double? taxAndFees,
    double? finalAmount,
    String? status,
    String? riderName,
    String? riderPhone,
    int? rating,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Order',
      if (id != null) 'id': id,
      'userId': userId,
      'restaurantId': restaurantId,
      'deliveryAddress': deliveryAddress,
      'destLat': destLat,
      'destLng': destLng,
      'cutleryRequired': cutleryRequired,
      if (chefSuggestion != null) 'chefSuggestion': chefSuggestion,
      'donationAmount': donationAmount,
      'appliedCoupons': appliedCoupons.toJson(),
      'deliveryMode': deliveryMode,
      if (scheduledTime != null) 'scheduledTime': scheduledTime?.toJson(),
      'paymentMethod': paymentMethod,
      if (paymentTxnId != null) 'paymentTxnId': paymentTxnId,
      if (fcmToken != null) 'fcmToken': fcmToken,
      'isPaid': isPaid,
      'itemTotal': itemTotal,
      'discountTotal': discountTotal,
      'taxAndFees': taxAndFees,
      'finalAmount': finalAmount,
      'status': status,
      if (riderName != null) 'riderName': riderName,
      if (riderPhone != null) 'riderPhone': riderPhone,
      if (rating != null) 'rating': rating,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Order',
      if (id != null) 'id': id,
      'userId': userId,
      'restaurantId': restaurantId,
      'deliveryAddress': deliveryAddress,
      'destLat': destLat,
      'destLng': destLng,
      'cutleryRequired': cutleryRequired,
      if (chefSuggestion != null) 'chefSuggestion': chefSuggestion,
      'donationAmount': donationAmount,
      'appliedCoupons': appliedCoupons.toJson(),
      'deliveryMode': deliveryMode,
      if (scheduledTime != null) 'scheduledTime': scheduledTime?.toJson(),
      'paymentMethod': paymentMethod,
      if (paymentTxnId != null) 'paymentTxnId': paymentTxnId,
      if (fcmToken != null) 'fcmToken': fcmToken,
      'isPaid': isPaid,
      'itemTotal': itemTotal,
      'discountTotal': discountTotal,
      'taxAndFees': taxAndFees,
      'finalAmount': finalAmount,
      'status': status,
      if (riderName != null) 'riderName': riderName,
      if (riderPhone != null) 'riderPhone': riderPhone,
      if (rating != null) 'rating': rating,
    };
  }

  static OrderInclude include() {
    return OrderInclude._();
  }

  static OrderIncludeList includeList({
    _is.WhereExpressionBuilder<OrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    OrderInclude? include,
  }) {
    return OrderIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OrderImpl extends Order {
  _OrderImpl({
    int? id,
    required int userId,
    required int restaurantId,
    required String deliveryAddress,
    required double destLat,
    required double destLng,
    bool? cutleryRequired,
    String? chefSuggestion,
    double? donationAmount,
    required List<String> appliedCoupons,
    String? deliveryMode,
    DateTime? scheduledTime,
    String? paymentMethod,
    String? paymentTxnId,
    String? fcmToken,
    bool? isPaid,
    required double itemTotal,
    required double discountTotal,
    required double taxAndFees,
    required double finalAmount,
    String? status,
    String? riderName,
    String? riderPhone,
    int? rating,
  }) : super._(
         id: id,
         userId: userId,
         restaurantId: restaurantId,
         deliveryAddress: deliveryAddress,
         destLat: destLat,
         destLng: destLng,
         cutleryRequired: cutleryRequired,
         chefSuggestion: chefSuggestion,
         donationAmount: donationAmount,
         appliedCoupons: appliedCoupons,
         deliveryMode: deliveryMode,
         scheduledTime: scheduledTime,
         paymentMethod: paymentMethod,
         paymentTxnId: paymentTxnId,
         fcmToken: fcmToken,
         isPaid: isPaid,
         itemTotal: itemTotal,
         discountTotal: discountTotal,
         taxAndFees: taxAndFees,
         finalAmount: finalAmount,
         status: status,
         riderName: riderName,
         riderPhone: riderPhone,
         rating: rating,
       );

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Order copyWith({
    Object? id = _Undefined,
    int? userId,
    int? restaurantId,
    String? deliveryAddress,
    double? destLat,
    double? destLng,
    bool? cutleryRequired,
    Object? chefSuggestion = _Undefined,
    double? donationAmount,
    List<String>? appliedCoupons,
    String? deliveryMode,
    DateTime? scheduledTime = const _is.$UndefinedDateTime(),
    String? paymentMethod,
    Object? paymentTxnId = _Undefined,
    Object? fcmToken = _Undefined,
    bool? isPaid,
    double? itemTotal,
    double? discountTotal,
    double? taxAndFees,
    double? finalAmount,
    String? status,
    Object? riderName = _Undefined,
    Object? riderPhone = _Undefined,
    Object? rating = _Undefined,
  }) {
    return Order(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      restaurantId: restaurantId ?? this.restaurantId,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      destLat: destLat ?? this.destLat,
      destLng: destLng ?? this.destLng,
      cutleryRequired: cutleryRequired ?? this.cutleryRequired,
      chefSuggestion: chefSuggestion is String?
          ? chefSuggestion
          : this.chefSuggestion,
      donationAmount: donationAmount ?? this.donationAmount,
      appliedCoupons:
          appliedCoupons ?? this.appliedCoupons.map((e0) => e0).toList(),
      deliveryMode: deliveryMode ?? this.deliveryMode,
      scheduledTime: scheduledTime is _is.UndefinedSentinel
          ? this.scheduledTime
          : scheduledTime,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentTxnId: paymentTxnId is String? ? paymentTxnId : this.paymentTxnId,
      fcmToken: fcmToken is String? ? fcmToken : this.fcmToken,
      isPaid: isPaid ?? this.isPaid,
      itemTotal: itemTotal ?? this.itemTotal,
      discountTotal: discountTotal ?? this.discountTotal,
      taxAndFees: taxAndFees ?? this.taxAndFees,
      finalAmount: finalAmount ?? this.finalAmount,
      status: status ?? this.status,
      riderName: riderName is String? ? riderName : this.riderName,
      riderPhone: riderPhone is String? ? riderPhone : this.riderPhone,
      rating: rating is int? ? rating : this.rating,
    );
  }
}

class OrderUpdateTable extends _is.UpdateTable<OrderTable> {
  OrderUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> restaurantId(int value) => _is.ColumnValue(
    table.restaurantId,
    value,
  );

  _is.ColumnValue<String, String> deliveryAddress(String value) =>
      _is.ColumnValue(
        table.deliveryAddress,
        value,
      );

  _is.ColumnValue<double, double> destLat(double value) => _is.ColumnValue(
    table.destLat,
    value,
  );

  _is.ColumnValue<double, double> destLng(double value) => _is.ColumnValue(
    table.destLng,
    value,
  );

  _is.ColumnValue<bool, bool> cutleryRequired(bool value) => _is.ColumnValue(
    table.cutleryRequired,
    value,
  );

  _is.ColumnValue<String, String> chefSuggestion(String? value) =>
      _is.ColumnValue(
        table.chefSuggestion,
        value,
      );

  _is.ColumnValue<double, double> donationAmount(double value) =>
      _is.ColumnValue(
        table.donationAmount,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> appliedCoupons(
    List<String> value,
  ) => _is.ColumnValue(
    table.appliedCoupons,
    value,
  );

  _is.ColumnValue<String, String> deliveryMode(String value) => _is.ColumnValue(
    table.deliveryMode,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> scheduledTime(DateTime? value) =>
      _is.ColumnValue(
        table.scheduledTime,
        value,
      );

  _is.ColumnValue<String, String> paymentMethod(String value) =>
      _is.ColumnValue(
        table.paymentMethod,
        value,
      );

  _is.ColumnValue<String, String> paymentTxnId(String? value) =>
      _is.ColumnValue(
        table.paymentTxnId,
        value,
      );

  _is.ColumnValue<String, String> fcmToken(String? value) => _is.ColumnValue(
    table.fcmToken,
    value,
  );

  _is.ColumnValue<bool, bool> isPaid(bool value) => _is.ColumnValue(
    table.isPaid,
    value,
  );

  _is.ColumnValue<double, double> itemTotal(double value) => _is.ColumnValue(
    table.itemTotal,
    value,
  );

  _is.ColumnValue<double, double> discountTotal(double value) =>
      _is.ColumnValue(
        table.discountTotal,
        value,
      );

  _is.ColumnValue<double, double> taxAndFees(double value) => _is.ColumnValue(
    table.taxAndFees,
    value,
  );

  _is.ColumnValue<double, double> finalAmount(double value) => _is.ColumnValue(
    table.finalAmount,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> riderName(String? value) => _is.ColumnValue(
    table.riderName,
    value,
  );

  _is.ColumnValue<String, String> riderPhone(String? value) => _is.ColumnValue(
    table.riderPhone,
    value,
  );

  _is.ColumnValue<int, int> rating(int? value) => _is.ColumnValue(
    table.rating,
    value,
  );
}

class OrderTable extends _is.Table<int?> {
  OrderTable({super.tableRelation}) : super(tableName: 'orders') {
    updateTable = OrderUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    restaurantId = _is.ColumnInt(
      'restaurantId',
      this,
    );
    deliveryAddress = _is.ColumnString(
      'deliveryAddress',
      this,
    );
    destLat = _is.ColumnDouble(
      'destLat',
      this,
    );
    destLng = _is.ColumnDouble(
      'destLng',
      this,
    );
    cutleryRequired = _is.ColumnBool(
      'cutleryRequired',
      this,
      hasDefault: true,
    );
    chefSuggestion = _is.ColumnString(
      'chefSuggestion',
      this,
    );
    donationAmount = _is.ColumnDouble(
      'donationAmount',
      this,
      hasDefault: true,
    );
    appliedCoupons = _is.ColumnSerializable<List<String>>(
      'appliedCoupons',
      this,
    );
    deliveryMode = _is.ColumnString(
      'deliveryMode',
      this,
      hasDefault: true,
    );
    scheduledTime = _is.ColumnDateTime(
      'scheduledTime',
      this,
    );
    paymentMethod = _is.ColumnString(
      'paymentMethod',
      this,
      hasDefault: true,
    );
    paymentTxnId = _is.ColumnString(
      'paymentTxnId',
      this,
    );
    fcmToken = _is.ColumnString(
      'fcmToken',
      this,
    );
    isPaid = _is.ColumnBool(
      'isPaid',
      this,
      hasDefault: true,
    );
    itemTotal = _is.ColumnDouble(
      'itemTotal',
      this,
    );
    discountTotal = _is.ColumnDouble(
      'discountTotal',
      this,
    );
    taxAndFees = _is.ColumnDouble(
      'taxAndFees',
      this,
    );
    finalAmount = _is.ColumnDouble(
      'finalAmount',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    riderName = _is.ColumnString(
      'riderName',
      this,
    );
    riderPhone = _is.ColumnString(
      'riderPhone',
      this,
    );
    rating = _is.ColumnInt(
      'rating',
      this,
    );
  }

  late final OrderUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnInt restaurantId;

  late final _is.ColumnString deliveryAddress;

  late final _is.ColumnDouble destLat;

  late final _is.ColumnDouble destLng;

  late final _is.ColumnBool cutleryRequired;

  late final _is.ColumnString chefSuggestion;

  late final _is.ColumnDouble donationAmount;

  late final _is.ColumnSerializable<List<String>> appliedCoupons;

  late final _is.ColumnString deliveryMode;

  late final _is.ColumnDateTime scheduledTime;

  late final _is.ColumnString paymentMethod;

  late final _is.ColumnString paymentTxnId;

  late final _is.ColumnString fcmToken;

  late final _is.ColumnBool isPaid;

  late final _is.ColumnDouble itemTotal;

  late final _is.ColumnDouble discountTotal;

  late final _is.ColumnDouble taxAndFees;

  late final _is.ColumnDouble finalAmount;

  late final _is.ColumnString status;

  late final _is.ColumnString riderName;

  late final _is.ColumnString riderPhone;

  late final _is.ColumnInt rating;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    restaurantId,
    deliveryAddress,
    destLat,
    destLng,
    cutleryRequired,
    chefSuggestion,
    donationAmount,
    appliedCoupons,
    deliveryMode,
    scheduledTime,
    paymentMethod,
    paymentTxnId,
    fcmToken,
    isPaid,
    itemTotal,
    discountTotal,
    taxAndFees,
    finalAmount,
    status,
    riderName,
    riderPhone,
    rating,
  ];
}

class OrderInclude extends _is.IncludeObject {
  OrderInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Order.t;
}

class OrderIncludeList extends _is.IncludeList {
  OrderIncludeList._({
    _is.WhereExpressionBuilder<OrderTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Order.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Order.t;
}

class OrderRepository {
  const OrderRepository._();

  /// Returns a list of [Order]s matching the given query parameters.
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
  Future<List<Order>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Order>(
      where: where?.call(Order.t),
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Order]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Order.t`.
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
  _ida.Stream<List<Order>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Order>(
      where: where?.call(Order.t),
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Order] matching the given query parameters.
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
  Future<Order?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrderTable>? where,
    int? offset,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Order>(
      where: where?.call(Order.t),
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Order] by its [id] or null if no such row exists.
  Future<Order?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Order>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Order]s in the list and returns the inserted rows.
  ///
  /// The returned [Order]s will have their `id` fields set.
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
  Future<List<Order>> insert(
    _is.DatabaseSession session,
    List<Order> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Order>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Order] and returns the inserted row.
  ///
  /// The returned [Order] will have its `id` field set.
  Future<Order> insertRow(
    _is.DatabaseSession session,
    Order row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Order>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Order]s in the list and returns the resulting rows.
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
  /// The returned [Order]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Order>> upsert(
    _is.DatabaseSession session,
    List<Order> rows, {
    required _is.ColumnSelections<OrderTable> conflictColumns,
    _is.ColumnSelections<OrderTable>? updateColumns,
    _is.WhereExpressionBuilder<OrderTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Order>(
      rows,
      conflictColumns: conflictColumns(Order.t),
      updateColumns: updateColumns?.call(Order.t),
      updateWhere: updateWhere?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Order] and returns the resulting row.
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
  /// The returned [Order] will have its `id` field set.
  Future<Order?> upsertRow(
    _is.DatabaseSession session,
    Order row, {
    required _is.ColumnSelections<OrderTable> conflictColumns,
    _is.ColumnSelections<OrderTable>? updateColumns,
    _is.WhereExpressionBuilder<OrderTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Order>(
      row,
      conflictColumns: conflictColumns(Order.t),
      updateColumns: updateColumns?.call(Order.t),
      updateWhere: updateWhere?.call(Order.t),
      transaction: transaction,
    );
  }

  /// Updates all [Order]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Order>> update(
    _is.DatabaseSession session,
    List<Order> rows, {
    _is.ColumnSelections<OrderTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Order>(
      rows,
      columns: columns?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Order]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Order> updateRow(
    _is.DatabaseSession session,
    Order row, {
    _is.ColumnSelections<OrderTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Order>(
      row,
      columns: columns?.call(Order.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Order] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Order?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OrderUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Order>(
      id,
      columnValues: columnValues(Order.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Order]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Order>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OrderUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<OrderTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Order>(
      columnValues: columnValues(Order.t.updateTable),
      where: where(Order.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Order]s in the list and returns the deleted rows.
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
  Future<List<Order>> delete(
    _is.DatabaseSession session,
    List<Order> rows, {
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Order>(
      rows,
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Order].
  Future<Order> deleteRow(
    _is.DatabaseSession session,
    Order row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Order>(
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
  Future<List<Order>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrderTable> where,
    _is.OrderByBuilder<OrderTable>? orderBy,
    _is.OrderByListBuilder<OrderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Order>(
      where: where(Order.t),
      orderBy: orderBy?.call(Order.t),
      orderByList: orderByList?.call(Order.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OrderTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Order>(
      where: where?.call(Order.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Order] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OrderTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Order>(
      where: where(Order.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
