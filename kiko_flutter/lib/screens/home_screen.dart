import 'package:flutter/material.dart';
import 'package:kiko_client/kiko_client.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../main.dart'; // for client
import '../controllers/cart_controller.dart';
import '../models/mock_data.dart' show kMockCategories, kMockOffers;
import 'cart_screen.dart';
import 'category_restaurants_screen.dart';
import 'hotel_detail_screen.dart';
import 'package:geolocator/geolocator.dart';

class HomeScreen extends StatefulWidget {
  final CartController cart;

  const HomeScreen({super.key, required this.cart});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  List<Restaurant> _restaurants = [];
  List<MenuItem> _allDishes = [];
  bool _isLoading = true;
  String _currentAddress = 'Detecting location...';

  List<String> _recentSearches = [];
  final Set<int> _favoriteRestaurantIds = {};

  @override
  void initState() {
    super.initState();
    _loadData();
    _loadRecentSearches();
  }

  Future<void> _loadRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _recentSearches = prefs.getStringList('recent_searches') ?? ['Pizza', 'Biryani', 'Thali'];
    });
  }

  Future<void> _saveSearchQuery(String q) async {
    if (q.trim().isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    if (!_recentSearches.contains(q)) {
      _recentSearches.insert(0, q);
      if (_recentSearches.length > 5) _recentSearches.removeLast();
      await prefs.setStringList('recent_searches', _recentSearches);
    }
  }

  Future<void> _loadData() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      double lat = 19.0596;
      double lng = 72.8295;

      if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
        Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
        lat = position.latitude;
        lng = position.longitude;
        _currentAddress = 'Lat: ${lat.toStringAsFixed(2)}, Lng: ${lng.toStringAsFixed(2)}';
      } else {
        _currentAddress = 'Bandra West, Mumbai';
      }

      final res = await client.restaurant.getNearbyRestaurants(lat, lng);
      List<MenuItem> dishes = [];
      for (var r in res) {
        final rDishes = await client.restaurant.getMenuItems(r.id!);
        dishes.addAll(rDishes);
      }

      if (mounted) {
        setState(() {
          _restaurants = res;
          _allDishes = dishes;
          _isLoading = false;
        });
      }
    } catch(e) {
      if (mounted) {
        setState(() {
          _currentAddress = 'Current GPS Location';
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF6F6F8),
        body: Center(child: CircularProgressIndicator(color: Color(0xFFFF523B))),
      );
    }

    return ListenableBuilder(
      listenable: widget.cart,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFF6F6F8),
          body: SafeArea(
            child: Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(child: _buildTopDeliveryHeader()),
                    SliverToBoxAdapter(child: _buildSearchBar()),
                    if (_searchQuery.isNotEmpty)
                      SliverToBoxAdapter(child: _buildSearchResults())
                    else ...[
                      SliverToBoxAdapter(child: _buildRecentSearchChips()),
                      SliverToBoxAdapter(child: _buildOffersSection()),
                      SliverToBoxAdapter(child: _buildCategoriesSection()),
                      SliverToBoxAdapter(child: _buildRestaurantsHeader()),
                      _buildRestaurantsList(),
                    ],
                    const SliverToBoxAdapter(child: SizedBox(height: 110)),
                  ],
                ),
                if (widget.cart.totalItems > 0) _buildFloatingCartBar(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopDeliveryHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: Color(0xFFFF523B), size: 28),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Text(
                      'Delivering to Home',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Icon(Icons.keyboard_arrow_down, size: 20),
                  ],
                ),
                Text(
                  '25–30 mins • $_currentAddress',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_outline),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: TextField(
        onChanged: (val) {
          setState(() => _searchQuery = val);
          _saveSearchQuery(val);
        },
        decoration: InputDecoration(
          hintText: 'Search dishes or restaurants...',
          prefixIcon: const Icon(Icons.search, color: Color(0xFFFF523B)),
          suffixIcon: const Icon(Icons.mic, color: Colors.grey),
          filled: true,
          fillColor: const Color(0xFFF1F1F5),
          contentPadding: const EdgeInsets.symmetric(vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildRecentSearchChips() {
    if (_recentSearches.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Recent Searches', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: _recentSearches.map((s) {
              return ActionChip(
                label: Text(s, style: const TextStyle(fontSize: 12)),
                backgroundColor: Colors.white,
                onPressed: () {
                  setState(() => _searchQuery = s);
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    final q = _searchQuery.toLowerCase();

    final hotels = _restaurants.where((b) =>
      b.name.toLowerCase().contains(q) || b.specialties.any((s) => s.toLowerCase().contains(q))
    ).toList()..sort((a, b) => b.rating.compareTo(a.rating));

    final dishes = _allDishes.where((d) =>
      d.name.toLowerCase().contains(q) || d.description.toLowerCase().contains(q)
    ).toList()..sort((a, b) {
        if (a.tag != null && b.tag == null) return -1;
        if (b.tag != null && a.tag == null) return 1;
        return 0;
      });

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (hotels.isNotEmpty) ...[
            const Text('Restaurants', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            ...hotels.map((h) => _buildRestaurantCard(h)),
          ],
          if (dishes.isNotEmpty) ...[
            const Text('Dishes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            ...dishes.map((d) => _buildDishSearchResult(d)),
          ],
          if (hotels.isEmpty && dishes.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 24),
              child: Center(child: Text('No results found.', style: TextStyle(color: Colors.grey))),
            )
        ],
      ),
    );
  }

  Widget _buildDishSearchResult(MenuItem dish) {
    final restaurant = _restaurants.firstWhere((r) => r.id == dish.restaurantId);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(dish.imageUrl, width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (_,__,___) => Container(width: 60, height: 60, color: Colors.grey[300])),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (dish.tag != null)
                  Text(dish.tag!, style: const TextStyle(color: Color(0xFFD97706), fontSize: 10, fontWeight: FontWeight.bold)),
                Text(dish.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(restaurant.name, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text('₹${dish.originalPrice.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildOffersSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 10),
          child: Text('Today\'s Top Offers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        ),
        SizedBox(
          height: 140,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: kMockOffers.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final offer = kMockOffers[index];
              return Container(
                width: 260,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(offer.imageUrl),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.4), BlendMode.darken),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(offer.title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(offer.subtitle, style: const TextStyle(color: Colors.white, fontSize: 14)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Text('What\'s on your mind?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        ),
        SizedBox(
          height: 110,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: kMockCategories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final cat = kMockCategories[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CategoryRestaurantsScreen(
                      category: cat,
                      cart: widget.cart,
                      restaurants: _restaurants,
                    ))
                  );
                },
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundImage: NetworkImage(cat.imageUrl),
                      backgroundColor: Colors.grey[200],
                    ),
                    const SizedBox(height: 8),
                    Text(cat.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRestaurantsHeader() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Text(
        'Available Restaurants Around You',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
      ),
    );
  }

  Widget _buildRestaurantsList() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final restaurant = _restaurants[index];
            return _buildRestaurantCard(restaurant);
          },
          childCount: _restaurants.length,
        ),
      ),
    );
  }

  Widget _buildRestaurantCard(Restaurant restaurant) {
    final isFav = _favoriteRestaurantIds.contains(restaurant.id);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => HotelDetailScreen(restaurant: restaurant, cart: widget.cart)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(
                children: [
                  Image.network(
                    restaurant.imageUrl,
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(height: 160, color: Colors.grey[200]),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text('${restaurant.deliveryTimeMins} MINS', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isFav) {
                            _favoriteRestaurantIds.remove(restaurant.id);
                          } else {
                            _favoriteRestaurantIds.add(restaurant.id!);
                          }
                        });
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 18,
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.red : Colors.grey,
                          size: 20,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          restaurant.name,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          restaurant.specialties.join(', '),
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16A34A),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Text(restaurant.rating.toString(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        const SizedBox(width: 2),
                        const Icon(Icons.star, color: Colors.white, size: 14),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingCartBar() {
    return Positioned(
      left: 16,
      right: 16,
      bottom: 14,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFFF523B),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF523B).withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${widget.cart.totalItems} Item${widget.cart.totalItems > 1 ? 's' : ''} • ₹${widget.cart.payableSubtotal.toInt()}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                  if (widget.cart.totalSavings > 0)
                    Text(
                      'You save ₹${widget.cart.totalSavings.toInt()} with Kiko Club!',
                      style: const TextStyle(
                        color: Color(0xFFFFF3CD),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CartScreen(cart: widget.cart)),
                );
              },
              child: const Row(
                children: [
                  Text(
                    'View Cart',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
