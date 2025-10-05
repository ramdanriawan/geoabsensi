import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/services/permission_service.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/sizing.dart';
import 'package:geoabsensi/presentation/Recape/controllers/recape.controller.dart';
import 'package:get/get.dart';

class BodyLayout extends StatefulWidget {
  const BodyLayout({super.key});

  @override
  State<BodyLayout> createState() => _BodyLayoutState();
}

class _BodyLayoutState extends State<BodyLayout> {
  var themeService = Get.find<ThemeService>();
  var permissionService = Get.find<PermissionService>();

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
    return AttendanceRecapScreen();
  }
}

class AttendanceRecapScreen extends StatefulWidget {
  const AttendanceRecapScreen({super.key});

  @override
  State<AttendanceRecapScreen> createState() => _AttendanceRecapScreenState();
}

class _AttendanceRecapScreenState extends State<AttendanceRecapScreen> {
  var recapeController = Get.find<RecapeController>();

  String employeeName = "----";

  String position = "-----";

  String month = "-----";

  List<AttendanceItem> items = [
    AttendanceItem("present".tr, Icons.check_circle, Colors.green, 0),
    AttendanceItem("sick".tr, Icons.local_hospital, Colors.orange, 0),
    AttendanceItem("leave".tr, Icons.beach_access, Colors.blue, 0),
    AttendanceItem("trip".tr, Icons.flight_land, Colors.teal, 0),
    AttendanceItem("late".tr, Icons.access_time, Colors.deepPurple, 0),
    AttendanceItem("absent".tr, Icons.cancel, Colors.red, 0),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    employeeName = recapeController.recape.value!.user!.name!;

    position = recapeController.recape.value!.user!.employee!.title!.name!;
    month = "${recapeController.recape.value!.startDateDateTime!.dateMonthHuman!} - ${recapeController.recape.value!.endDateDateTime!.dateMonthHuman!}";

    items = [
      AttendanceItem("present".tr, Icons.check_circle, Colors.green,
          recapeController.recape.value!.present!),
      AttendanceItem("sick".tr, Icons.local_hospital, Colors.orange,
          recapeController.recape.value!.sick!),
      AttendanceItem("offday".tr, Icons.beach_access, Colors.blue,
          recapeController.recape.value!.offDay!),
      AttendanceItem("trip".tr, Icons.flight_land, Colors.teal,
          recapeController.recape.value!.trip!),
      AttendanceItem("late".tr, Icons.access_time, Colors.deepPurple,
          recapeController.recape.value!.late!),
      AttendanceItem("absent".tr, Icons.cancel, Colors.red,
          recapeController.recape.value!.absent!),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // ---------- HEADER ----------
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: Sizing.h16px,),
                Text(employeeName,
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold)),
                Text(position, style: TextStyle(color: Colors.grey.shade600)),
                const SizedBox(height: 12),
                Text("${"recape_for".tr} $month",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ),

        // ---------- GRID ----------
        SliverPadding(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 16),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildCard(items[index]),
              childCount: items.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.2,
            ),
          ),
        ),


      ],
    );
  }

  Widget _buildCard(AttendanceItem item) => Container(
        decoration: BoxDecoration(
          color: item.color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: item.color.withOpacity(0.4)),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, size: 36, color: item.color),
            const SizedBox(height: 12),
            Text(item.title,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: item.color)),
            Text('${item.count} ${"days".tr}',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade800)),
          ],
        ),
      );
}

class AttendanceItem {
  final String title;
  final IconData icon;
  final Color color;
  final int count;

  AttendanceItem(this.title, this.icon, this.color, this.count);
}
