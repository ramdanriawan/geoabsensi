import 'package:avatar_better/avatar_better.dart';
import 'package:flutter/material.dart';
import 'package:geoabsensi/core/helpers/util.dart';

import 'package:get/get.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:responsive_screen_utils/responsive_screen_size_extension.dart';

import 'controllers/account.controller.dart';

import 'package:lucide_icons/lucide_icons.dart';

class AccountScreen extends GetView<AccountController> {
  var accountController = Get.put(AccountController());

  AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   body: AccountData(),
    // );

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: Sizing.h20px,
              ),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        GestureDetector(
                            onTap: () async {
                              accountController.updatePhotoProfile();
                            },
                            child: util.displayImage(UserService
                                .userLogin.value!.profilePictureUrl!, width: 80, height: 80, isCircular: true)),
                        SizedBox(
                          height: 6.0.h,
                        ),
                        Text(
                          UserService.userLogin.value!.nameCase!.ucwords!,
                          style: AppTextStyles.titleMediumBold,
                        ),
                        Text(
                          UserService.userLogin.value!.level!,
                          style: AppTextStyles.bodyLargeRegular
                              .copyWith(color: AppColors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: Sizing.h20px,
              ),

              Divider(
                height: 1.5,
              ),
              ListTile(
                onTap: controller.logout,
                title: Text(
                  "logout".tr,
                  style: TextStyle(color: AppColors.red),
                ),
                leading: Icon(Icons.logout),
              ),
              // Divider(
              //   height: 1.5,
              // ),
              // ListTile(
              //   onTap: () {
              //     util.showDialogOkCancel(context, "are_u_sure".tr,
              //         "${"u_must_contact_admin_to_reactive_it".tr}?", () {
              //       UserService.logoutAndRemoveStorage();
              //     });
              //   },
              //   title: Text(
              //     "delete_account".tr,
              //     style: TextStyle(color: AppColors.red),
              //   ),
              //   leading: Icon(
              //     FontAwesomeIcons.trash,
              //     size: 20.0.w,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class AccountData extends StatelessWidget {
  const AccountData({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile section
            Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage(
                        'assets/avatar_placeholder.png'), // Ganti dengan path avatarmu
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'John Doe',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'UI/UX Designer',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Menu cards
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: [
                  _MenuCard(
                      icon: LucideIcons.fileText,
                      title: 'Slip Gaji',
                      color: Colors.green.shade100),
                  _MenuCard(
                      icon: LucideIcons.clock,
                      title: 'Riwayat Absen',
                      color: Colors.orange.shade100),
                  _MenuCard(
                      icon: LucideIcons.userCheck2,
                      title: 'Cuti Saya',
                      color: Colors.blue.shade100),
                  _MenuCard(
                      icon: LucideIcons.settings,
                      title: 'Pengaturan',
                      color: Colors.grey.shade200),
                ],
              ),
            ),

            // Logout Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade400,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                // Implement logout logic
              },
              icon: const Icon(LucideIcons.logOut),
              label: const Text('Keluar'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 36, color: Colors.black87),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
