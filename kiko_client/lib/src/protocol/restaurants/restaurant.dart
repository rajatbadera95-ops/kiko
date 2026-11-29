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

abstract class Restaurant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Restaurant._({
    this.id,
    this.placeId,
    required this.name,
    required this.history,
    required this.prestigiousSpecialty,
    required this.specialties,
    required this.cuisine,
    required this.address,
    required this.latitude,
    required this.longitude,
    double? rating,
    int? deliveryTimeMins,
    required this.imageUrl,
  }) : rating = rating ?? 4.5,
       deliveryTimeMins = deliveryTimeMins ?? 30;

  factory Restaurant({
    int? id,
    String? placeId,
    required String name,
    required String history,
    required String prestigiousSpecialty,
    required List<String> specialties,
    required String cuisine,
    required String address,
    required double latitude,
    required double longitude,
    double? rating,
    int? deliveryTimeMins,
    required String imageUrl,
  }) = _RestaurantImpl;

  factory Restaurant.fromJson(Map<String, dynamic> jsonSerialization) {
    return Restaurant(
      id: jsonSerialization['id'] as int?,
      placeId: jsonSerialization['placeId'] as String?,
      name: jsonSerialization['name'] as String,
      history: jsonSerialization['history'] as String,
      prestigiousSpecialty: jsonSerialization['prestigiousSpecialty'] as String,
      specialties: _ixgq955p.Protocol().deserialize<List<String>>(
        jsonSerialization['specialties'],
      ),
      cuisine: jsonSerialization['cuisine'] as String,
      address: jsonSerialization['address'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      rating: (jsonSerialization['rating'] as num?)?.toDouble(),
      deliveryTimeMins: jsonSerialization['deliveryTimeMins'] as int?,
      imageUrl: jsonSerialization['imageUrl'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String? placeId;

  String name;

  String history;

  String prestigiousSpecialty;

  List<String> specialties;

  String cuisine;

  String address;

  double latitude;

  double longitude;

  double rating;

  int deliveryTimeMins;

  String imageUrl;

  /// Returns a shallow copy of this [Restaurant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Restaurant copyWith({
    int? id,
    String? placeId,
    String? name,
    String? history,
    String? prestigiousSpecialty,
    List<String>? specialties,
    String? cuisine,
    String? address,
    double? latitude,
    double? longitude,
    double? rating,
    int? deliveryTimeMins,
    String? imageUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Restaurant',
      if (id != null) 'id': id,
      if (placeId != null) 'placeId': placeId,
      'name': name,
      'history': history,
      'prestigiousSpecialty': prestigiousSpecialty,
      'specialties': specialties.toJson(),
      'cuisine': cuisine,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'rating': rating,
      'deliveryTimeMins': deliveryTimeMins,
      'imageUrl': imageUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Restaurant',
      if (id != null) 'id': id,
      if (placeId != null) 'placeId': placeId,
      'name': name,
      'history': history,
      'prestigiousSpecialty': prestigiousSpecialty,
      'specialties': specialties.toJson(),
      'cuisine': cuisine,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'rating': rating,
      'deliveryTimeMins': deliveryTimeMins,
      'imageUrl': imageUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RestaurantImpl extends Restaurant {
  _RestaurantImpl({
    int? id,
    String? placeId,
    required String name,
    required String history,
    required String prestigiousSpecialty,
    required List<String> specialties,
    required String cuisine,
    required String address,
    required double latitude,
    required double longitude,
    double? rating,
    int? deliveryTimeMins,
    required String imageUrl,
  }) : super._(
         id: id,
         placeId: placeId,
         name: name,
         history: history,
         prestigiousSpecialty: prestigiousSpecialty,
         specialties: specialties,
         cuisine: cuisine,
         address: address,
         latitude: latitude,
         longitude: longitude,
         rating: rating,
         deliveryTimeMins: deliveryTimeMins,
         imageUrl: imageUrl,
       );

  /// Returns a shallow copy of this [Restaurant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Restaurant copyWith({
    Object? id = _Undefined,
    Object? placeId = _Undefined,
    String? name,
    String? history,
    String? prestigiousSpecialty,
    List<String>? specialties,
    String? cuisine,
    String? address,
    double? latitude,
    double? longitude,
    double? rating,
    int? deliveryTimeMins,
    String? imageUrl,
  }) {
    return Restaurant(
      id: id is int? ? id : this.id,
      placeId: placeId is String? ? placeId : this.placeId,
      name: name ?? this.name,
      history: history ?? this.history,
      prestigiousSpecialty: prestigiousSpecialty ?? this.prestigiousSpecialty,
      specialties: specialties ?? this.specialties.map((e0) => e0).toList(),
      cuisine: cuisine ?? this.cuisine,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      rating: rating ?? this.rating,
      deliveryTimeMins: deliveryTimeMins ?? this.deliveryTimeMins,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
