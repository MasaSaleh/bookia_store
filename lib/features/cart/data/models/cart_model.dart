class CartItemModel {
  final String productId;
  final String title;
  final String imageCover;
  final int count;
  final num price;

  const CartItemModel({
    required this.productId,
    required this.title,
    required this.imageCover,
    required this.count,
    required this.price,
  });

  num get total => price * count;

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    final product = json['product'];
    final isMap = product is Map;
    return CartItemModel(
      productId: isMap
          ? (product['_id'] ?? product['id']).toString()
          : product.toString(),
      title: isMap ? product['title']?.toString() ?? '' : '',
      imageCover: isMap ? product['imageCover']?.toString() ?? '' : '',
      count: (json['count'] as num? ?? 1).toInt(),
      price: json['price'] as num? ?? 0,
    );
  }
}

class CartModel {
  final String cartId;
  final int numOfCartItems;
  final num totalCartPrice;
  final List<CartItemModel> items;

  const CartModel({
    required this.cartId,
    required this.numOfCartItems,
    required this.totalCartPrice,
    required this.items,
  });

  const CartModel.empty()
      : cartId = '',
        numOfCartItems = 0,
        totalCartPrice = 0,
        items = const [];

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? {};
    return CartModel(
      cartId: (json['cartId'] ?? data['_id'] ?? '').toString(),
      numOfCartItems: (json['numOfCartItems'] as num? ?? 0).toInt(),
      totalCartPrice: data['totalCartPrice'] as num? ?? 0,
      items: (data['products'] as List? ?? [])
          .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
