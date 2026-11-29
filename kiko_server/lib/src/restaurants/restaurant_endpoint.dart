import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class RestaurantEndpoint extends Endpoint {
  Future<List<Restaurant>> getNearbyRestaurants(Session session, double lat, double lng) async {
    var restaurants = await Restaurant.db.find(session);

    if (restaurants.isEmpty) {
      final r1 = await Restaurant.db.insertRow(session, Restaurant(
        name: 'BOX8',
        history: 'Founded in 2012, serving authentic desi meals.',
        prestigiousSpecialty: 'North Indian Thalis',
        specialties: ['North Indian', 'Thalis', 'Desi Meals'],
        cuisine: 'North Indian',
        address: 'Bandra West, Mumbai',
        latitude: lat + 0.01,
        longitude: lng + 0.01,
        rating: 4.5,
        deliveryTimeMins: 25,
        imageUrl: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=600',
      ));

      final r2 = await Restaurant.db.insertRow(session, Restaurant(
        name: 'MOJO Pizza',
        history: 'Pioneers of the 2X toppings pizza.',
        prestigiousSpecialty: 'Loaded Pizzas',
        specialties: ['Pizzas', 'Italian', 'Garlic Bread'],
        cuisine: 'Italian',
        address: 'Andheri West, Mumbai',
        latitude: lat - 0.01,
        longitude: lng - 0.01,
        rating: 4.7,
        deliveryTimeMins: 30,
        imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=600',
      ));

      restaurants = [r1, r2];

      await MenuItem.db.insertRow(session, MenuItem(
        restaurantId: r1.id!,
        category: 'Main Course',
        name: 'Paneer Makhani All-in-1 Meal',
        description: 'Creamy paneer makhani, dal makhani, 2 parathas, rice & gulab jamun.',
        calories: 850,
        servesPeople: 'Serves 1',
        tag: 'Bestseller',
        originalPrice: 280,
        offerPrice: 196,
        isVeg: true,
        customizationJson: '{}',
        imageUrl: 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=600',
      ));

      await MenuItem.db.insertRow(session, MenuItem(
        restaurantId: r2.id!,
        category: 'Pizza',
        name: 'Loaded Farmhouse 10" Pizza',
        description: '2X toppings with capsicum, grilled mushrooms, baby corn & mozzarella.',
        calories: 1200,
        servesPeople: 'Serves 2-3',
        tag: 'Chef\'s Special',
        originalPrice: 390,
        offerPrice: 273,
        isVeg: true,
        customizationJson: '{}',
        imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=600',
      ));
    }

    return restaurants;
  }

  Future<List<MenuItem>> getMenuItems(Session session, int restaurantId) async {
    return await MenuItem.db.find(
      session,
      where: (t) => t.restaurantId.equals(restaurantId),
    );
  }
}
