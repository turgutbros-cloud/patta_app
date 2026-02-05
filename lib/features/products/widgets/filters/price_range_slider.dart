import 'package:flutter/material.dart';

/// Price range slider widget
class PriceRangeSlider extends StatefulWidget {
  final double? initialMin;
  final double? initialMax;
  final Function(double?, double?) onChanged;
  final double minPrice;
  final double maxPrice;

  const PriceRangeSlider({
    super.key,
    this.initialMin,
    this.initialMax,
    required this.onChanged,
    this.minPrice = 0,
    this.maxPrice = 1000,
  });

  @override
  State<PriceRangeSlider> createState() => _PriceRangeSliderState();
}

class _PriceRangeSliderState extends State<PriceRangeSlider> {
  late RangeValues _currentRange;

  @override
  void initState() {
    super.initState();
    _currentRange = RangeValues(
      widget.initialMin ?? widget.minPrice,
      widget.initialMax ?? widget.maxPrice,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Price labels
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _PriceLabel(
              label: 'Min',
              price: _currentRange.start,
            ),
            _PriceLabel(
              label: 'Max',
              price: _currentRange.end,
            ),
          ],
        ),

        const SizedBox(height: 8),

        // Range slider
        RangeSlider(
          values: _currentRange,
          min: widget.minPrice,
          max: widget.maxPrice,
          divisions: 100,
          activeColor: Colors.black,
          inactiveColor: Colors.grey[300],
          onChanged: (RangeValues values) {
            setState(() {
              _currentRange = values;
            });
          },
          onChangeEnd: (RangeValues values) {
            widget.onChanged(
              values.start == widget.minPrice ? null : values.start,
              values.end == widget.maxPrice ? null : values.end,
            );
          },
        ),
      ],
    );
  }
}

/// Price label widget
class _PriceLabel extends StatelessWidget {
  final String label;
  final double price;

  const _PriceLabel({
    required this.label,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${price.toStringAsFixed(0)} ₺',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
