import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/addresses_controller.dart';
import '../models/address_model.dart';

class AddressesScreen extends StatelessWidget {
  const AddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddressesController());

    return Scaffold(
      appBar: AppBar(title: const Text('Adreslerim')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.addresses.isEmpty) {
          return const Center(child: Text('Henüz adresiniz yok.'));
        }

        return ListView.separated(
          itemCount: controller.addresses.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, index) {
            final address = controller.addresses[index];

            return ListTile(
              leading: Icon(
                address.typeIcon,
                color: address.isDefault ? Colors.green : Colors.grey,
              ),
              title: Text(address.fullAddress),
              subtitle: Text(address.typeDisplay),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!address.isDefault)
                    TextButton(
                      onPressed: () {
                        controller.setDefaultAddress(address);
                      },
                      child: const Text('Varsayılan yap'),
                    ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () {
                      // Düzenleme sayfasına git
                      Get.toNamed('/addresses/edit', arguments: address);
                    },
                  ),
                ],
              ),
              onTap: () {
                if (!address.isDefault) {
                  controller.setDefaultAddress(address);
                }
              },
            );
          },
        );
      }),
    );
  }
}
