class OrderItemModel {
  final String title;
  final String imageCover;
  final int count;
  final num price;

  const OrderItemModel({
    required this.title,
    required this.imageCover,
    required this.count,
    required this.price,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    final product = json['product'];
    final isMap = product is Map;
    return OrderItemModel(
      title: isMap ? product['title']?.toString() ?? '' : '',
      imageCover: isMap ? product['imageCover']?.toString() ?? '' : '',
      count: (json['count'] as num? ?? 1).toInt(),
      price: json['price'] as num? ?? 0,
    );
  }
}

class OrderModel {
  final String id;
  final DateTime? createdAt;
  final num totalOrderPrice;
  final num shippingPrice;
  final num taxPrice;
  final String paymentMethod;
  final bool isPaid;
  final bool isDelivered;
  final String details;
  final String phone;
  final String city;
  final List<OrderItemModel> items;

  const OrderModel({
    required this.id,
    required this.createdAt,
    required this.totalOrderPrice,
    required this.shippingPrice,
    required this.taxPrice,
    required this.paymentMethod,
    required this.isPaid,
    required this.isDelivered,
    required this.details,
    required this.phone,
    required this.city,
    required this.items,
  });

  num get itemsPrice => totalOrderPrice - shippingPrice - taxPrice;

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final address = json['shippingAddress'];
    final hasAddress = address is Map;
    return OrderModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
      totalOrderPrice: json['totalOrderPrice'] as num? ?? 0,
      shippingPrice: json['shippingPrice'] as num? ?? 0,
      taxPrice: json['taxPrice'] as num? ?? 0,
      paymentMethod: json['paymentMethodType']?.toString() ?? 'cash',
      isPaid: json['isPaid'] == true,
      isDelivered: json['isDelivered'] == true,
      details: hasAddress ? address['details']?.toString() ?? '' : '',
      phone: hasAddress ? address['phone']?.toString() ?? '' : '',
      city: hasAddress ? address['city']?.toString() ?? '' : '',
      items: (json['cartItems'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(OrderItemModel.fromJson)
          .toList(),
    );
  }
}
