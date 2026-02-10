import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_controller.dart';

class UserProfileHeader extends StatelessWidget {
  const UserProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserController>();

    return Obx(() {
      if (controller.isLoading.value) {
        return const Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        );
      }

      final user = controller.user.value;
      if (user == null) return const SizedBox.shrink();

      return Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            /// 🧑‍🦱 Avatar
            /// 🧑‍🦱 Avatar
            GestureDetector(
              onTap: () {
                Get.toNamed('/profile/photo');
              },
              child: Stack(
                children: [
                  /// 🧑‍🦱 Avatar
                  CircleAvatar(
                    radius: 36,
                    backgroundImage: user.hasProfilePicture
                        ? NetworkImage(user.safeProfilePicture)
                        : null,
                    child: !user.hasProfilePicture
                        ? const Icon(Icons.person, size: 36)
                        : null,
                  ),

                  /// ✏️ Edit icon
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade300, width: 1),
                      ),
                      padding: const EdgeInsets.all(4),
                      child: const Icon(
                        Icons.edit,
                        size: 16,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),



            const SizedBox(width: 16),

            /// 👤 User info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.fullName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),

                  if (user.hasUserName)
                    Text(
                      '@${user.safeUserName}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),

                  if (user.hasEmail)
                    Text(
                      user.safeEmail,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
