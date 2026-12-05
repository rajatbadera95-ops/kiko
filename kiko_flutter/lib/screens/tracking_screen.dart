import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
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

  GoogleMapController? _mapController;
  int _cancelSecondsLeft = 60;
  Timer? _cancelTimer;
  bool _isCancelled = false;

  @override
  void initState() {
    super.initState();
    _hasPaidOnline = !widget.isCOD;
    _setupFcmNotifications();
    _subscribeToTracking();
    _startCancelTimer();
  }

  void _startCancelTimer() {
    _cancelTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_cancelSecondsLeft > 0) {
        if (mounted) {
          setState(() {
            _cancelSecondsLeft--;
          });
        }
      } else {
        timer.cancel();
      }
    });
  }

  void _setupFcmNotifications() async {
    try {
      FirebaseMessaging messaging = FirebaseMessaging.instance;
      await messaging.requestPermission(alert: true, badge: true, sound: true);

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
      // Fallback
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

        if (_mapController != null && loc.lat != 0) {
          _mapController!.animateCamera(
            CameraUpdate.newLatLng(LatLng(loc.lat, loc.lng)),
          );
        }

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

  void _cancelOrder() {
    setState(() {
      _isCancelled = true;
    });
    _subscription?.cancel();
    _cancelTimer?.cancel();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Order Cancelled'),
        content: const Text('Your order has been cancelled. Any payment made will be refunded to your source account within 2-3 business days.'),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF523B)),
            onPressed: () {
              Navigator.pop(context); // Close Dialog
              Navigator.pop(context); // Go back Home
            },
            child: const Text('OK', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showCustomerSupportSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Kiko Support & Help', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.chat_bubble_outline, color: Color(0xFFFF523B)),
              title: const Text('Live Support Chat'),
              subtitle: const Text('Chat with an agent for missing items or delays'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Connecting to live support agent...')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.phone_outlined, color: Color(0xFF16A34A)),
              title: const Text('Call Restaurant'),
              subtitle: const Text('Direct hotline to kitchen manager'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _cancelTimer?.cancel();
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
                          // Ignore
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

    double riderLat = _lastLocation?.lat ?? 19.0496;
    double riderLng = _lastLocation?.lng ?? 72.8195;
    double destLat = 19.0596;
    double destLng = 72.8295;
    int eta = _lastLocation?.etaMins ?? 30;

    final LatLng riderPos = LatLng(riderLat, riderLng);
    final LatLng destPos = LatLng(destLat, destLng);
    final LatLng restPos = LatLng(19.0396, 72.8095);

    final Set<Marker> markers = {
      Marker(
        markerId: const MarkerId('restaurant'),
        position: restPos,
        infoWindow: const InfoWindow(title: 'Kitchen Hub'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
      ),
      Marker(
        markerId: const MarkerId('destination'),
        position: destPos,
        infoWindow: const InfoWindow(title: 'Delivery Address'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
      Marker(
        markerId: const MarkerId('rider'),
        position: riderPos,
        infoWindow: const InfoWindow(title: 'Delivery Rider'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
    };

    final Set<Polyline> polylines = {
      Polyline(
        polylineId: const PolylineId('rider_route'),
        points: [restPos, riderPos, destPos],
        color: const Color(0xFFFF523B),
        width: 4,
      ),
    };

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Track Order #${widget.orderId}'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Color(0xFFFF523B)),
            onPressed: _showCustomerSupportSheet,
          )
        ],
      ),
      body: Column(
        children: [
          // Interactive Google Map
          Expanded(
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(target: destPos, zoom: 13.5),
                  markers: markers,
                  polylines: polylines,
                  onMapCreated: (controller) => _mapController = controller,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                ),
                if (_cancelSecondsLeft > 0 && !_isCancelled)
                  Positioned(
                    top: 16,
                    left: 16,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.timer_outlined, color: Colors.amber),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Cancel window: ${_cancelSecondsLeft}s left',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                          ),
                          TextButton(
                            onPressed: _cancelOrder,
                            child: const Text('Cancel Order', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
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
