import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:path/path.dart';
import 'package:responsive_screen_utils/responsive_screen_size_extension.dart';

import '../helpers/util.dart';

class CustomUploadFileContainer extends StatefulWidget {
  RxList<File> files = <File>[].obs;
  int itemCount = 0;
  String? text;
  double? width;
  double? height;
  bool? imageOnly;
  bool? documentOnly;

  CustomUploadFileContainer({
    super.key,
    required this.files,
    required this.itemCount,
    this.text,
    this.width,
    this.height,
    this.imageOnly = false,
    this.documentOnly = false,
  });

  @override
  State<CustomUploadFileContainer> createState() =>
      _CustomUploadFileContainerState();
}

class _CustomUploadFileContainerState extends State<CustomUploadFileContainer> {
  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        widget.files.value;

        return SizedBox(
          height: widget.height ?? 150.0.h,
          child: ListView.builder(
              shrinkWrap: true,
              primary: false,
              itemCount: widget.itemCount,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                if (widget.files.elementAtOrNull(index) != null) {
                  var item = widget.files[index];

                  return GestureDetector(
                    onTap: () async {
                      var file;

                      if (widget.imageOnly == true) {
                        file = await util.pickImage(context);
                      } else if (widget.documentOnly == true) {
                        file = await util.pickDocument(context);
                      } else {
                        file = await util.pickDocumentAndImage(context);
                      }

                      if (file != null) {
                        widget.files.removeAt(index);
                        widget.files.insert(index, file);

                        widget.files.refresh();
                      }
                    },
                    child: Container(
                      width: widget.width ?? 190.0.w,
                      decoration: BoxDecoration(color: AppColors.grey.shade300),
                      margin: EdgeInsets.only(right: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            FontAwesomeIcons.file,
                            size: Sizing.a50px,
                            color: AppColors.grey.shade900,
                          ),
                          SizedBox(
                            height: Sizing.h10px,
                          ),
                          Text(
                            basename(item.path),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.grey.shade900,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }

                return GestureDetector(
                  onTap: () async {
                    var file;

                    if (widget.imageOnly == true) {
                      file = await util.pickImage(context);
                    } else if (widget.documentOnly == true) {
                      file = await util.pickDocument(context);
                    } else {
                      file = await util.pickDocumentAndImage(context);
                    }

                    if (file != null) {
                      widget.files.insert(index, file);

                      widget.files.refresh();
                    }
                  },
                  child: Container(
                    width: widget.width ?? 190.0.w,
                    margin: EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(color: AppColors.grey.shade300),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          FontAwesomeIcons.upload,
                          size: Sizing.a30px,
                          color: AppColors.grey.shade900,
                        ),
                        SizedBox(
                          height: Sizing.h10px,
                        ),
                        Text(
                          widget.text ?? "upload_attachment_1".tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.grey.shade900,
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),
        );
      },
    );
  }
}
