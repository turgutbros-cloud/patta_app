import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GlobalBackButton extends StatefulWidget {
  final double iconSize;
  final TextStyle? textStyle;
  final VoidCallback? onTap;

  const GlobalBackButton({
    super.key,
    this.iconSize = 22,
    this.textStyle,
    this.onTap,
  });

  @override
  State<GlobalBackButton> createState() => _GlobalBackButtonState();
}

class _GlobalBackButtonState extends State<GlobalBackButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final String _label = 'Back';

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _playLoop();
  }

  Future<void> _playLoop() async {
    while (mounted) {
      await _controller.forward(from: 0);
      await Future.delayed(const Duration(milliseconds: 1200)); // ⏸️ pause
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: widget.onTap ?? () => Get.back(),
      child: SizedBox(
        width: 72, // 🔒 AppBar-safe width (overflow fix)
        height: kToolbarHeight,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.arrow_back_ios_new_rounded,
              size: widget.iconSize,
            ),
            const SizedBox(width: 4),
            _AnimatedLetters(
              text: _label,
              controller: _controller,
              textStyle: widget.textStyle ??
                  const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedLetters extends StatelessWidget {
  final String text;
  final AnimationController controller;
  final TextStyle textStyle;

  const _AnimatedLetters({
    required this.text,
    required this.controller,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(text.length, (index) {
          final start = index * 0.12;
          final end = start + 0.6;

          final animation = Tween<double>(
            begin: 10,
            end: 0,
          ).animate(
            CurvedAnimation(
              parent: controller,
              curve: Interval(
                start,
                end.clamp(0.0, 1.0),
                curve: Curves.easeOutCubic,
              ),
            ),
          );

          return AnimatedBuilder(
            animation: controller,
            builder: (_, child) {
              return Transform.translate(
                offset: Offset(0, animation.value),
                child: Opacity(
                  opacity: controller.value > start ? 1 : 0,
                  child: child,
                ),
              );
            },
            child: Text(
              text[index],
              style: textStyle,
            ),
          );
        }),
      ),
    );
  }
}
