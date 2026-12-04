import 'package:flutter/material.dart';
import 'package:kiko_client/kiko_client.dart';
import '../../main.dart'; // for client
import '../../controllers/cart_controller.dart';
import '../cart_screen.dart';

class HistoryScreen extends StatefulWidget {
  final CartController cart;
  const HistoryScreen({super.key, required this.cart});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Order> _pastOrders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    try {
      final orders = await client.order.getUserOrders(1); // mock userId = 1
      if (mounted) {
        setState(() {
          _pastOrders = orders;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _reorder(Order order) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Adding items to cart...'), duration: Duration(seconds: 1)),
    );

    try {
      final items = await client.order.getOrderItems(order.id!);

      // Fetch restaurant menu items to populate cart
      final menuItems = await client.restaurant.getMenuItems(order.restaurantId);

      for (final orderItem in items) {
        final match = menuItems.firstWhere(
          (m) => m.id == orderItem.menuItemId,
          orElse: () => MenuItem(
            restaurantId: order.restaurantId,
            category: 'Main Course',
            name: orderItem.name,
            description: '',
            calories: 300,
            servesPeople: 'Serves 1',
            originalPrice: orderItem.unitPrice,
            isVeg: true,
            customizationJson: '{}',
            imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400',
          ),
        );

        for (int i = 0; i < orderItem.quantity; i++) {
          widget.cart.addItem(match);
        }
      }

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CartScreen(cart: widget.cart)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to reorder: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Color(0xFFFF523B))),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F8),
      appBar: AppBar(
        title: const Text('Order History', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: _pastOrders.isEmpty
          ? _buildEmptyState()
          : RefreshIndicator(
              onRefresh: _loadHistory,
              color: const Color(0xFFFF523B),
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: _pastOrders.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final order = _pastOrders[index];
                  return _buildOrderCard(order);
                },
              ),
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_long, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          const Text(
            'No past orders found',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          const Text(
            'Looks like you haven\'t ordered anything yet.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(Order order) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order #${order.id}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: order.status == 'Delivered' ? const Color(0xFF16A34A).withValues(alpha: 0.1) : Colors.amber.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  order.status,
                  style: TextStyle(
                    color: order.status == 'Delivered' ? const Color(0xFF16A34A) : Colors.amber[800],
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Text(
            'Delivering to: ${order.deliveryAddress}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total: ₹${order.finalAmount.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ElevatedButton.icon(
                onPressed: () => _reorder(order),
                icon: const Icon(Icons.refresh, size: 16, color: Colors.white),
                label: const Text('Reorder', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF523B),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
