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

abstract class UserAddress
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDefault']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String label;

  String address;

  double latitude;

  double longitude;

  bool isDefault;

  /// Returns a shallow copy of this [UserAddress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
