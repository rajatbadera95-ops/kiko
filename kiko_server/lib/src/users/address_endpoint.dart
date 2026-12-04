import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class AddressEndpoint extends Endpoint {

  Future<UserAddress> addAddress(Session session, UserAddress address) async {
    if (address.isDefault) {
      // Reset existing defaults for user
      var existing = await UserAddress.db.find(
        session,
        where: (t) => t.userId.equals(address.userId),
      );
      for (var a in existing) {
        if (a.isDefault) {
          a.isDefault = false;
          await UserAddress.db.updateRow(session, a);
        }
      }
    }
    return await UserAddress.db.insertRow(session, address);
  }

  Future<List<UserAddress>> getUserAddresses(Session session, int userId) async {
    var addresses = await UserAddress.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );

    // Seed default addresses if empty
    if (addresses.isEmpty) {
      final home = await UserAddress.db.insertRow(
        session,
        UserAddress(
          userId: userId,
          label: 'Home',
          address: '42, Galaxy Apartments, Bandra West, Mumbai, 400050',
          latitude: 19.0596,
          longitude: 72.8295,
          isDefault: true,
        ),
      );
      final work = await UserAddress.db.insertRow(
        session,
        UserAddress(
          userId: userId,
          label: 'Work',
          address: 'WeWork BKC, C-20, G Block, BKC, Mumbai, 400051',
          latitude: 19.0650,
          longitude: 72.8680,
          isDefault: false,
        ),
      );
      addresses = [home, work];
    }

    return addresses;
  }

  Future<bool> deleteAddress(Session session, int addressId) async {
    final deleted = await UserAddress.db.deleteWhere(
      session,
      where: (t) => t.id.equals(addressId),
    );
    return deleted.isNotEmpty;
  }
}
