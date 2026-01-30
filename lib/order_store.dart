import 'model/order_model.dart';

class OrderStore {
  static final List<OrderModel> _orders = [];

  static List<OrderModel> get orders => _orders;

  static void addOrder(OrderModel order) {
    _orders.add(order);
  }

  static void updateOrderStatus(String orderId, String status) {
    final index = _orders.indexWhere((o) => o.orderId == orderId);
    if (index != -1) {
      _orders[index].status = status;
    }
  }
}
