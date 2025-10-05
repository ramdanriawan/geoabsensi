import 'package:dartz/dartz.dart' as dartz;
import 'package:flutter/material.dart';
import 'package:geoabsensi/core/domain/entities/input_error_entity.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/core/domain/models/response_model.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/core/widgets/CustomModalBottomSheet.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';

class CustomLoadingOverFlaydialog<T> extends StatefulWidget {
  bool showErrorUsingModalBottomSheet;
  String? title = "loading".tr;
  Future<dartz.Either<ResponseModel<InputErrorEntity>, ResponseModel<T>>> future;
  Function(dynamic data) onSuccess;

  CustomLoadingOverFlaydialog({
    super.key,
    this.showErrorUsingModalBottomSheet = false,
    this.title,
    required this.future,
    required this.onSuccess,
  });

  @override
  State<CustomLoadingOverFlaydialog> createState() =>
      _CustomLoadingOverFlaydialogState();
}

class _CustomLoadingOverFlaydialogState
    extends State<CustomLoadingOverFlaydialog> {
  var opacity = .35;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black.withOpacity(opacity),
      body: Center(
        child: FutureBuilder(
            future: widget.future,
            builder: (context, snapshot) {
              if (snapshot.hasError &&
                  snapshot.connectionState != ConnectionState.done) {
                if (!widget.showErrorUsingModalBottomSheet) {
                  Future.delayed(Duration(milliseconds: 100), () {
                    Get.close(0);

                    util.showToast(snapshot.error.toString());
                  });
                } else {
                  Future.delayed(Duration(milliseconds: 100), () {
                    CustomModalBottomSheet.h75Percent(
                        widget: Column(
                      children: [Text(snapshot.error.toString())],
                    ));
                  });

                  Get.close(0);
                }
              }

              if (snapshot.connectionState == ConnectionState.done) {
                snapshot.data?.fold((ifLeft) {
                  if (!widget.showErrorUsingModalBottomSheet) {
                    Future.delayed(Duration(milliseconds: 100), () {
                      Get.close(0);
                    });

                    util.showToast(ifLeft.data!.getErrorsString());

                    return;
                  }

                  Future.delayed(Duration(milliseconds: 100), () {
                    CustomModalBottomSheet.h75Percent(
                        widget: Container(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              child: Center(
                            child: Text(
                              ifLeft.data!.getErrorsString(),
                              style: AppTextStyles.bodyMediumRegular.copyWith(
                                color: AppColors.primaryTheme.shade900
                              ),
                              textAlign: TextAlign.center,
                            ),
                          )),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                    onPressed: () {
                                      Get.close(0);
                                    },
                                    child: Text("Close")),
                              ),
                            ],
                          )
                        ],
                      ),
                    ));
                  });

                  Get.close(0);
                }, (ifRight) {
                  Future.delayed(Duration(milliseconds: 100), () {
                    widget.onSuccess(ifRight.data);
                  });

                  Get.close(0);
                });
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(
                    color: AppColors.white,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    "loading".tr,
                    style: AppTextStyles.bodyMediumRegular
                        .copyWith(color: AppColors.white),
                  ),
                ],
              );
            }),
      ),
    );
  }
}
