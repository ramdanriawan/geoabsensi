import 'package:flutter/material.dart';
import 'package:geoabsensi/presentation/Recape/controllers/recape.controller.dart';
import 'package:geoabsensi/presentation/Recape/layouts/BodyLayout.dart';
import 'package:get/get.dart';

import '../../infrastructure/services/theme_service.dart';

class RecapeScreen extends StatefulWidget {
  const RecapeScreen({super.key});

  @override
  State<RecapeScreen> createState() => _RecapeScreenState();
}

class _RecapeScreenState extends State<RecapeScreen> {
  var recapeController = Get.put(RecapeController());
  var themeService = Get.find<ThemeService>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration.zero, () {
      themeService.defaultThemeData.listen((p0) {
        if(mounted) {
        setState(() {});

        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: BodyLayout(),
    );
  }
}
