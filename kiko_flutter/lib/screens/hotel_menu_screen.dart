import 'package:flutter/material.dart';
import 'package:kiko_client/kiko_client.dart';
import '../controllers/cart_controller.dart';
import '../main.dart'; // for client
import 'cart_screen.dart';

class HotelMenuScreen extends StatefulWidget {
  final Restaurant restaurant;
  final CartController cart;

  const HotelMenuScreen({super.key, required this.restaurant, required this.cart});

  @override
  State<HotelMenuScreen> createState() => _HotelMenuScreenState();
}

class _HotelMenuScreenState extends State<HotelMenuScreen> {
  bool _vegOnly = false;
  String _selectedSort = 'Recommended';
  List<MenuItem> _allDishes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMenu();
  }

  Future<void> _loadMenu() async {
    try {
      final dishes = await client.restaurant.getMenuItems(widget.restaurant.id!);
      if (mounted) {
        setState(() {
          _allDishes = dishes;
          _isLoading = false;
        });
      }
    } catch(e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  List<MenuItem> get _filteredDishes {
    var list = _allDishes.toList();
    if (_vegOnly) {
      list = list.where((d) => d.isVeg).toList();
    }
    if (_selectedSort == 'Under ₹200') {
      list = list.where((d) => d.originalPrice < 200).toList();
    } else if (_selectedSort == '₹200-₹400') {
      list = list.where((d) => d.originalPrice >= 200 && d.originalPrice <= 400).toList();
    } else if (_selectedSort == 'Price: Low to High') {
      list.sort((a, b) => a.originalPrice.compareTo(b.originalPrice));
    }
    return list;
  }

  void _showCustomizationSheet(MenuItem dish) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.6,
              maxChildSize: 0.9,
              minChildSize: 0.4,
              builder: (context, scrollController) {
                return Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 12, bottom: 16),
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Customize ${dish.name}',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    Expanded(
                      child: ListView(
                        controller: scrollController,
                        padding: const EdgeInsets.all(24),
                        children: [
                          const Text('Select Size & Base (Choose 1)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 12),
                          RadioListTile<int>(
                            value: 1,
                            groupValue: 1,
                            onChanged: (v) {},
                            title: const Text('Regular'),
                            activeColor: const Color(0xFFFF523B),
                            contentPadding: EdgeInsets.zero,
                          ),
                          RadioListTile<int>(
                            value: 2,
                            groupValue: 1,
                            onChanged: (v) {},
                            title: const Text('Large (+₹90)'),
                            activeColor: const Color(0xFFFF523B),
                            contentPadding: EdgeInsets.zero,
                          ),
                          const Divider(),
                          const SizedBox(height: 16),
                          const Text('Add-ons & Extras', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 12),
                          CheckboxListTile(
                            value: false,
                            onChanged: (v) {},
                            title: const Text('Extra Cheese (+₹30)'),
                            activeColor: const Color(0xFFFF523B),
                            contentPadding: EdgeInsets.zero,
                          ),
                          CheckboxListTile(
                            value: true,
                            onChanged: (v) {},
                            title: const Text('Spicy Dip (+₹15)'),
                            activeColor: const Color(0xFFFF523B),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF523B),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            minimumSize: const Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () {
                            widget.cart.addItem(dish);
                            Navigator.pop(context); // Close sheet
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${dish.name} added to cart!'), duration: const Duration(seconds: 1)),
                            );
                          },
                          child: Text('Add Item - ₹${dish.originalPrice.toInt()}', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.restaurant.name)),
        body: const Center(child: CircularProgressIndicator(color: Color(0xFFFF523B))),
      );
    }

    final dishes = _filteredDishes;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F8),
      appBar: AppBar(
        title: Text(widget.restaurant.name),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          )
        ],
      ),
      body: ListenableBuilder(
        listenable: widget.cart,
        builder: (context, _) {
          return Stack(
            children: [
              Column(
                children: [
                  _buildFilters(),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                      itemCount: dishes.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        return _buildDishCard(dishes[index]);
                      },
                    ),
                  ),
                ],
              ),
              if (widget.cart.totalItems > 0) _buildFloatingCartBar(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          FilterChip(
            label: const Text('Veg'),
            selected: _vegOnly,
            onSelected: (v) => setState(() => _vegOnly = v),
            selectedColor: const Color(0xFF16A34A),
            checkmarkColor: Colors.white,
            labelStyle: TextStyle(
              color: _vegOnly ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedSort,
                isExpanded: true,
                icon: const Icon(Icons.sort),
                items: ['Recommended', 'Under ₹200', '₹200-₹400', 'Price: Low to High']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s, style: const TextStyle(fontSize: 14))))
                    .toList(),
                onChanged: (v) => setState(() => _selectedSort = v!),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDishCard(MenuItem dish) {
    final qty = widget.cart.getQty(dish.id!);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.circle, size: 12, color: dish.isVeg ? const Color(0xFF16A34A) : const Color(0xFFDC2626)),
                    if (dish.tag != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFFD97706).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                        child: Text(dish.tag!, style: const TextStyle(color: Color(0xFFD97706), fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                Text(dish.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('₹${dish.originalPrice.toInt()}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text(
                  '${dish.calories} kcal • ${dish.servesPeople}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Text(dish.description, style: const TextStyle(color: Colors.black54, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  dish.imageUrl, width: 100, height: 100, fit: BoxFit.cover,
                  errorBuilder: (_,__,___) => Container(width: 100, height: 100, color: Colors.grey[200]),
                ),
              ),
              const SizedBox(height: -16), // overlap add button
              qty == 0
                  ? ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFFFF523B),
                        elevation: 4,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => _showCustomizationSheet(dish),
                      child: const Text('ADD', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                    )
                  : Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF523B),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove, color: Colors.white, size: 20),
                            onPressed: () => widget.cart.removeItem(dish),
                            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                            padding: EdgeInsets.zero,
                          ),
                          Text('$qty', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          IconButton(
                            icon: const Icon(Icons.add, color: Colors.white, size: 20),
                            onPressed: () => _showCustomizationSheet(dish),
                            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                    ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingCartBar() {
    return Positioned(
      left: 16, right: 16, bottom: 20,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFFF523B),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: const Color(0xFFFF523B).withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 6)),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                '${widget.cart.totalItems} Item${widget.cart.totalItems > 1 ? 's' : ''} • ₹${widget.cart.payableSubtotal.toInt()}',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen(cart: widget.cart)));
              },
              child: const Row(
                children: [
                  Text('View Cart', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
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
