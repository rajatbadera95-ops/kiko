import 'package:flutter/material.dart';
import 'package:kiko_client/kiko_client.dart';
import '../controllers/cart_controller.dart';
import '../main.dart'; // for client
import 'payment_screen.dart';

class CartScreen extends StatefulWidget {
  final CartController cart;

  const CartScreen({super.key, required this.cart});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _sendCutlery = false;
  final TextEditingController _chefSuggestionController = TextEditingController();

  String _deliveryMode = 'NOW';
  int _donationAmount = 0;

  final List<String> _appliedCoupons = [];
  final TextEditingController _couponController = TextEditingController();

  List<UserAddress> _savedAddresses = [];
  UserAddress? _selectedAddress;
  bool _isLoadingAddresses = true;

  double _calculatedDeliveryFee = 49.0;
  int _estimatedEtaMins = 30;

  @override
  void initState() {
    super.initState();
    _loadAddressesAndEstimates();
  }

  Future<void> _loadAddressesAndEstimates() async {
    try {
      final list = await client.address.getUserAddresses(1); // mock userId = 1
      UserAddress? selected = list.isNotEmpty ? list.firstWhere((a) => a.isDefault, orElse: () => list.first) : null;

      double fee = 49.0;
      int eta = 30;

      if (widget.cart.quantities.isNotEmpty && selected != null) {
        final restaurantId = widget.cart.getItem(widget.cart.quantities.keys.first).restaurantId;
        final estimate = await client.restaurant.calculateDeliveryEstimate(
          selected.latitude,
          selected.longitude,
          restaurantId,
        );
        fee = estimate['deliveryFee'] ?? 49.0;
        eta = (estimate['etaMins'] ?? 30.0).toInt();
      }

      if (mounted) {
        setState(() {
          _savedAddresses = list;
          _selectedAddress = selected;
          _calculatedDeliveryFee = fee;
          _estimatedEtaMins = eta;
          _isLoadingAddresses = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoadingAddresses = false);
    }
  }

  void _applyCoupon() {
    final code = _couponController.text.trim().toUpperCase();
    if (code.isEmpty) return;

    if (_appliedCoupons.contains(code)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coupon already applied!')));
      return;
    }

    if (_appliedCoupons.length >= 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maximum 2 coupons can be applied per order.'), backgroundColor: Colors.red),
      );
      return;
    }

    setState(() {
      _appliedCoupons.add(code);
      _couponController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Coupon applied successfully!')));
  }

  void _proceedToPayment(double netPayable) {
    if (widget.cart.totalItems == 0) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentScreen(
          totalAmount: netPayable,
          cart: widget.cart,
          appliedCoupons: _appliedCoupons,
          donationAmount: _donationAmount,
          cutleryRequired: _sendCutlery,
          chefSuggestion: _chefSuggestionController.text,
          deliveryMode: _deliveryMode,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.cart,
      builder: (context, _) {
        final groupedItems = <int, List<MapEntry<int, int>>>{};
        for (final entry in widget.cart.quantities.entries) {
          final dish = widget.cart.getItem(entry.key);
          groupedItems.putIfAbsent(dish.restaurantId, () => []).add(entry);
        }

        final itemTotal = widget.cart.regularSubtotal;

        double totalDiscount = (widget.cart.regularSubtotal - widget.cart.payableSubtotal);
        for (var i = 0; i < _appliedCoupons.length; i++) {
          if (i == 0) totalDiscount += 50;
          if (i == 1) totalDiscount += 20;
        }

        final deliveryFee = widget.cart.isMember ? 0.0 : _calculatedDeliveryFee;
        final packagingFee = 15.0;
        final gst = (itemTotal - totalDiscount) > 0 ? (itemTotal - totalDiscount) * 0.05 : 0.0;

        final netPayable = (itemTotal - totalDiscount) + deliveryFee + packagingFee + gst + _donationAmount;

        return Scaffold(
          backgroundColor: const Color(0xFFF6F6F8),
          appBar: AppBar(
            title: const Text('Checkout'),
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 1,
          ),
          body: widget.cart.totalItems == 0
              ? const Center(child: Text('Your cart is empty'))
              : ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildAddressSelector(),
              const SizedBox(height: 16),
              _buildDeliveryHeader(),
              const SizedBox(height: 16),
              ...groupedItems.entries.map((group) {
                return _buildBrandGroup(group.key, group.value);
              }),
              const SizedBox(height: 16),
              _buildCutleryToggle(),
              const SizedBox(height: 16),
              _buildChefSuggestion(),
              const SizedBox(height: 16),
              _buildDonationSection(),
              const SizedBox(height: 16),
              _buildCouponSection(),
              const SizedBox(height: 16),
              _buildBillDetails(itemTotal, totalDiscount, packagingFee, deliveryFee, gst, netPayable),
              const SizedBox(height: 100),
            ],
          ),
          bottomSheet: widget.cart.totalItems > 0
            ? Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2))],
                ),
                child: SafeArea(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF523B),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => _proceedToPayment(netPayable),
                    child: Text('Proceed to Pay - ₹${netPayable.toInt()}', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
              )
            : null,
        );
      },
    );
  }

  Widget _buildAddressSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.location_on, color: Color(0xFFFF523B)),
                  SizedBox(width: 8),
                  Text('Delivering To', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              if (_savedAddresses.isNotEmpty)
                DropdownButtonHideUnderline(
                  child: DropdownButton<UserAddress>(
                    value: _selectedAddress,
                    items: _savedAddresses.map((a) {
                      return DropdownMenuItem<UserAddress>(
                        value: a,
                        child: Text(a.label, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFF523B))),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedAddress = val);
                        _loadAddressesAndEstimates();
                      }
                    },
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _selectedAddress?.address ?? 'Detecting location...',
            style: const TextStyle(color: Colors.black87, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.timer_outlined, color: Colors.black87),
                  SizedBox(width: 8),
                  Text('Delivery Schedule', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              Text(
                'ETA: ~$_estimatedEtaMins Mins',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF16A34A)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: RadioListTile<String>(
                  title: const Text('Deliver Now'),
                  value: 'NOW',
                  groupValue: _deliveryMode,
                  onChanged: (v) => setState(() => _deliveryMode = v!),
                  contentPadding: EdgeInsets.zero,
                  activeColor: const Color(0xFFFF523B),
                ),
              ),
              Expanded(
                child: RadioListTile<String>(
                  title: const Text('Schedule'),
                  value: 'SCHEDULED',
                  groupValue: _deliveryMode,
                  onChanged: (v) {
                    setState(() => _deliveryMode = v!);
                  },
                  contentPadding: EdgeInsets.zero,
                  activeColor: const Color(0xFFFF523B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBrandGroup(int brandId, List<MapEntry<int, int>> items) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Items', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Divider(),
          ...items.map((entry) {
            final dish = widget.cart.getItem(entry.key);
            final price = widget.cart.isMember ? (dish.offerPrice ?? dish.originalPrice) : dish.originalPrice;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Icon(Icons.circle, size: 10, color: dish.isVeg ? const Color(0xFF16A34A) : const Color(0xFFDC2626)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(dish.name, style: const TextStyle(fontSize: 14)),
                  ),
                  Container(
                    decoration: BoxDecoration(border: Border.all(color: const Color(0xFFFF523B)), borderRadius: BorderRadius.circular(6)),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => widget.cart.removeItem(dish),
                          child: const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2), child: Icon(Icons.remove, size: 16, color: Color(0xFFFF523B))),
                        ),
                        Text('${entry.value}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        InkWell(
                          onTap: () => widget.cart.addItem(dish),
                          child: const Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2), child: Icon(Icons.add, size: 16, color: Color(0xFFFF523B))),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 60,
                    child: Text('₹${(price * entry.value).toInt()}', textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCutleryToggle() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: CheckboxListTile(
        title: const Text('Send Cutlery', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Help us reduce plastic waste if you don\'t need them.'),
        value: _sendCutlery,
        onChanged: (v) => setState(() => _sendCutlery = v ?? false),
        activeColor: const Color(0xFF16A34A),
      ),
    );
  }

  Widget _buildChefSuggestion() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: TextField(
        controller: _chefSuggestionController,
        decoration: const InputDecoration(
          hintText: 'Suggestion to Chef (e.g. Less spicy)',
          prefixIcon: Icon(Icons.edit_note),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildDonationSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Donate a Meal', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          const Text('Add a small contribution towards feeding the hungry.', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 12),
          Row(
            children: [5, 10, 20].map((amount) {
              final isSelected = _donationAmount == amount;
              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text('₹$amount'),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() => _donationAmount = selected ? amount : 0);
                  },
                  selectedColor: const Color(0xFFFF523B).withValues(alpha: 0.2),
                  labelStyle: TextStyle(color: isSelected ? const Color(0xFFFF523B) : Colors.black),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Apply Coupon Code (Max 2)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _couponController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(
                    hintText: 'Enter code',
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _applyCoupon,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Apply'),
              ),
            ],
          ),
          if (_appliedCoupons.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: _appliedCoupons.map((c) => Chip(
                label: Text(c, style: const TextStyle(fontWeight: FontWeight.bold)),
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () => setState(() => _appliedCoupons.remove(c)),
                backgroundColor: const Color(0xFF16A34A).withValues(alpha: 0.1),
                side: const BorderSide(color: Color(0xFF16A34A)),
              )).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBillDetails(double itemTotal, double totalDiscount, double packaging, double delivery, double gst, double netPayable) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Bill Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Divider(),
          _billRow('Item Total', '₹${itemTotal.toInt()}'),
          if (totalDiscount > 0)
            _billRow('Total Discount', '- ₹${totalDiscount.toInt()}', color: const Color(0xFF16A34A)),
          _billRow('Packaging Charges', '₹${packaging.toInt()}'),
          _billRow('Live Distance Delivery Fee', delivery == 0 ? 'FREE (Club)' : '₹${delivery.toInt()}', color: delivery == 0 ? const Color(0xFF16A34A) : null),
          _billRow('Taxes (GST 5%)', '₹${gst.toInt()}'),
          if (_donationAmount > 0)
            _billRow('Donation', '₹$_donationAmount'),
          const Divider(),
          _billRow('To Pay', '₹${netPayable.toInt()}', isBold: true),
        ],
      ),
    );
  }

  Widget _billRow(String title, String value, {Color? color, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.w500, fontSize: isBold ? 16 : 14)),
          Text(value, style: TextStyle(color: color ?? Colors.black, fontWeight: isBold ? FontWeight.bold : FontWeight.w500, fontSize: isBold ? 16 : 14)),
        ],
      ),
    );
  }
}
