import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/infrastructure/services/locale_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';

import 'package:get/get.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  var themeService = Get.find<ThemeService>();
  var localeService = Get.find<LocaleService>();

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      themeService.defaultThemeData.listen((p0) {
        if (mounted) {
          setState(() {});
        }
      });
    });

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(Sizing.w100Percent, Sizing.h60px),
        child: AppBar(
          title: Text(
            'setting'.tr,
          ),
          centerTitle: true,
        ),
      ),
      body: SingleChildScrollView(
        child: Wrap(
          runSpacing: Sizing.h10px,
          children: [
            SizedBox(
              height: Sizing.h20px,
            ),
            ListTile(
              onTap: () {},
              title: Text(
                "dark_mode".tr,
                style: AppTextStyles.titleSmallRegular,
              ),
              trailing: SizedBox(
                width: Sizing.w40Percent,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Obx(() {
                      return Transform.scale(
                        scale: Sizing.a1px,
                        child: Switch(
                            value: themeService.isDarkMode.value,
                            onChanged: (value) {
                              themeService.toggleTheme();
                            }),
                      );
                    }),
                  ],
                ),
              ),
            ),

            ListTile(
              onTap: () {},
              title: Text(
                "language".tr,
                style: AppTextStyles.titleSmallRegular,
              ),
              trailing: SizedBox(
                width: Sizing.w40Percent,
                child: DropdownButton(
                    value: localeService.getCurrentLocale().toString(),
                    isExpanded: true,
                    items: localeService
                        .getLocaleList()
                        .map((e) => DropdownMenuItem(
                            value: e.locale.toString(),
                            child: Text(
                              e.country,
                              style: AppTextStyles.titleSmallRegular,
                            )))
                        .toList(),
                    onChanged: (value) {
                      localeService.setCurrentLocale(value.toString());
                    }),
              ),
            ),
            // ListTile(
            //   onTap: () {},
            //   title: Text(
            //     "pdf_files_order_by".tr,
            //   ),
            //   trailing: Container(
            //     width: Sizing.w40Percent,
            //     child: DropdownButton(
            //         value: "date_desc",
            //         isExpanded: true,
            //         items: [
            //           DropdownMenuItem(
            //               value: "name_asc", child: Text("name_asc".tr)),
            //           DropdownMenuItem(
            //               value: "name_desc", child: Text("name_desc".tr)),
            //           DropdownMenuItem(
            //               value: "date_asc", child: Text("date_asc".tr)),
            //           DropdownMenuItem(
            //               value: "date_desc", child: Text("date_desc".tr)),
            //           DropdownMenuItem(
            //               value: "size_asc", child: Text("size_asc".tr)),
            //           DropdownMenuItem(
            //               value: "size_desc", child: Text("size_desc".tr)),
            //         ],
            //         onChanged: (index) {}),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
