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

abstract class AppUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppUser._({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.gender,
    required this.address,
    required this.email,
    required this.birthday,
    int? otpCount,
    this.lastOtpWindow,
  }) : otpCount = otpCount ?? 0;

  factory AppUser({
    int? id,
    required String firstName,
    required String lastName,
    required String phone,
    required String gender,
    required String address,
    required String email,
    required DateTime birthday,
    int? otpCount,
    DateTime? lastOtpWindow,
  }) = _AppUserImpl;

  factory AppUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUser(
      id: jsonSerialization['id'] as int?,
      firstName: jsonSerialization['firstName'] as String,
      lastName: jsonSerialization['lastName'] as String,
      phone: jsonSerialization['phone'] as String,
      gender: jsonSerialization['gender'] as String,
      address: jsonSerialization['address'] as String,
      email: jsonSerialization['email'] as String,
      birthday: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['birthday'],
      ),
      otpCount: jsonSerialization['otpCount'] as int?,
      lastOtpWindow: jsonSerialization['lastOtpWindow'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastOtpWindow'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String firstName;

  String lastName;

  String phone;

  String gender;

  String address;

  String email;

  DateTime birthday;

  int otpCount;

  DateTime? lastOtpWindow;

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppUser copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? phone,
    String? gender,
    String? address,
    String? email,
    DateTime? birthday,
    int? otpCount,
    DateTime? lastOtpWindow = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'gender': gender,
      'address': address,
      'email': email,
      'birthday': birthday.toJson(),
      'otpCount': otpCount,
      if (lastOtpWindow != null) 'lastOtpWindow': lastOtpWindow?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'gender': gender,
      'address': address,
      'email': email,
      'birthday': birthday.toJson(),
      'otpCount': otpCount,
      if (lastOtpWindow != null) 'lastOtpWindow': lastOtpWindow?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppUserImpl extends AppUser {
  _AppUserImpl({
    int? id,
    required String firstName,
    required String lastName,
    required String phone,
    required String gender,
    required String address,
    required String email,
    required DateTime birthday,
    int? otpCount,
    DateTime? lastOtpWindow,
  }) : super._(
         id: id,
         firstName: firstName,
         lastName: lastName,
         phone: phone,
         gender: gender,
         address: address,
         email: email,
         birthday: birthday,
         otpCount: otpCount,
         lastOtpWindow: lastOtpWindow,
       );

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppUser copyWith({
    Object? id = _Undefined,
    String? firstName,
    String? lastName,
    String? phone,
    String? gender,
    String? address,
    String? email,
    DateTime? birthday,
    int? otpCount,
    DateTime? lastOtpWindow = const _isc.$UndefinedDateTime(),
  }) {
    return AppUser(
      id: id is int? ? id : this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      email: email ?? this.email,
      birthday: birthday ?? this.birthday,
      otpCount: otpCount ?? this.otpCount,
      lastOtpWindow: lastOtpWindow is _isc.UndefinedSentinel
          ? this.lastOtpWindow
          : lastOtpWindow,
    );
  }
}
