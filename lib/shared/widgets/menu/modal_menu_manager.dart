import 'package:flutter/material.dart';
import 'package:patta_shop/shared/services/menu_service.dart';
import 'package:patta_shop/shared/widgets/menu/nested_menu.dart';

class ModalMenuManager {
  static Future<void> show(BuildContext context) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Menu',
      barrierColor: Colors.black.withOpacity(0.35),
      transitionDuration: const Duration(milliseconds: 520),
      pageBuilder: (_, __, ___) => const SizedBox(),
      transitionBuilder: (context, animation, _, __) {
        final slide = Tween<Offset>(
          begin: const Offset(0, -1),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
        );

        return SlideTransition(
          position: slide,
          child: _MenuLoader(
            onClose: () => Navigator.of(context).pop(),
          ),
        );
      },
    );
  }
}

class _MenuLoader extends StatelessWidget {
  final VoidCallback onClose;

  const _MenuLoader({required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: FutureBuilder(
        future: MenuService.getHeaderMenu(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return NestedMenu(
            onClose: onClose,
            items: snapshot.data!.items,
          );
        },
      ),
    );
  }
}
