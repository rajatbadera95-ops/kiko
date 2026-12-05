/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:kiko_client/src/protocol/orders/order.dart' as _isqlmvr3;
import 'package:kiko_client/src/protocol/orders/order_item.dart' as _isnw6i87;
import 'package:kiko_client/src/protocol/restaurants/menu_item.dart'
    as _ioug5jx1;
import 'package:kiko_client/src/protocol/restaurants/restaurant.dart'
    as _i1bk0u0y;
import 'package:kiko_client/src/protocol/users/user_address.dart' as _iiq4891w;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'orders/order.dart' as _ia2sbmwd;
import 'orders/order_item.dart' as _is46w9g4;
import 'restaurants/menu_item.dart' as _ihbe9dd1;
import 'restaurants/restaurant.dart' as _iobtpwkl;
import 'tracking/rider_location.dart' as _iuc9bs97;
import 'users/app_user.dart' as _iczy18ft;
import 'users/user_address.dart' as _ium25y8u;
export 'greetings/greeting.dart';
export 'orders/order.dart';
export 'orders/order_item.dart';
export 'restaurants/menu_item.dart';
export 'restaurants/restaurant.dart';
export 'tracking/rider_location.dart';
export 'users/app_user.dart';
export 'users/user_address.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ia2sbmwd.Order>,
          _isc.getType<_is46w9g4.OrderItem>,
          _isc.getType<_ihbe9dd1.MenuItem>,
          _isc.getType<_iobtpwkl.Restaurant>,
          _isc.getType<_iuc9bs97.RiderLocation>,
          _isc.getType<_iczy18ft.AppUser>,
          _isc.getType<_ium25y8u.UserAddress>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ia2sbmwd.Order?>,
          _isc.getType<_is46w9g4.OrderItem?>,
          _isc.getType<_ihbe9dd1.MenuItem?>,
          _isc.getType<_iobtpwkl.Restaurant?>,
          _isc.getType<_iuc9bs97.RiderLocation?>,
          _isc.getType<_iczy18ft.AppUser?>,
          _isc.getType<_ium25y8u.UserAddress?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_isnw6i87.OrderItem>>,
          _isc.getType<List<_isqlmvr3.Order>>,
          _isc.getType<List<_i1bk0u0y.Restaurant>>,
          _isc.getType<List<_ioug5jx1.MenuItem>>,
          _isc.getType<Map<String, double>>,
          _isc.getType<List<_iiq4891w.UserAddress>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'Order',
          'OrderItem',
          'MenuItem',
          'Restaurant',
          'RiderLocation',
          'AppUser',
          'UserAddress',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ia2sbmwd.Order) {
      return _ia2sbmwd.Order.fromJson(data) as T;
    }
    if (t == _is46w9g4.OrderItem) {
      return _is46w9g4.OrderItem.fromJson(data) as T;
    }
    if (t == _ihbe9dd1.MenuItem) {
      return _ihbe9dd1.MenuItem.fromJson(data) as T;
    }
    if (t == _iobtpwkl.Restaurant) {
      return _iobtpwkl.Restaurant.fromJson(data) as T;
    }
    if (t == _iuc9bs97.RiderLocation) {
      return _iuc9bs97.RiderLocation.fromJson(data) as T;
    }
    if (t == _iczy18ft.AppUser) {
      return _iczy18ft.AppUser.fromJson(data) as T;
    }
    if (t == _ium25y8u.UserAddress) {
      return _ium25y8u.UserAddress.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia2sbmwd.Order?>()) {
      return (data != null ? _ia2sbmwd.Order.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_is46w9g4.OrderItem?>()) {
      return (data != null ? _is46w9g4.OrderItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihbe9dd1.MenuItem?>()) {
      return (data != null ? _ihbe9dd1.MenuItem.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iobtpwkl.Restaurant?>()) {
      return (data != null ? _iobtpwkl.Restaurant.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuc9bs97.RiderLocation?>()) {
      return (data != null ? _iuc9bs97.RiderLocation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iczy18ft.AppUser?>()) {
      return (data != null ? _iczy18ft.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ium25y8u.UserAddress?>()) {
      return (data != null ? _ium25y8u.UserAddress.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_isnw6i87.OrderItem>) {
      return (data as List)
              .map((e) => deserialize<_isnw6i87.OrderItem>(e))
              .toList()
          as T;
    }
    if (t == List<_isqlmvr3.Order>) {
      return (data as List).map((e) => deserialize<_isqlmvr3.Order>(e)).toList()
          as T;
    }
    if (t == List<_i1bk0u0y.Restaurant>) {
      return (data as List)
              .map((e) => deserialize<_i1bk0u0y.Restaurant>(e))
              .toList()
          as T;
    }
    if (t == List<_ioug5jx1.MenuItem>) {
      return (data as List)
              .map((e) => deserialize<_ioug5jx1.MenuItem>(e))
              .toList()
          as T;
    }
    if (t == Map<String, double>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<double>(v)),
          )
          as T;
    }
    if (t == List<_iiq4891w.UserAddress>) {
      return (data as List)
              .map((e) => deserialize<_iiq4891w.UserAddress>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _ia2sbmwd.Order => 'Order',
      _is46w9g4.OrderItem => 'OrderItem',
      _ihbe9dd1.MenuItem => 'MenuItem',
      _iobtpwkl.Restaurant => 'Restaurant',
      _iuc9bs97.RiderLocation => 'RiderLocation',
      _iczy18ft.AppUser => 'AppUser',
      _ium25y8u.UserAddress => 'UserAddress',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('kiko.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ia2sbmwd.Order():
        return 'Order';
      case _is46w9g4.OrderItem():
        return 'OrderItem';
      case _ihbe9dd1.MenuItem():
        return 'MenuItem';
      case _iobtpwkl.Restaurant():
        return 'Restaurant';
      case _iuc9bs97.RiderLocation():
        return 'RiderLocation';
      case _iczy18ft.AppUser():
        return 'AppUser';
      case _ium25y8u.UserAddress():
        return 'UserAddress';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Order') {
      return deserialize<_ia2sbmwd.Order>(data['data']);
    }
    if (dataClassName == 'OrderItem') {
      return deserialize<_is46w9g4.OrderItem>(data['data']);
    }
    if (dataClassName == 'MenuItem') {
      return deserialize<_ihbe9dd1.MenuItem>(data['data']);
    }
    if (dataClassName == 'Restaurant') {
      return deserialize<_iobtpwkl.Restaurant>(data['data']);
    }
    if (dataClassName == 'RiderLocation') {
      return deserialize<_iuc9bs97.RiderLocation>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_iczy18ft.AppUser>(data['data']);
    }
    if (dataClassName == 'UserAddress') {
      return deserialize<_ium25y8u.UserAddress>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('kiko', this);
    _iacc.Protocol().registerHostProtocol('kiko', this);
  }

  @override
  String getModuleName() => 'kiko';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
