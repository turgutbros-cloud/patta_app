import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:patta_shop/features/products/models/product_model.dart';
import 'package:patta_shop/features/products/models/variant_model.dart';
import 'package:flutter/foundation.dart';

class VariantSelector extends StatelessWidget {
  final ProductModel product;
  final VariantModel? selectedVariant;
  final Function(VariantModel) onVariantSelected;

  const VariantSelector({
    super.key,
    required this.product,
    required this.selectedVariant,
    required this.onVariantSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (product.variants.isEmpty) return const SizedBox.shrink();

    // 1️⃣ Tüm benzersiz option'ları topla
    final Map<String, List<VariantOptionValue>> allOptions = {};

    for (final variant in product.variants) {
      for (final attr in variant.attributes) {
        if (attr.option == null || attr.optionValue == null) continue;

        final optionName = attr.option!.name;
        final optionValue = attr.optionValue!;

        if (!allOptions.containsKey(optionName)) {
          allOptions[optionName] = [];
        }

        final exists = allOptions[optionName]!.any((v) => v.id == optionValue.id);
        if (!exists) {
          allOptions[optionName]!.add(optionValue);
        }
      }
    }

    // DEBUG: Tüm option'ları logla
    print('📊 All options found:');
    allOptions.forEach((key, values) {
      print('  $key: ${values.map((v) => '${v.value} (${v.id})').join(', ')}');
    });

    // 2️⃣ Mevcut seçimleri al
    final currentSelections = <String, VariantOptionValue>{};
    if (selectedVariant != null) {
      print('🎯 Selected variant: ${selectedVariant!.id} - ${selectedVariant!.sku}');
      print('🎯 Selected variant attributes:');
      for (final attr in selectedVariant!.attributes) {
        print('  - ${attr.option?.name}: ${attr.optionValue?.value}');
        if (attr.option != null && attr.optionValue != null) {
          currentSelections[attr.option!.name] = attr.optionValue!;
        }
      }
    }

    // DEBUG: Current selections
    print('📌 Current selections: $currentSelections');

    return Column(
      children: allOptions.entries.map((entry) {
        final optionName = entry.key;
        final allOptionValues = entry.value;
        final isColorOption = optionName.toLowerCase() == 'color';

        // 3️⃣ DİNAMİK FİLTRELEME: Mevcut seçimlere göre uygun değerleri göster
        List<VariantOptionValue> availableOptions = _getAvailableOptionsForOption(
            optionName,
            currentSelections,
            allOptionValues,
            isColorOption
        );

        // DEBUG: Her option için available options
        print('🔍 $optionName - Available options: ${availableOptions.map((v) => v.value).join(', ')}');

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Option başlığı
              Text(
                optionName.toUpperCase(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),

              // Option değerleri
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: availableOptions.map((optionValue) {
                  // Bu option değerinin seçili olup olmadığını kontrol et
                  bool isSelected = currentSelections[optionName]?.id == optionValue.id;

                  // Bu option'un kullanılabilir olup olmadığını kontrol et
                  bool isAvailable = _isOptionAvailable(
                      optionName,
                      optionValue,
                      currentSelections,
                      isColorOption
                  );

                  // DEBUG: Her option değeri için
                  print('   - ${optionValue.value}: selected=$isSelected, available=$isAvailable');

                  return GestureDetector(
                    onTap: isAvailable ? () {
                      // Yeni seçimleri oluştur
                      final newSelections = Map<String, VariantOptionValue>.from(currentSelections);
                      newSelections[optionName] = optionValue;

                      // Uygun varyantı bul
                      final newVariant = _findVariantForSelections(newSelections);
                      if (newVariant != null) {
                        onVariantSelected(newVariant);
                      }
                    } : null,
                    child: isColorOption
                        ? _buildColorOption(optionValue, isSelected, isAvailable)
                        : _buildTextOption(optionValue, isSelected, isAvailable, context),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

// ✅ OPTION'A GÖRE UYGUN DEĞERLERİ BUL (TAMAMEN DÜZELTİLMİŞ)
  List<VariantOptionValue> _getAvailableOptionsForOption(
      String optionName,
      Map<String, VariantOptionValue> currentSelections,
      List<VariantOptionValue> allValues,
      bool isColorOption
      ) {

    print('🔄 Getting available options for: $optionName');
    print('   Current selections: ${currentSelections.entries.map((e) => '${e.key}: ${e.value.value}').join(', ')}');

    // 1️⃣ Renk için her zaman tüm renkleri göster
    if (isColorOption) {
      print('   🎨 Color option - showing all colors: ${allValues.map((v) => v.value).join(', ')}');
      return allValues;
    }

    // 2️⃣ Size için: Seçili renge göre uygun size'ları göster
    // Önce seçili rengi bul
    final colorEntry = currentSelections.entries
        .firstWhere(
            (entry) => entry.key.toLowerCase() == 'color',
        orElse: () => MapEntry('', VariantOptionValue(id: 0, value: '', optionId: 0))
    );

    final selectedColor = colorEntry.value;

    // DEBUG: Seçili renk bilgisi
    print('   👕 Size option - selected color: ${selectedColor.value} (${selectedColor.id})');

    // Eğer hiç renk seçili değilse, tüm size'ları göster
    if (selectedColor.id == 0) {
      print('   ℹ️ No color selected - showing all sizes');
      return allValues;
    }

    // 3️⃣ Seçili renge sahip varyantları bul
    final colorVariants = product.variants.where((variant) {
      return variant.attributes.any((attr) =>
      attr.option?.name?.toLowerCase() == 'color' &&
          attr.optionValue?.id == selectedColor.id);
    }).toList();

    print('   📦 Found ${colorVariants.length} variants for color: ${selectedColor.value}');

    // 4️⃣ Bu renge ait tüm size'ları topla
    final availableSizes = <VariantOptionValue>[];

    for (final variant in colorVariants) {
      for (final attr in variant.attributes) {
        if (attr.option?.name?.toLowerCase() == 'size' &&
            attr.optionValue != null &&
            !availableSizes.any((size) => size.id == attr.optionValue!.id)) {

          // Stok durumunu da kontrol et (inventory alanını kontrol et)
          // Inventory bilgisi variant'ta nasıl tutuluyor ona göre değişir
          // Örnek: variant.quantity > 0 veya variant.inStock != null
          availableSizes.add(attr.optionValue!);
        }
      }
    }

    print('   ✅ Available sizes: ${availableSizes.map((v) => v.value).join(', ')}');

    // 5️⃣ Eğer hiç size bulunamazsa, tüm size'ları göster
    return availableSizes.isNotEmpty ? availableSizes : allValues;
  }

  // ✅ OPTION'IN KULLANILABİLİR OLUP OLMADIĞINI KONTROL ET
  bool _isOptionAvailable(
      String optionName,
      VariantOptionValue optionValue,
      Map<String, VariantOptionValue> currentSelections,
      bool isColorOption
      ) {

    print('🔍 Checking if $optionName: ${optionValue.value} is available');

    // Renk her zaman kullanılabilir
    if (isColorOption) {
      print('   🎨 Color is always available');
      return true;
    }

    // Size için: Seçili renge ve bu size'a sahip varyant var mı?
    final colorEntry = currentSelections.entries
        .firstWhere(
            (entry) => entry.key.toLowerCase() == 'color',
        orElse: () => MapEntry('', VariantOptionValue(id: 0, value: '', optionId: 0))
    );

    final selectedColor = colorEntry.value;

    // Eğer renk seçili değilse, size'ı göster
    if (selectedColor.id == 0) {
      print('   ℹ️ No color selected - size is available');
      return true;
    }

    // Bu renk ve size kombinasyonuna sahip varyant var mı?
    final hasVariant = product.variants.any((variant) {
      bool hasColor = false;
      bool hasSize = false;

      for (final attr in variant.attributes) {
        if (attr.option?.name?.toLowerCase() == 'color' &&
            attr.optionValue?.id == selectedColor.id) {
          hasColor = true;
        }
        if (attr.option?.name?.toLowerCase() == 'size' &&
            attr.optionValue?.id == optionValue.id) {
          hasSize = true;
        }
      }

      return hasColor && hasSize;
    });

    print('   📦 Has variant with Color:${selectedColor.value} & Size:${optionValue.value}? $hasVariant');

    return hasVariant;
  }


// ✅ SEÇİMLERE GÖRE VARYANT BUL (DÜZELTİLMİŞ)
  VariantModel? _findVariantForSelections(Map<String, VariantOptionValue> selections) {
    // Debug için selections'ı string'e çevir
    final selectionsString = selections.entries.map((e) =>
    '${e.key}: ${e.value.value} (${e.value.id})'
    ).join(', ');

    print('🔍 Finding variant for selections: {$selectionsString}');

    for (final variant in product.variants) {
      bool matchesAll = true;

      for (final entry in selections.entries) {
        final hasOption = variant.attributes.any((attr) =>
        attr.option?.name == entry.key &&
            attr.optionValue?.id == entry.value.id);

        if (!hasOption) {
          matchesAll = false;
          break;
        }
      }

      if (matchesAll) {
        print('✅ Found matching variant: ${variant.id} - ${variant.sku}');
        return variant;
      }
    }

    // Tam uyan varyant yoksa, kısmi eşleşme ara
    if (selections.isNotEmpty) {
      // Öncelikle Color varsa, o renge ait ilk varyantı bul
      final colorEntry = selections.entries.firstWhere(
              (entry) => entry.key.toLowerCase() == 'color',
          orElse: () => selections.entries.first
      );

      for (final variant in product.variants) {
        final hasSelection = variant.attributes.any((attr) =>
        attr.option?.name == colorEntry.key &&
            attr.optionValue?.id == colorEntry.value.id);

        if (hasSelection) {
          print('✅ Found variant with ${colorEntry.key}: ${variant.id} - ${variant.sku}');
          return variant;
        }
      }
    }

    print('❌ No variant found for selections: {$selectionsString}');
    return null;
  }

  // ✅ RENK OPTION WIDGET'I
  Widget _buildColorOption(VariantOptionValue optionValue, bool isSelected, bool isAvailable) {
    // Bu renge ait varyantları bul
    final colorVariants = product.variants.where((variant) {
      return variant.attributes.any((attr) =>
      attr.option?.name?.toLowerCase() == 'color' &&
          attr.optionValue?.id == optionValue.id);
    }).toList();

    // İlk varyantın resmini al
    String? imageUrl;
    if (colorVariants.isNotEmpty && colorVariants.first.images.isNotEmpty) {
      imageUrl = colorVariants.first.images.first.url;
      if (imageUrl.contains('localhost')) {
        if (defaultTargetPlatform == TargetPlatform.android) {
          imageUrl = imageUrl.replaceAll('localhost', '10.0.2.2');
        } else {
          imageUrl = imageUrl.replaceAll('localhost', '192.168.1.125');
        }
      }
    }

    Color? color;
    if (optionValue.colorCode != null && optionValue.colorCode!.isNotEmpty) {
      try {
        final hex = optionValue.colorCode!.replaceAll('#', '');
        color = Color(int.parse('0xFF${hex.padLeft(6, '0')}'));
      } catch (e) {
        print('❌ Color parse error: ${optionValue.colorCode}');
      }
    }

    return Opacity(
      opacity: isAvailable ? 1.0 : 0.5,
      child: Container(
        width: 70,
        height: 70,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            if (imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  width: 66,
                  height: 66,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(
                    child: CircularProgressIndicator(),
                  ),
                  errorWidget: (context, url, error) {
                    return _buildColorFallback(optionValue, color);
                  },
                ),
              )
            else
              _buildColorFallback(optionValue, color),

            if (isSelected)
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                  child: const Icon(
                    Icons.check,
                    size: 10,
                    color: Colors.white,
                  ),
                ),
              ),

            if (!isAvailable)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),

            Positioned(
              bottom: 4,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(6),
                    bottomRight: Radius.circular(6),
                  ),
                ),
                child: Text(
                  optionValue.value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColorFallback(VariantOptionValue optionValue, Color? color) {
    color ??= _getColorFromValue(optionValue.value);

    return Container(
      width: 66,
      height: 66,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.withOpacity(0.3)),
      ),
      child: Center(
        child: Text(
          optionValue.value.substring(0, 1).toUpperCase(),
          style: TextStyle(
            color: _getTextColorForBackground(color),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  // ✅ NORMAL TEXT OPTION
  Widget _buildTextOption(
      VariantOptionValue optionValue,
      bool isSelected,
      bool isAvailable,
      BuildContext context
      ) {
    return Opacity(
      opacity: isAvailable ? 1.0 : 0.5,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.transparent,
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          optionValue.value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Color _getColorFromValue(String value) {
    final lowercaseValue = value.toLowerCase();

    final colorMap = {
      'green': Colors.green,
      'blue': Colors.blue,
      'red': Colors.red,
      'yellow': Colors.yellow,
      'purple': Colors.purple,
      'pink': Colors.pink,
      'orange': Colors.orange,
      'black': Colors.black,
      'white': Colors.white,
      'gray': Colors.grey,
      'grey': Colors.grey,
      'brown': Colors.brown,
    };

    for (final entry in colorMap.entries) {
      if (lowercaseValue.contains(entry.key)) {
        return entry.value;
      }
    }

    var hash = 0;
    for (var i = 0; i < value.length; i++) {
      hash = value.codeUnitAt(i) + ((hash << 5) - hash);
    }
    final hue = (hash % 360).abs();
    return HSLColor.fromAHSL(1.0, hue.toDouble(), 0.7, 0.6).toColor();
  }

  Color _getTextColorForBackground(Color backgroundColor) {
    final brightness = backgroundColor.computeLuminance();
    return brightness > 0.5 ? Colors.black : Colors.white;
  }
}