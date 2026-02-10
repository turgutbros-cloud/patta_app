import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/product_model.dart';
import '../models/variant_model.dart';

class ProductImagesSlider extends StatefulWidget {
  final ProductModel product;
  final ProductOptionModel? selectedOption; // ⚡ burası değişti

  const ProductImagesSlider({
    super.key,
    required this.product,
    this.selectedOption,
  });

  @override
  State<ProductImagesSlider> createState() => _ProductImagesSliderState();
}

class _ProductImagesSliderState extends State<ProductImagesSlider> {
  late List<String> images;
  int currentIndex = 0;
  late PageController _pageController; // ⚡ PageController

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _setImages();
  }

  @override
  void didUpdateWidget(covariant ProductImagesSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedOption != widget.selectedOption) {
      _setImages();
      _pageController.jumpToPage(0);
    }
  }

  void _setImages() {
    if (widget.selectedOption != null &&
        widget.selectedOption!.optionValue.colorCode != null &&
        widget.product.variants.isNotEmpty) {
      final variant = widget.product.variants.firstWhere(
            (v) =>
        v.colorValue?.toLowerCase() ==
            widget.selectedOption!.optionValue.value.toLowerCase(),
        orElse: () => widget.product.variants.first,
      );
      images = variant.images.map((e) => e.url).toList();
    } else {
      images = widget.product.images;
    }
    setState(() => currentIndex = 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Ana slider
        SizedBox(
          height: 300,
          child: PageView.builder(
            controller: _pageController, // ⚡ ekledik
            itemCount: images.length,
            onPageChanged: (index) => setState(() => currentIndex = index),
            itemBuilder: (_, index) => CachedNetworkImage(
              imageUrl: images[index],
              fit: BoxFit.cover,
              placeholder: (_, __) =>
              const Center(child: CircularProgressIndicator()),
              errorWidget: (_, __, ___) =>
              const Center(child: Icon(Icons.broken_image, size: 50)),
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Küçük resimler (thumbnail)
        SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            itemBuilder: (_, index) {
              final isSelected = index == currentIndex;
              return GestureDetector(
                onTap: () {
                  setState(() => currentIndex = index);
                  _pageController.animateToPage(
                    index, // ⚡ burada sayfa değişiyor
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: isSelected
                      ? const EdgeInsets.all(2)
                      : const EdgeInsets.all(0),
                  decoration: BoxDecoration(
                    border: isSelected
                        ? Border.all(color: Colors.blue, width: 2)
                        : null,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: CachedNetworkImage(
                      imageUrl: images[index],
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      placeholder: (_, __) =>
                      const Center(child: CircularProgressIndicator()),
                      errorWidget: (_, __, ___) =>
                      const Icon(Icons.broken_image, size: 24),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

