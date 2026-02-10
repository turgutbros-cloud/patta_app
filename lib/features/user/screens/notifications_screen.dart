import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notifications_controller.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =
    Get.put(NotificationsController(), permanent: true);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bildirimler'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          children: [
            const _Section(title: 'Sipariş Bildirimleri'),
            _NotificationTile(
              title: 'Push Bildirimleri',
              value: controller.prefs['order']?['fcm'] ?? false,
              onChanged: (v) => controller.toggle(
                category: 'order',
                channel: 'fcm',
                value: v,
              ),
            ),
            _NotificationTile(
              title: 'E-posta Bildirimleri',
              value: controller.prefs['order']?['email'] ?? false,
              onChanged: (v) => controller.toggle(
                category: 'order',
                channel: 'email',
                value: v,
              ),
            ),

            const Divider(),

            const _Section(title: 'Kampanya & Duyurular'),
            _NotificationTile(
              title: 'Push Bildirimleri',
              value: controller.prefs['marketing']?['fcm'] ?? false,
              onChanged: (v) => controller.toggle(
                category: 'marketing',
                channel: 'fcm',
                value: v,
              ),
            ),
            _NotificationTile(
              title: 'E-posta Bildirimleri',
              value: controller.prefs['marketing']?['email'] ?? false,
              onChanged: (v) => controller.toggle(
                category: 'marketing',
                channel: 'email',
                value: v,
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _NotificationTile({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      onChanged: onChanged,
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  const _Section({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}
