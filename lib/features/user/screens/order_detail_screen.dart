import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/orders_controller.dart';
import '../models/order_model.dart';

class OrderDetailScreen extends StatelessWidget {
  final int orderId;

  const OrderDetailScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OrdersController>();
    final order = controller.getOrderById(orderId);
    if (order == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(title: Text('Sipariş #${order.orderNumber}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Durum: ${order.status}', style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Toplam: ${order.totalAmount} ${order.currency}'),
            const SizedBox(height: 16),

            const Text('Ürünler', style: TextStyle(fontWeight: FontWeight.bold)),
            ...order.orderItems.map((item) => ListTile(
              title: Text(item.product.title),
              subtitle: Text('Adet: ${item.quantity}'),
              trailing: Text(item.price),
              leading: item.product.images.isNotEmpty
                  ? Image.network(item.product.images[0].url, width: 40, height: 40)
                  : const Icon(Icons.shopping_bag_outlined),
            )),

            const SizedBox(height: 16),
            const Text('Teslimat Adresi', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('${order.shippingAddress.fullName}\n${order.shippingAddress.address1}, ${order.shippingAddress.city}, ${order.shippingAddress.state}, ${order.shippingAddress.country}\nTel: ${order.shippingAddress.phone}'),

            const SizedBox(height: 16),
            const Text('Fatura Adresi', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('${order.billingAddress.fullName}\n${order.billingAddress.address1}, ${order.billingAddress.city}, ${order.billingAddress.state}, ${order.billingAddress.country}\nTel: ${order.billingAddress.phone}'),

            const SizedBox(height: 16),
            const Text('Ödemeler', style: TextStyle(fontWeight: FontWeight.bold)),
            ...order.payments.map((p) => ListTile(
              title: Text(p.method),
              trailing: Text('${p.amount} (${p.status})'),
            )),
          ],
        ),
      ),
    );
  }
}
