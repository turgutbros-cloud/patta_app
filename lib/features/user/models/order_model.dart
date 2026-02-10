class Order {
  final int id;
  final String orderNumber;
  final String status;
  final String totalAmount;
  final String currency;
  final List<OrderItem> orderItems;
  final ShippingAddress shippingAddress;
  final BillingAddress billingAddress;
  final List<Payment> payments;

  Order({
    required this.id,
    required this.orderNumber,
    required this.status,
    required this.totalAmount,
    required this.currency,
    required this.orderItems,
    required this.shippingAddress,
    required this.billingAddress,
    required this.payments,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      orderNumber: json['orderNumber'],
      status: json['status'],
      totalAmount: json['totalAmount'],
      currency: json['currency'],
      orderItems: (json['orderItems'] as List)
          .map((e) => OrderItem.fromJson(e))
          .toList(),
      shippingAddress: ShippingAddress.fromJson(json['shippingAddress']),
      billingAddress: BillingAddress.fromJson(json['billingAddress']),
      payments:
      (json['payments'] as List).map((e) => Payment.fromJson(e)).toList(),
    );
  }
}

class OrderItem {
  final int id;
  final int quantity;
  final Product product;
  final String price;

  OrderItem({
    required this.id,
    required this.quantity,
    required this.product,
    required this.price,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      quantity: json['quantity'],
      price: json['price'],
      product: Product.fromJson(json['product']),
    );
  }
}

class Product {
  final int id;
  final String title;
  final String price;
  final List<ProductImage> images;

  Product({required this.id, required this.title, required this.price, required this.images});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      images: (json['images'] as List)
          .map((e) => ProductImage.fromJson(e))
          .toList(),
    );
  }
}

class ProductImage {
  final String url;
  ProductImage({required this.url});
  factory ProductImage.fromJson(Map<String, dynamic> json) => ProductImage(url: json['url']);
}

class ShippingAddress {
  final String fullName;
  final String address1;
  final String city;
  final String state;
  final String country;
  final String phone;

  ShippingAddress({
    required this.fullName,
    required this.address1,
    required this.city,
    required this.state,
    required this.country,
    required this.phone,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) {
    return ShippingAddress(
      fullName: json['fullName'],
      address1: json['address1'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
      phone: json['phone'],
    );
  }
}

class BillingAddress extends ShippingAddress {
  BillingAddress.fromJson(Map<String, dynamic> json)
      : super(
    fullName: json['fullName'],
    address1: json['address1'],
    city: json['city'],
    state: json['state'],
    country: json['country'],
    phone: json['phone'],
  );
}

class Payment {
  final String method;
  final String amount;
  final String status;

  Payment({required this.method, required this.amount, required this.status});

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      method: json['method'] ?? '',
      amount: json['amount'] ?? '',
      status: json['status'] ?? '',
    );
  }
}
