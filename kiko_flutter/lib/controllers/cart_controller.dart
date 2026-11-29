import 'package:flutter/material.dart';
import 'package:kiko_client/kiko_client.dart';

class CartController extends ChangeNotifier {
  final Map<int, int> _quantities = {};
  final Map<int, MenuItem> _itemsCache = {};

  bool isMember = true;

  Map<int, int> get quantities => Map.unmodifiable(_quantities);

  int getQty(int dishId) => _quantities[dishId] ?? 0;

  void addItem(MenuItem dish) {
    _itemsCache[dish.id!] = dish;
    _quantities[dish.id!] = (_quantities[dish.id!] ?? 0) + 1;
    notifyListeners();
  }

  void removeItem(MenuItem dish) {
    final current = _quantities[dish.id!] ?? 0;
    if (current <= 1) {
      _quantities.remove(dish.id!);
    } else {
      _quantities[dish.id!] = current - 1;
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
    final brandIds = <int>{};
    for (final entry in _quantities.entries) {
      final dish = _itemsCache[entry.key]!;
      brandIds.add(dish.restaurantId);
    }
    return brandIds.length;
  }

  double get regularSubtotal {
    double total = 0;
    for (final entry in _quantities.entries) {
      final dish = _itemsCache[entry.key]!;
      total += dish.originalPrice * entry.value;
    }
    return total;
  }

  double get payableSubtotal {
    double total = 0;
    for (final entry in _quantities.entries) {
      final dish = _itemsCache[entry.key]!;
      final price = isMember ? (dish.offerPrice ?? dish.originalPrice) : dish.originalPrice;
      total += price * entry.value;
    }
    return total;
  }

  double get totalSavings {
    if (!isMember || totalItems == 0) return 0;
    return (regularSubtotal - payableSubtotal) + 49;
  }

  MenuItem getItem(int id) => _itemsCache[id]!;
}
