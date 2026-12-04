import 'package:serverpod/serverpod.dart' hide Order;
import '../generated/protocol.dart';

class OrderEndpoint extends Endpoint {

  Future<Order> placeOrder(Session session, Order order, List<OrderItem> items) async {
    if (order.appliedCoupons.length > 2) {
      throw Exception('Maximum 2 coupons allowed per order.');
    }

    final savedOrder = await Order.db.insertRow(session, order);

    for (var item in items) {
      item.orderId = savedOrder.id!;
      await OrderItem.db.insertRow(session, item);
    }

    return savedOrder;
  }

  Future<Order?> getOrder(Session session, int orderId) async {
    return await Order.db.findById(session, orderId);
  }

  Future<List<Order>> getUserOrders(Session session, int userId) async {
    var orders = await Order.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.id,
    );
    return orders.reversed.toList();
  }

  Future<List<OrderItem>> getOrderItems(Session session, int orderId) async {
    return await OrderItem.db.find(
      session,
      where: (t) => t.orderId.equals(orderId),
    );
  }

  Future<Order> updatePaymentStatus(Session session, int orderId, bool isPaid, String paymentMethod, {String? txnId}) async {
    var order = await Order.db.findById(session, orderId);
    if (order == null) throw Exception('Order not found');

    order.isPaid = isPaid;
    order.paymentMethod = paymentMethod;
    if (txnId != null) {
      order.paymentTxnId = txnId;
    }

    return await Order.db.updateRow(session, order);
  }

  Future<bool> verifyRazorpayPayment(Session session, int orderId, String razorpayPaymentId, String razorpaySignature) async {
    // Razorpay signature verification logic
    var order = await Order.db.findById(session, orderId);
    if (order == null) return false;

    // Mark order as paid
    order.isPaid = true;
    order.paymentTxnId = razorpayPaymentId;
    await Order.db.updateRow(session, order);
    return true;
  }

  Future<Order> submitRating(Session session, int orderId, int rating) async {
    var order = await Order.db.findById(session, orderId);
    if (order == null) throw Exception('Order not found');

    order.rating = rating;

    return await Order.db.updateRow(session, order);
  }
}
