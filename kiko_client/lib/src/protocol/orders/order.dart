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
import 'package:kiko_client/src/protocol/protocol.dart' as _ixgq955p;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class Order
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['cutleryRequired'],
            ),
      chefSuggestion: jsonSerialization['chefSuggestion'] as String?,
      donationAmount: (jsonSerialization['donationAmount'] as num?)?.toDouble(),
      appliedCoupons: _ixgq955p.Protocol().deserialize<List<String>>(
        jsonSerialization['appliedCoupons'],
      ),
      deliveryMode: jsonSerialization['deliveryMode'] as String?,
      scheduledTime: jsonSerialization['scheduledTime'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledTime'],
            ),
      paymentMethod: jsonSerialization['paymentMethod'] as String?,
      paymentTxnId: jsonSerialization['paymentTxnId'] as String?,
      fcmToken: jsonSerialization['fcmToken'] as String?,
      isPaid: jsonSerialization['isPaid'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPaid']),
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Order]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? scheduledTime = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? scheduledTime = const _isc.$UndefinedDateTime(),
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
      scheduledTime: scheduledTime is _isc.UndefinedSentinel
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
