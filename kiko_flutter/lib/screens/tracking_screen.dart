import 'package:flutter/material.dart';
import 'package:kiko_client/kiko_client.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../main.dart'; // for client
import 'dart:async';

class TrackingScreen extends StatefulWidget {
  final int orderId;
  final bool isCOD;
  final double totalAmount;

  const TrackingScreen({
    super.key,
    required this.orderId,
    required this.isCOD,
    required this.totalAmount,
  });

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  bool _hasPaidOnline = false;
  RiderLocation? _lastLocation;
  StreamSubscription<RiderLocation>? _subscription;
  String? _lastStatus;

  @override
  void initState() {
    super.initState();
    _hasPaidOnline = !widget.isCOD;
    _setupFcmNotifications();
    _subscribeToTracking();
  }

  void _setupFcmNotifications() async {
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;
      await messaging.requestPermission(alert: true, badge: true, sound: true);

      // Listen for incoming FCM push notifications in foreground
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        if (mounted && message.notification != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.notifications_active, color: Colors.white),
                  const SizedBox(width: 8),
                  Expanded(child: Text('${message.notification!.title}: ${message.notification!.body}')),
                ],
              ),
              backgroundColor: const Color(0xFFFF523B),
              duration: const Duration(seconds: 4),
            ),
          );
        }
      });
    } catch (e) {
      // Firebase messaging fallback
    }
  }

  void _subscribeToTracking() {
    final stream = client.tracking.trackOrder(widget.orderId);
    _subscription = stream.listen((loc) {
      if (mounted) {
        if (_lastStatus != loc.status) {
          _lastStatus = loc.status;
          _showInAppStatusNotification(loc.status);
        }

        setState(() {
          _lastLocation = loc;
        });

        if (loc.status == 'Delivered') {
          _showRatingBottomSheet();
        }
      }
    });
  }

  void _showInAppStatusNotification(String status) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Order Status Update: $status'),
        backgroundColor: const Color(0xFF16A34A),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _payOnline() async {
    try {
      await client.order.updatePaymentStatus(widget.orderId, true, 'UPI_ONLINE');
      setState(() {
        _hasPaidOnline = true;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment Successful!')));
      }
    } catch(e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Payment failed: $e')));
      }
    }
  }

  void _showRatingBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        int rating = 5;
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Order Delivered!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  const Text('How was your food?'),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < rating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 40,
                        ),
                        onPressed: () {
                          setSheetState(() {
                            rating = index + 1;
                          });
                        },
                      );
                    }),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF523B),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () async {
                        try {
                          await client.order.submitRating(widget.orderId, rating);
                        } catch(e) {
                          // Ignore rating error
                        }
                        if (!context.mounted) return;
                        Navigator.pop(context); // Close sheet
                        Navigator.pop(context); // Go back to Home
                      },
                      child: const Text('Submit Rating', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    int currentStep = 0;
    if (_lastLocation != null) {
      if (_lastLocation!.status == 'Kitchen Preparing') currentStep = 1;
      else if (_lastLocation!.status == 'Rider Out for Delivery') currentStep = 2;
      else if (_lastLocation!.status == 'Delivered') currentStep = 3;
    }

    double progress = _lastLocation?.progress ?? 0.0;
    int eta = _lastLocation?.etaMins ?? 30;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Track Order #${widget.orderId}'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Dotted-Line Route Map Visualization
          Expanded(
            child: Container(
              color: Colors.grey[200],
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    top: 40,
                    child: Icon(Icons.store, size: 40, color: Colors.grey[700]),
                  ),
                  Positioned(
                    top: 90,
                    bottom: 90,
                    child: Column(
                      children: List.generate(
                        20,
                        (index) => Expanded(
                          child: Container(
                            width: 3,
                            color: index % 2 == 0 ? const Color(0xFFFF523B) : Colors.transparent,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 40,
                    child: Icon(Icons.home, size: 40, color: Colors.grey[700]),
                  ),
                  Positioned(
                    top: 90.0 + (progress * 250.0),
                    child: const CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.delivery_dining, color: Color(0xFFFF523B)),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Tracking Panel
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -4)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('ETA', style: TextStyle(fontSize: 16, color: Colors.grey)),
                    Text(
                      '$eta mins',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFFF523B))
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildStepper(currentStep),
                const Divider(height: 32),

                if (currentStep >= 2) ...[
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundImage: NetworkImage('https://images.unsplash.com/photo-1599566150163-29194dcaad36?w=100'),
                        radius: 24,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Rajat Kumar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            Text('MH 02 AB 1234 • 4.8 ★', style: TextStyle(color: Colors.grey, fontSize: 13)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.call, color: Color(0xFF16A34A)),
                        onPressed: () {},
                        style: IconButton.styleFrom(backgroundColor: const Color(0xFF16A34A).withValues(alpha: 0.1)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total: ₹${widget.totalAmount.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    if (_hasPaidOnline)
                      const Text('PAID ONLINE ✓', style: TextStyle(color: Color(0xFF16A34A), fontWeight: FontWeight.bold))
                    else
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF16A34A),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: _payOnline,
                        child: const Text('Pay Online Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepper(int currentStep) {
    final steps = [
      'Order Confirmed',
      'Kitchen Preparing',
      'Rider Out for Delivery',
      'Delivered'
    ];

    return Column(
      children: List.generate(steps.length, (index) {
        final isActive = index <= currentStep;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: isActive ? const Color(0xFF16A34A) : Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                  child: isActive ? const Icon(Icons.check, size: 12, color: Colors.white) : null,
                ),
                if (index < steps.length - 1)
                  Container(
                    width: 2,
                    height: 24,
                    color: isActive ? const Color(0xFF16A34A) : Colors.grey[300],
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Text(
              steps[index],
              style: TextStyle(
                fontSize: 14,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                color: isActive ? Colors.black : Colors.grey,
              ),
            ),
          ],
        );
      }),
    );
  }
}
