import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/orders_controller.dart';
import '../models/order_model.dart';
import 'package:patta_shop/core/api/api_endpoints.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final OrdersController controller = Get.put(OrdersController());
  final ScrollController _scrollController = ScrollController();
  int currentPage = 1;
  bool isMoreLoading = false;

  @override
  void initState() {
    super.initState();
    controller.fetchOrders(page: currentPage);

    // Scroll listener ile sayfalama
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100 &&
          !isMoreLoading &&
          !controller.isLoading.value &&
          controller.hasMore.value) {
        loadMore();
      }
    });
  }

  void loadMore() async {
    isMoreLoading = true;
    currentPage += 1;
    await controller.fetchOrders(page: currentPage);
    isMoreLoading = false;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  String? getImageUrl(Order order) {
    if (order.orderItems.isNotEmpty &&
        order.orderItems.first.product.images.isNotEmpty) {
      final rawUrl = order.orderItems.first.product.images.first.url;
      if (rawUrl.startsWith('http')) {
        return rawUrl;
      } else if (rawUrl.startsWith('/')) {
        return '${ApiEndpoints.baseUrl}$rawUrl';
      }
    }
    // Eğer resim yoksa null dön, placeholder'ı UI tarafında kullanacağız
    return null;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Siparişlerim')),
      body: Obx(() {
        if (controller.isLoading.value && currentPage == 1) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.orders.isEmpty) {
          return const Center(child: Text('Henüz siparişiniz yok.'));
        }

        return ListView.separated(
          controller: _scrollController,
          itemCount: controller.orders.length + (isMoreLoading ? 1 : 0),
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, index) {
            if (index == controller.orders.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            final order = controller.orders[index];
            final imageUrl = getImageUrl(order);



            return ListTile(
              leading: CircleAvatar(
                radius: 24,
                backgroundImage: imageUrl != null
                    ? NetworkImage(imageUrl)
                    : const AssetImage('assets/images/placeholder.png') as ImageProvider,
              ),
              title: Text('Sipariş #${order.orderNumber}'),
              subtitle: Text(order.status),
              trailing: Text('${order.totalAmount} ${order.currency}'),
              onTap: () => Get.toNamed('/orders/${order.id}'),
            );

          },
        );
      }),
    );
  }
}
