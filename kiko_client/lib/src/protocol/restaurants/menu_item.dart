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

abstract class MenuItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      isVeg: _isc.BoolJsonExtension.fromJson(jsonSerialization['isVeg']),
      customizationJson: jsonSerialization['customizationJson'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [MenuItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
