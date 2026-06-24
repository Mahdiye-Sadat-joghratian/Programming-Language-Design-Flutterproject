class Order {
  final int id;
  final String orderNumber;
  final double totalAmount;
  final String status; // "processing", "shipped", "delivered"
  final DateTime date;

  Order({
    required this.id,
    required this.orderNumber,
    required this.totalAmount,
    required this.status,
    required this.date,
  });
}
