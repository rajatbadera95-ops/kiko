import 'package:serverpod/serverpod.dart' hide Order;
import '../generated/protocol.dart';
import 'dart:async';

class TrackingEndpoint extends Endpoint {
  
  Stream<RiderLocation> trackOrder(Session session, int orderId) async* {
    var order = await Order.db.findById(session, orderId);
    if (order == null) throw Exception('Order not found');

    double startLat = order.destLat - 0.01;
    double startLng = order.destLng - 0.01;
    
    double endLat = order.destLat;
    double endLng = order.destLng;
    
    int steps = 10;
    
    for (int i = 0; i <= steps; i++) {
      double progress = i / steps;
      double currentLat = startLat + (endLat - startLat) * progress;
      double currentLng = startLng + (endLng - startLng) * progress;
      
      String status = 'Rider Out for Delivery';
      if (i == 0) status = 'Order Confirmed';
      else if (i <= 2) status = 'Kitchen Preparing';
      else if (i == steps) status = 'Delivered';
      
      yield RiderLocation(
        orderId: orderId,
        lat: currentLat,
        lng: currentLng,
        progress: progress,
        status: status,
        etaMins: 25 - (i * 2),
      );
      
      await Future.delayed(const Duration(seconds: 3));
    }
  }
}
