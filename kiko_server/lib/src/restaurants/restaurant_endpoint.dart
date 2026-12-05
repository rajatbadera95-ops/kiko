import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class RestaurantEndpoint extends Endpoint {

  Future<List<Restaurant>> getNearbyRestaurants(Session session, double lat, double lng) async {
    // Try Google Places API (New) if apiKey configured in passwords.yaml
    final apiKey = session.passwords['googlePlacesApiKey'];

    if (apiKey != null && apiKey.isNotEmpty) {
      try {
        final url = Uri.parse('https://places.googleapis.com/v1/places:searchNearby');
        final response = await http.post(
          url,
          headers: {
            'Content-Type': 'application/json',
            'X-Goog-Api-Key': apiKey,
            'X-Goog-FieldMask': 'places.id,places.displayName,places.formattedAddress,places.location,places.rating,places.types',
          },
          body: jsonEncode({
            'includedTypes': ['restaurant', 'meal_takeaway', 'fast_food_restaurant'],
            'maxResultCount': 10,
            'locationRestriction': {
              'circle': {
                'center': {'latitude': lat, 'longitude': lng},
                'radius': 5000.0,
              }
            }
          }),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body) as Map<String, dynamic>;
          final places = data['places'] as List<dynamic>?;
          if (places != null && places.isNotEmpty) {
            for (final p in places) {
              final placeId = p['id'] as String?;
              final name = p['displayName']?['text'] as String? ?? 'Restaurant';
              final address = p['formattedAddress'] as String? ?? 'Nearby location';
              final pLat = (p['location']?['latitude'] as num?)?.toDouble() ?? lat;
              final pLng = (p['location']?['longitude'] as num?)?.toDouble() ?? lng;
              final rating = (p['rating'] as num?)?.toDouble() ?? 4.2;

              var existing = await Restaurant.db.findFirstRow(
                session,
                where: (t) => t.placeId.equals(placeId),
              );

              if (existing == null) {
                final created = await Restaurant.db.insertRow(
                  session,
                  Restaurant(
                    placeId: placeId,
                    name: name,
                    history: 'Locally celebrated kitchen near you.',
                    prestigiousSpecialty: 'Chef Signature Special',
                    specialties: ['North Indian', 'Biryani', 'Snacks'],
                    cuisine: 'Multi-cuisine',
                    address: address,
                    latitude: pLat,
                    longitude: pLng,
                    rating: rating,
                    deliveryTimeMins: 25,
                    imageUrl: 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=600',
                  ),
                );

                // Auto-generate sample dishes for discovered place
                await MenuItem.db.insertRow(
                  session,
                  MenuItem(
                    restaurantId: created.id!,
                    category: 'Main Course',
                    name: '$name Signature Bowl',
                    description: 'Specialty delicacy crafted with premium ingredients and aromatic herbs.',
                    calories: 520,
                    servesPeople: 'Serves 1',
                    tag: 'Bestseller',
                    originalPrice: 240,
                    offerPrice: 168,
                    isVeg: true,
                    customizationJson: '{}',
                    imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=600',
                  ),
                );
              }
            }
          }
        }
      } catch (e) {
        session.log('Google Places fetch fallback: $e', level: LogLevel.warning);
      }
    }

    var restaurants = await Restaurant.db.find(session);

    // Seed robust multi-brand kitchens if table is still empty
    if (restaurants.isEmpty) {
      final r1 = await Restaurant.db.insertRow(session, Restaurant(
        placeId: 'kiko_box8',
        name: 'BOX8 - Desi Meals',
        history: 'Founded in 2012, serving authentic desi thalis, parathas, and homestyle bowls.',
        prestigiousSpecialty: 'North Indian Thalis',
        specialties: ['North Indian', 'Thalis', 'Desi Meals'],
        cuisine: 'North Indian',
        address: 'Bandra West, Mumbai',
        latitude: lat + 0.008,
        longitude: lng + 0.006,
        rating: 4.6,
        deliveryTimeMins: 25,
        imageUrl: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=600',
      ));

      final r2 = await Restaurant.db.insertRow(session, Restaurant(
        placeId: 'kiko_mojo',
        name: 'MOJO Pizza - 2X Toppings',
        history: 'Pioneers of thick, loaded double-cheese and 2X toppings sourdough pizzas.',
        prestigiousSpecialty: 'Loaded Pizzas',
        specialties: ['Pizzas', 'Italian', 'Garlic Bread'],
        cuisine: 'Italian',
        address: 'Andheri West, Mumbai',
        latitude: lat - 0.009,
        longitude: lng - 0.007,
        rating: 4.7,
        deliveryTimeMins: 30,
        imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=600',
      ));

      final r3 = await Restaurant.db.insertRow(session, Restaurant(
        placeId: 'kiko_zaza',
        name: 'ZAZA Biryani - Handi Dum',
        history: 'Slow-cooked handi dum biryani using Royal Awadhi spices and long-grain basmati.',
        prestigiousSpecialty: 'Dum Handi Biryani',
        specialties: ['Biryani', 'Mughlai', 'Kebabs'],
        cuisine: 'Mughlai',
        address: 'Bandra BKC, Mumbai',
        latitude: lat + 0.012,
        longitude: lng - 0.004,
        rating: 4.5,
        deliveryTimeMins: 35,
        imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=600',
      ));

      restaurants = [r1, r2, r3];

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

      await MenuItem.db.insertRow(session, MenuItem(
        restaurantId: r3.id!,
        category: 'Biryani',
        name: 'Hyderabadi Chicken Dum Biryani',
        description: 'Slow-cooked layered basmati with saffron spices, tender pieces and burani raita.',
        calories: 940,
        servesPeople: 'Serves 1-2',
        tag: 'Chef\'s Special',
        originalPrice: 340,
        offerPrice: 238,
        isVeg: false,
        customizationJson: '{}',
        imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=600',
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

  /// Calculates dynamic road delivery fee and ETA based on user coordinates & restaurant hub
  Future<Map<String, double>> calculateDeliveryEstimate(
    Session session,
    double userLat,
    double userLng,
    int restaurantId,
  ) async {
    final restaurant = await Restaurant.db.findById(session, restaurantId);
    double restLat = restaurant?.latitude ?? (userLat + 0.02);
    double restLng = restaurant?.longitude ?? (userLng + 0.02);

    // Approximate distance in KM using Haversine
    final double dLat = (restLat - userLat) * 111.0;
    final double dLng = (restLng - userLng) * 111.0;
    final double distanceKm = (dLat * dLat + dLng * dLng > 0)
        ? (dLat.abs() + dLng.abs())
        : 2.5;

    // Base delivery fee ₹30 + ₹10 per km beyond 2 km
    double fee = 30.0;
    if (distanceKm > 2.0) {
      fee += (distanceKm - 2.0) * 10.0;
    }

    double etaMins = 15.0 + (distanceKm * 4.0);

    return {
      'distanceKm': double.parse(distanceKm.toStringAsFixed(1)),
      'deliveryFee': double.parse(fee.toStringAsFixed(0)),
      'etaMins': double.parse(etaMins.toStringAsFixed(0)),
    };
  }
}
