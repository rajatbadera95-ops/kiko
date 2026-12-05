import 'package:flutter/material.dart';
import 'package:kiko_client/kiko_client.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../controllers/cart_controller.dart';
import '../main.dart'; // for client
import 'tracking_screen.dart';

class PaymentScreen extends StatefulWidget {
  final double totalAmount;
  final CartController cart;
  final List<String> appliedCoupons;
  final int donationAmount;
  final bool cutleryRequired;
  final String chefSuggestion;
  final String deliveryMode;

  const PaymentScreen({
    super.key,
    required this.totalAmount,
    required this.cart,
    required this.appliedCoupons,
    required this.donationAmount,
    required this.cutleryRequired,
    required this.chefSuggestion,
    required this.deliveryMode,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedPayment = 'UPI';
  bool _isProcessing = false;
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    // Razorpay Success
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Payment Successful: ${response.paymentId}')),
    );
    await _createOrderAndNavigate(isPaid: true, txnId: response.paymentId);
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    setState(() => _isProcessing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Payment Failed: ${response.message}')),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('External Wallet: ${response.walletName}')),
    );
  }

  void _startRazorpayPayment() {
    var options = {
      'key': 'rzp_test_U8LB2E4KehxPQt', // Test API Key
      'amount': (widget.totalAmount * 100).toInt(), // in paise
      'name': 'Kiko Food Delivery',
      'description': 'Food Order Checkout',
      'prefill': {
        'contact': '9876543210',
        'email': 'customer@kiko.com'
      },
      'external': {
        'wallets': ['paytm']
      }
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      setState(() => _isProcessing = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error launching payment: $e')));
    }
  }

  Future<void> _confirmPayment() async {
    setState(() {
      _isProcessing = true;
    });

    if (_selectedPayment == 'COD') {
      await _createOrderAndNavigate(isPaid: false);
    } else {
      // Trigger Razorpay SDK Sheet for Online / UPI / Card Payments
      _startRazorpayPayment();
    }
  }

  Future<void> _createOrderAndNavigate({required bool isPaid, String? txnId}) async {
    try {
      int restaurantId = 0;
      if (widget.cart.quantities.isNotEmpty) {
        restaurantId = widget.cart.getItem(widget.cart.quantities.keys.first).restaurantId;
      }

      final order = Order(
        userId: 1, // Mock user ID
        restaurantId: restaurantId,
        deliveryAddress: 'Home Address',
        destLat: 19.05,
        destLng: 72.82,
        cutleryRequired: widget.cutleryRequired,
        chefSuggestion: widget.chefSuggestion,
        donationAmount: widget.donationAmount.toDouble(),
        appliedCoupons: widget.appliedCoupons,
        deliveryMode: widget.deliveryMode,
        paymentMethod: _selectedPayment,
        paymentTxnId: txnId,
        isPaid: isPaid,
        itemTotal: widget.cart.regularSubtotal,
        discountTotal: widget.cart.regularSubtotal - widget.cart.payableSubtotal,
        taxAndFees: 0.0,
        finalAmount: widget.totalAmount,
      );

      final List<OrderItem> orderItems = [];
      for (final entry in widget.cart.quantities.entries) {
        final dish = widget.cart.getItem(entry.key);
        orderItems.add(OrderItem(
          orderId: 0,
          menuItemId: dish.id!,
          name: dish.name,
          customizations: dish.customizationJson,
          quantity: entry.value,
          unitPrice: widget.cart.isMember ? (dish.offerPrice ?? dish.originalPrice) : dish.originalPrice,
        ));
      }

      final placedOrder = await client.order.placeOrder(order, orderItems);

      widget.cart.clear();

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => TrackingScreen(
              orderId: placedOrder.id!,
              isCOD: placedOrder.paymentMethod == 'COD',
              totalAmount: placedOrder.finalAmount,
            ),
          ),
        );
      }
    } catch(e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error placing order: $e')));
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final paymentMethods = ['UPI', 'Wallets', 'Credit/Debit Cards', 'Net Banking', 'COD'];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F8),
      appBar: AppBar(
        title: const Text('Payment Options'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: _isProcessing
          ? const Center(child: CircularProgressIndicator(color: Color(0xFFFF523B)))
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Amount to Pay', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                Text('₹${widget.totalAmount.toInt()}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Select Payment Method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: paymentMethods.map((method) {
                return RadioListTile<String>(
                  title: Text(method, style: const TextStyle(fontWeight: FontWeight.w500)),
                  value: method,
                  groupValue: _selectedPayment,
                  onChanged: (v) => setState(() => _selectedPayment = v!),
                  activeColor: const Color(0xFFFF523B),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF523B),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: _confirmPayment,
            child: Text(
              _selectedPayment == 'COD' ? 'Place Order (Pay on Delivery)' : 'Pay ₹${widget.totalAmount.toInt()} securely via Razorpay',
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
