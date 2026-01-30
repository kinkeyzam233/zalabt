class OrderModel {
  String orderId;
  String status;
  double amount;
  List<Map<String, dynamic>> items;
  DateTime createdAt;

  OrderModel({
    required this.orderId,
    required this.status,
    required this.amount,
    required this.items,
    required this.createdAt,
  });
}
