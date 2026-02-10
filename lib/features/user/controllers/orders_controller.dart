import 'package:get/get.dart';
import '../models/order_model.dart';
import 'package:patta_shop/core/api/api_client.dart';

class OrdersController extends GetxController {
  var isLoading = true.obs;
  var orders = <Order>[].obs;
  var rawData = {}.obs;

  // Sayfalama için ekleyelim
  var hasMore = true.obs;
  int currentPage = 1;

  @override
  void onInit() {
    fetchOrders(); // ilk sayfa
    super.onInit();
  }

  // page parametresi ekledik
  Future<void> fetchOrders({int page = 1}) async {
    if (page == 1) {
      isLoading.value = true;
    }

    try {
      final response =
      await ApiClient.dio.get('/orders/my-orders?page=$page&limit=10');
      final List<dynamic> list = response.data['data'] as List<dynamic>;

      // sayfa 1 ise listeyi baştan at, değilse ekle
      if (page == 1) {
        orders.value = list.map((e) => Order.fromJson(e)).toList();
      } else {
        orders.addAll(list.map((e) => Order.fromJson(e)).toList());
      }

      // hasMore kontrolü
      hasMore.value = list.length == 10;
      currentPage = page;

      rawData.value = response.data;
      // print('✅ ${orders.length} orders loaded');
    } catch (e) {
      print('❌ Orders fetch error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Order? getOrderById(int id) {
    return orders.firstWhereOrNull((o) => o.id == id);
  }
}
