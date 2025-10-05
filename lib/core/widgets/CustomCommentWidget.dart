import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';

import '../helpers/util.dart';

class CustomCommentWidget extends StatefulWidget {
  final String name;
  final String date;
  final String text;
  String? imageAsset;
  bool? usingImage;

  String? imageUrl;

  double imgWidth;
  double imgHeight;

  CustomCommentWidget({
    super.key,
    required this.name,
    required this.date,
    required this.text,
    this.imageAsset = "assets/noImage.jpg",
    this.usingImage = false,
    this.imageUrl,
    required this.imgWidth,
    required this.imgHeight,
  });

  @override
  State<CustomCommentWidget> createState() => _CustomCommentWidgetState();
}

class _CustomCommentWidgetState extends State<CustomCommentWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.name,
            style: AppTextStyles.titleMediumRegular,
          ),
          Text(
            widget.date,
            style:
                AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey),
          ),
          SizedBox(
            height: Sizing.h6px,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.usingImage == true
                  ? Container(
                      height: widget.imgHeight,
                      width: widget.imgWidth,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(widget.imageUrl!),
                        ),
                        shape: BoxShape.circle,
                      ),
                    )
                  : SizedBox.shrink(),
              if (widget.usingImage == true)
                SizedBox(
                  width: Sizing.w10px,
                ),
              Expanded(
                child: HtmlWidget(
                  (widget.text ?? "").replaceAll("&nbsp;", ""),
                  onTapUrl: (url) {
                    if (url.toString().isURL) {
                      util.openLinkInBrowser(url);

                      return true;
                    }

                    return false;
                  },
                  textStyle: AppTextStyles.bodyMediumRegular.copyWith(),
                ),
              ),
            ],
          ),
          Divider()
        ],
      ),
    );
  }
}
