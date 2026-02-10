import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/api/api_client.dart';
import '../models/address_model.dart';

class AddressesController extends GetxController {
  var addresses = <AddressModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAddresses();
  }

  /// Adresleri çek
  Future<void> fetchAddresses() async {
    try {
      isLoading.value = true;
      print('🌐 Fetching addresses from: ${ApiEndpoints.getAddresses}');
      final response = await ApiClient.dio.get(ApiEndpoints.getAddresses);
      final data = response.data as List<dynamic>;
      addresses.value =
          data.map((e) => AddressModel.fromJson(e)).toList();
      print('✅ Fetched ${addresses.length} addresses');
    } catch (e) {
      print('❌ Fetch addresses error: $e');
      Get.snackbar('Hata', 'Adresler yüklenemedi');
    } finally {
      isLoading.value = false;
    }
  }

  /// Bir adresi varsayılan olarak ayarla
  Future<void> setDefaultAddress(AddressModel address) async {
    try {
      final updated = address.copyWith(isDefault: true);

      // PATCH isteği gönderiyoruz (PUT değil!)
      await ApiClient.dio.patch(
        ApiEndpoints.updateAddress(address.id),
        data: updated.toJson(),
      );

      // Tüm adreslerin isDefault değerini güncelle
      addresses.value = addresses.map((a) {
        if (a.id == address.id) {
          return a.copyWith(isDefault: true);
        } else {
          return a.copyWith(isDefault: false);
        }
      }).toList();

      Get.snackbar('Başarılı', 'Varsayılan adres ayarlandı');
    } catch (e) {
      print('❌ Set default address error: $e');
      Get.snackbar('Hata', 'Varsayılan adres ayarlanamadı');
    }
  }

  /// Adresi güncelle (edit ekranından çağrılacak)
  Future<void> updateAddress(AddressModel address) async {
    try {
      await ApiClient.dio.patch(
        ApiEndpoints.updateAddress(address.id),
        data: address.toJson(),
      );

      // Listeyi güncelle
      addresses.value = addresses.map((a) {
        if (a.id == address.id) return address;
        return a;
      }).toList();

      Get.snackbar('Başarılı', 'Adres güncellendi');
    } catch (e) {
      print('❌ Update address error: $e');
      Get.snackbar('Hata', 'Adres güncellenemedi');
    }
  }
}
