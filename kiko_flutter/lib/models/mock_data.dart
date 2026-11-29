import 'package:flutter/material.dart';

class FoodCategory {
  final String id;
  final String name;
  final String imageUrl;

  const FoodCategory({required this.id, required this.name, required this.imageUrl});
}

class OfferBanner {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;

  const OfferBanner({required this.id, required this.title, required this.subtitle, required this.imageUrl});
}

class KitchenBrand {
  final String id;
  final String name;
  final String tagline;
  final Color accentColor;
  final IconData icon;
  final List<String> specialties;
  final double rating;
  final int deliveryTimeMins;
  final String imageUrl;

  const KitchenBrand({
    required this.id,
    required this.name,
    required this.tagline,
    required this.accentColor,
    required this.icon,
    this.specialties = const [],
    this.rating = 4.0,
    this.deliveryTimeMins = 30,
    this.imageUrl = '',
  });
}

class FoodDish {
  final String id;
  final String brandId;
  final String brandName;
  final String name;
  final String description;
  final double regularPrice;
  final bool isVeg;
  final double rating;
  final String imageUrl;
  final int calories;
  final String servesPeople;
  final String? tag; // 'Chef\'s Special' or 'Bestseller'

  const FoodDish({
    required this.id,
    required this.brandId,
    required this.brandName,
    required this.name,
    required this.description,
    required this.regularPrice,
    required this.isVeg,
    required this.rating,
    required this.imageUrl,
    this.calories = 300,
    this.servesPeople = 'Serves 1',
    this.tag,
  });

  /// Kiko Club Member Price = Flat 30% OFF
  double get memberPrice => (regularPrice * 0.70).roundToDouble();
}

class CartController extends ChangeNotifier {
  final Map<String, int> _quantities = {};
  bool isMember = true;

  Map<String, int> get quantities => Map.unmodifiable(_quantities);

  int getQty(String dishId) => _quantities[dishId] ?? 0;

  void addItem(String dishId) {
    _quantities[dishId] = (_quantities[dishId] ?? 0) + 1;
    notifyListeners();
  }

  void removeItem(String dishId) {
    final current = _quantities[dishId] ?? 0;
    if (current <= 1) {
      _quantities.remove(dishId);
    } else {
      _quantities[dishId] = current - 1;
    }
    notifyListeners();
  }

  void clear() {
    _quantities.clear();
    notifyListeners();
  }

  void toggleMembership() {
    isMember = !isMember;
    notifyListeners();
  }

  int get totalItems => _quantities.values.fold(0, (sum, q) => sum + q);

  int get uniqueBrandCount {
    final brandIds = <String>{};
    for (final entry in _quantities.entries) {
      final dish = kMockDishes.firstWhere((d) => d.id == entry.key);
      brandIds.add(dish.brandId);
    }
    return brandIds.length;
  }

  double get regularSubtotal {
    double total = 0;
    for (final entry in _quantities.entries) {
      final dish = kMockDishes.firstWhere((d) => d.id == entry.key);
      total += dish.regularPrice * entry.value;
    }
    return total;
  }

  double get payableSubtotal {
    double total = 0;
    for (final entry in _quantities.entries) {
      final dish = kMockDishes.firstWhere((d) => d.id == entry.key);
      final price = isMember ? dish.memberPrice : dish.regularPrice;
      total += price * entry.value;
    }
    return total;
  }

  /// Includes 30% item discount + waived ₹49 delivery & packaging fees
  double get totalSavings {
    if (!isMember || totalItems == 0) return 0;
    return (regularSubtotal - payableSubtotal) + 49;
  }
}

const List<FoodCategory> kMockCategories = [
  FoodCategory(id: 'c1', name: 'Pizza', imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=200'),
  FoodCategory(id: 'c2', name: 'Biryani', imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=200'),
  FoodCategory(id: 'c3', name: 'Burgers', imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=200'),
  FoodCategory(id: 'c4', name: 'North Indian', imageUrl: 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=200'),
  FoodCategory(id: 'c5', name: 'Rolls', imageUrl: 'https://images.unsplash.com/photo-1587899897387-0d17208d132c?w=200'),
  FoodCategory(id: 'c6', name: 'Desserts', imageUrl: 'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=200'),
];

const List<OfferBanner> kMockOffers = [
  OfferBanner(id: 'o1', title: 'WELCOME50', subtitle: '50% OFF up to ₹100', imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600'),
  OfferBanner(id: 'o2', title: 'KIKO CLUB', subtitle: 'Flat 30% OFF + Free Delivery', imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=600'),
  OfferBanner(id: 'o3', title: 'FESTIVE20', subtitle: '20% OFF on all Party Orders', imageUrl: 'https://images.unsplash.com/photo-1544148103-0773bf10d330?w=600'),
];

const List<KitchenBrand> kMockBrands = [
  KitchenBrand(
    id: 'box8',
    name: 'BOX8',
    tagline: 'Desi Meals',
    accentColor: Color(0xFFFF523B),
    icon: Icons.lunch_dining_rounded,
    specialties: ['North Indian', 'Thalis', 'Desi Meals'],
    rating: 4.5,
    deliveryTimeMins: 25,
    imageUrl: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=600',
  ),
  KitchenBrand(
    id: 'mojo',
    name: 'MOJO Pizza',
    tagline: '2X Toppings',
    accentColor: Color(0xFFE63946),
    icon: Icons.local_pizza_rounded,
    specialties: ['Pizzas', 'Italian', 'Garlic Bread'],
    rating: 4.7,
    deliveryTimeMins: 30,
    imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=600',
  ),
  KitchenBrand(
    id: 'zaza',
    name: 'ZAZA Biryani',
    tagline: 'Handi Dum',
    accentColor: Color(0xFFD97706),
    icon: Icons.rice_bowl_rounded,
    specialties: ['Biryani', 'Mughlai', 'Kebabs'],
    rating: 4.6,
    deliveryTimeMins: 35,
    imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=600',
  ),
  KitchenBrand(
    id: 'nh1',
    name: 'NH1 Bowls',
    tagline: 'Highway Bowls',
    accentColor: Color(0xFF059669),
    icon: Icons.ramen_dining_rounded,
    specialties: ['Bowls', 'North Indian', 'Comfort Food'],
    rating: 4.4,
    deliveryTimeMins: 20,
    imageUrl: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=600',
  ),
  KitchenBrand(
    id: 'leancrust',
    name: 'LeanCrust',
    tagline: 'Thin Crust',
    accentColor: Color(0xFF7C3AED),
    icon: Icons.bakery_dining_rounded,
    specialties: ['Healthy', 'Thin Crust Pizza', 'Salads'],
    rating: 4.8,
    deliveryTimeMins: 30,
    imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=600',
  ),
];

const List<FoodDish> kMockDishes = [
  FoodDish(
    id: 'd1',
    brandId: 'box8',
    brandName: 'BOX8',
    name: 'Paneer Makhani All-in-1 Meal',
    description: 'Creamy paneer makhani, dal makhani, 2 parathas, rice & gulab jamun.',
    regularPrice: 280,
    isVeg: true,
    rating: 4.6,
    imageUrl: 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=600',
    calories: 850,
    servesPeople: 'Serves 1',
    tag: 'Bestseller',
  ),
  FoodDish(
    id: 'd2',
    brandId: 'mojo',
    brandName: 'MOJO Pizza',
    name: 'Loaded Farmhouse 10" Pizza',
    description: '2X toppings with capsicum, grilled mushrooms, baby corn & mozzarella.',
    regularPrice: 390,
    isVeg: true,
    rating: 4.7,
    imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=600',
    calories: 1200,
    servesPeople: 'Serves 2-3',
    tag: 'Chef\'s Special',
  ),
  FoodDish(
    id: 'd3',
    brandId: 'zaza',
    brandName: 'ZAZA Biryani',
    name: 'Hyderabadi Chicken Dum Biryani',
    description: 'Long-grain saffron basmati slow-cooked in clay handi with raita.',
    regularPrice: 340,
    isVeg: false,
    rating: 4.5,
    imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=600',
    calories: 950,
    servesPeople: 'Serves 1-2',
    tag: 'Bestseller',
  ),
  FoodDish(
    id: 'd4',
    brandId: 'nh1',
    brandName: 'NH1 Bowls',
    name: 'Amritsari Chole Chawal Bowl',
    description: 'Punjabi spiced chickpeas over jeera basmati with pickled onions.',
    regularPrice: 220,
    isVeg: true,
    rating: 4.4,
    imageUrl: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=600',
    calories: 600,
    servesPeople: 'Serves 1',
  ),
  FoodDish(
    id: 'd5',
    brandId: 'leancrust',
    brandName: 'LeanCrust',
    name: 'Peri-Peri Paneer Thin Crust',
    description: 'Artisanal sourdough thin crust topped with smoky peri-peri paneer.',
    regularPrice: 360,
    isVeg: true,
    rating: 4.6,
    imageUrl: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=600',
    calories: 700,
    servesPeople: 'Serves 2',
    tag: 'Chef\'s Special',
  ),
];