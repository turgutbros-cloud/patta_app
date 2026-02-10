import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/address_model.dart';
import '../../user/controllers/addresses_controller.dart';

class AddressEditScreen extends StatefulWidget {
  final AddressModel address;

  const AddressEditScreen({super.key, required this.address});

  @override
  State<AddressEditScreen> createState() => _AddressEditScreenState();
}

class _AddressEditScreenState extends State<AddressEditScreen> {
  late TextEditingController streetController;
  late TextEditingController cityController;
  late TextEditingController stateController;
  late TextEditingController countryController;
  late TextEditingController postalCodeController;
  late AddressType selectedType;
  late bool isDefault;

  final AddressesController addressesController = Get.find();

  @override
  void initState() {
    super.initState();
    streetController = TextEditingController(text: widget.address.street);
    cityController = TextEditingController(text: widget.address.city);
    stateController = TextEditingController(text: widget.address.state ?? '');
    countryController = TextEditingController(text: widget.address.country);
    postalCodeController = TextEditingController(text: widget.address.postalCode);
    selectedType = widget.address.type;
    isDefault = widget.address.isDefault;
  }

  @override
  void dispose() {
    streetController.dispose();
    cityController.dispose();
    stateController.dispose();
    countryController.dispose();
    postalCodeController.dispose();
    super.dispose();
  }

  void saveAddress() async {
    final updatedAddress = widget.address.copyWith(
      street: streetController.text,
      city: cityController.text,
      state: stateController.text.isEmpty ? null : stateController.text,
      country: countryController.text,
      postalCode: postalCodeController.text,
      type: selectedType,
      isDefault: isDefault,
    );

    try {
      await addressesController.updateAddress(updatedAddress);
      Get.back();
      Get.snackbar('Başarılı', 'Adres güncellendi');
    } catch (e) {
      Get.snackbar('Hata', 'Adres güncellenemedi: $e');
    }
  }

  Widget buildTextField(String label, TextEditingController controller, {TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adres Düzenle')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            buildTextField('Sokak / Mahalle', streetController),
            buildTextField('Şehir', cityController),
            buildTextField('Eyalet / İlçe', stateController),
            buildTextField('Ülke', countryController),
            buildTextField('Posta Kodu', postalCodeController, keyboardType: TextInputType.number),
            const SizedBox(height: 12),
            DropdownButtonFormField<AddressType>(
              value: selectedType,
              decoration: const InputDecoration(
                labelText: 'Adres Tipi',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
              items: AddressType.values.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type.toString().split('.').last),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) setState(() => selectedType = val);
              },
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              value: isDefault,
              title: const Text('Varsayılan Adres Olarak Ayarla'),
              onChanged: (val) {
                if (val != null) setState(() => isDefault = val);
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveAddress,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text('Kaydet', style: TextStyle(fontSize: 16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
