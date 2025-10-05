import 'dart:io';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:geoabsensi/core/widgets/CustomUploadFileContainer.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';

class CustomCommentInputWidget extends StatefulWidget {
  final Function(String text) onSend;
  final TextEditingController textEditingController;
  String heading = "add_message".tr;
  String title = "message".tr;
  bool? isNeedUploadFile;
  RxList<File>? attachments = <File>[].obs;

  CustomCommentInputWidget(
      {super.key,
      required this.onSend,
      required this.textEditingController,
      required this.heading,
      required this.title,
      this.isNeedUploadFile = false,
      this.attachments});

  @override
  State<CustomCommentInputWidget> createState() =>
      _CustomCommentInputWidgetState();
}

class _CustomCommentInputWidgetState extends State<CustomCommentInputWidget> {
  FocusNode focusNode1 = FocusNode();

  @override
  void initState() {
    focusNode1.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      children: [
                        Text(widget.heading,
                            style: AppTextStyles.titleMediumBold),
                      ],
                    ),
                    SizedBox(
                      height: Sizing.h10px,
                    ),
                    Row(
                      children: [
                        Text(widget.title,
                            style: AppTextStyles.bodyLargeMedium),
                      ],
                    ),
                    TextFormField(
                      controller: widget.textEditingController,
                      decoration: const InputDecoration(),
                      minLines: 5,
                      maxLines: 50,
                      focusNode: focusNode1,
                    ),
                    Visibility(
                      visible: widget.isNeedUploadFile!,
                      child: Column(
                        children: [
                          SizedBox(
                            height: Sizing.h10px,
                          ),
                          Row(
                            children: [
                              CustomUploadFileContainer(
                                files: widget.attachments ?? RxList<File>([]),
                                itemCount: widget.attachments != null ? 2 : 0,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: Sizing.h10px,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OutlinedButton(
                            style: OutlinedButton.styleFrom(),
                            onPressed: () {
                              Get.close(0);
                            },
                            child: Text("cancel".tr)),
                        ElevatedButton(
                            style: ElevatedButton.styleFrom(),
                            onPressed: () {
                              Get.close(0);

                              Future.delayed(const Duration(milliseconds: 500),
                                  () {
                                widget
                                    .onSend(widget.textEditingController.text);
                              });
                            },
                            child: Text("send".tr)),
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
