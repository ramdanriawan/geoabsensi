import 'package:avatar_better/avatar_better.dart';
import 'package:flutter/material.dart';
import 'package:geoabsensi/config.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/services/user_service.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/infrastructure/services/permission_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:geoabsensi/presentation/Account/controllers/account.controller.dart';
import 'package:geoabsensi/presentation/Home/controllers/home.controller.dart';
import 'package:geoabsensi/presentation/screens.dart';
import 'package:get/get.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';
import 'package:responsive_screen_utils/responsive_screen_utils.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BodyLayout extends StatefulWidget {
  const BodyLayout({super.key});

  @override
  State<BodyLayout> createState() => _BodyLayoutState();
}

class _BodyLayoutState extends State<BodyLayout> {
  var homeController = Get.find<HomeController>();
  var themeService = Get.find<ThemeService>();
  var permissionService = Get.find<PermissionService>();
  var accountController = Get.put(AccountController());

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
    return SingleChildScrollView(
      padding: EdgeInsets.all(Sizing.a16px),
      child: ConstrainedBox(
        constraints:
            BoxConstraints(minHeight: MediaQuery.of(context).size.height),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Card(
                    child: Container(
                      width: Sizing.w100px,
                      height: Sizing.h100px,
                      padding: EdgeInsets.all(Sizing.a8px),
                      child: Image.asset(
                        Environments.logoAsset,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: Sizing.w16px,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 240.0.w,
                        child: Text(
                          Environments.organizationName,
                          style: AppTextStyles.titleMediumBold,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(
                        height: Sizing.h8px,
                      ),
                      MotivationalScreen(),
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: Sizing.h20px,
              ),
              UserShiftScreen(),
              SizedBox(
                height: Sizing.h20px,
              ),
              Container(
                padding: EdgeInsets.all(Sizing.a8px),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Obx(
                          () => Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                            ),
                            clipBehavior: Clip.hardEdge,
                            height: Sizing.h80px,
                            width: Sizing.w80px,
                            child: GestureDetector(
                              onTap: () async {
                                accountController.updatePhotoProfile();
                              },
                              child: Skeletonizer(
                                enabled: UserService
                                        .userLogin.value?.profilePictureUrl ==
                                    null,
                                child: UserService.userLogin.value
                                            ?.profilePictureUrl ==
                                        null
                                    ? CircleAvatar()
                                    : util.displayImage(UserService
                                        .userLogin.value!.profilePictureUrl!),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: Sizing.w8px,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: Sizing.w8px,
                            ),
                            Obx(
                              () => SizedBox(
                                width: 170.0.w,
                                child: Skeletonizer(
                                  enabled:
                                      UserService.userLogin.value?.name == null,
                                  child: Text(
                                    UserService.userLogin.value?.nameCase
                                            ?.ucwords ??
                                        "------",
                                    style: AppTextStyles.titleMediumBold,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                            Obx(
                              () => Skeletonizer(
                                enabled: UserService.userLogin.value?.employee
                                        ?.title?.name ==
                                    null,
                                child: Text(
                                  UserService.userLogin.value?.employee?.title
                                          ?.name ??
                                      "------",
                                  style: AppTextStyles.bodyLargeRegular
                                      .copyWith(color: AppColors.grey),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      width: Sizing.w8px,
                    ),
                    // ElevatedButton.icon(
                    //   style: ElevatedButton.styleFrom(
                    //       backgroundColor: AppColors.primaryTheme.shade50),
                    //   onPressed: () {},
                    //   icon: Icon(
                    //     Icons.directions_run,
                    //     color: themeService
                    //         .getDefaultThemeData()!
                    //         .colorScheme
                    //         .primary,
                    //   ),
                    //   label: Text(
                    //     "activity".tr,
                    //     style: AppTextStyles.bodySmallRegular.copyWith(
                    //         color: themeService
                    //             .getDefaultThemeData()!
                    //             .colorScheme
                    //             .primary),
                    //   ),
                    // )
                  ],
                ),
              ),
              SizedBox(
                height: Sizing.h16px,
              ),
              CurrentDateScreen(),
              SizedBox(
                height: Sizing.h16px,
              ),
              ResponsiveGridList(
                  minItemWidth: double.infinity,
                  horizontalGridMargin: Sizing.w8px,
                  verticalGridMargin: Sizing.h8px,
                  listViewBuilderOptions:
                      ListViewBuilderOptions(shrinkWrap: true, primary: false),
                  // Options that are getting passed to the ListView.builder() function
                  minItemsPerRow: 3,
                  maxItemsPerRow: 6,
                  children: [
                    BreakTimeScreen(),
                    OverTimeScreen(),
                    OffDayScreen(),
                    TripScreen(),
                    VisitScreen(),
                  ]),
              SizedBox(
                height: Sizing.h16px,
              ),
              // SizedBox(
              //   height: Sizing.h100px,
              //   child: ResponsiveGridList(
              //     minItemWidth: double.infinity,
              //     horizontalGridMargin: Sizing.w8px,
              //     verticalGridMargin: Sizing.h8px,
              //     listViewBuilderOptions: ListViewBuilderOptions(
              //         shrinkWrap: true, scrollDirection: Axis.horizontal),
              //     // Options that are getting passed to the ListView.builder() function
              //     minItemsPerRow: 1,
              //     maxItemsPerRow: 20,
              //     children: [
              //       Card(
              //         child: Container(
              //           padding: EdgeInsets.all(Sizing.a16px),
              //           child: Row(
              //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //             children: [
              //               Text("123"),
              //               Image.asset(
              //                 Environments.logoAsset,
              //                 width: 120,
              //               )
              //             ],
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ]),
      ),
    );
  }
}
