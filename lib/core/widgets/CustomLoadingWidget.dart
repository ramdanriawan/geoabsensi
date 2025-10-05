import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';

class CustomLoadingWidget extends StatefulWidget {
  final bool visibility;
  Widget? loadingWidget;



  CustomLoadingWidget({super.key, required this.visibility, this.loadingWidget});

  @override
  State<CustomLoadingWidget> createState() => _CustomLoadingWidgetState();
}

class _CustomLoadingWidgetState extends State<CustomLoadingWidget> {
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visibility,
      child: Column(
        children: [
          SizedBox(
            width: Sizing.w30px,
            height: Sizing.h30px,
            child: widget.loadingWidget ?? CircularProgressIndicator(),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            "loading".tr,
            style: AppTextStyles.bodyMediumRegular
                .copyWith(color: AppColors.black),
          ),
        ],
      ),
    );
  }
}
