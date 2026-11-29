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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class RiderLocation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RiderLocation._({
    required this.orderId,
    required this.lat,
    required this.lng,
    required this.progress,
    required this.status,
    required this.etaMins,
  });

  factory RiderLocation({
    required int orderId,
    required double lat,
    required double lng,
    required double progress,
    required String status,
    required int etaMins,
  }) = _RiderLocationImpl;

  factory RiderLocation.fromJson(Map<String, dynamic> jsonSerialization) {
    return RiderLocation(
      orderId: jsonSerialization['orderId'] as int,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      progress: (jsonSerialization['progress'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      etaMins: jsonSerialization['etaMins'] as int,
    );
  }

  int orderId;

  double lat;

  double lng;

  double progress;

  String status;

  int etaMins;

  /// Returns a shallow copy of this [RiderLocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RiderLocation copyWith({
    int? orderId,
    double? lat,
    double? lng,
    double? progress,
    String? status,
    int? etaMins,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RiderLocation',
      'orderId': orderId,
      'lat': lat,
      'lng': lng,
      'progress': progress,
      'status': status,
      'etaMins': etaMins,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RiderLocation',
      'orderId': orderId,
      'lat': lat,
      'lng': lng,
      'progress': progress,
      'status': status,
      'etaMins': etaMins,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RiderLocationImpl extends RiderLocation {
  _RiderLocationImpl({
    required int orderId,
    required double lat,
    required double lng,
    required double progress,
    required String status,
    required int etaMins,
  }) : super._(
         orderId: orderId,
         lat: lat,
         lng: lng,
         progress: progress,
         status: status,
         etaMins: etaMins,
       );

  /// Returns a shallow copy of this [RiderLocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RiderLocation copyWith({
    int? orderId,
    double? lat,
    double? lng,
    double? progress,
    String? status,
    int? etaMins,
  }) {
    return RiderLocation(
      orderId: orderId ?? this.orderId,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      progress: progress ?? this.progress,
      status: status ?? this.status,
      etaMins: etaMins ?? this.etaMins,
    );
  }
}
