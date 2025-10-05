import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';

class CustomNewscard extends StatefulWidget {
  final String title;
  final String text;
  final String date;
  final num commentCount;
  final num likeCount;
  bool isTopImage;
  bool usingImage;
  String noImageAsset;
  String? imageUrl;
  bool isUserLike;
  double? height;

  Null Function() onLike;

  Function() onTap;

  bool onlyImage;

  CustomNewscard({
    super.key,
    required this.title,
    required this.text,
    required this.date,
    required this.commentCount,
    required this.likeCount,
    this.isTopImage = false,
    this.usingImage = true,
    this.noImageAsset = "assets/noImage.jpg",
    this.imageUrl,
    this.isUserLike = false,
    required this.onLike,
    required this.onTap,
    required this.onlyImage,
    this.height,
  });

  @override
  State<CustomNewscard> createState() => _CustomNewscardState();
}

class _CustomNewscardState extends State<CustomNewscard> {
  @override
  Widget build(BuildContext context) {
    if (widget.isTopImage) {
      return Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: widget.height,
                width: double.infinity,
                child: widget.usingImage == false
                    ? Image.asset(
                        widget.noImageAsset,
                        fit: BoxFit.cover,
                      )
                    : Image.network(
                        widget.imageUrl!,
                        fit: BoxFit.cover,
                      ),
              ),
              Visibility(
                visible: !widget.onlyImage,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    decoration: BoxDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: widget.onTap,
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  util.limitString(widget.title, 50, "..."),
                                  style: AppTextStyles.titleMediumRegular,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        GestureDetector(
                          onTap: widget.onTap,
                          child: Row(
                            children: [
                              SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Text(
                                  util.limitString(
                                      util.parseHtmlString(widget.text) ?? "",
                                      100,
                                      "..."),
                                  style: AppTextStyles.bodyLargeRegular,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Icon(
                              FontAwesomeIcons.clock,
                              size: 14,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              widget.date,
                              style: AppTextStyles.bodyMediumRegular
                                  .copyWith(color: AppColors.grey),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Icon(
                              FontAwesomeIcons.comment,
                              size: 14,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              widget.commentCount.toString(),
                              style: AppTextStyles.bodyMediumRegular
                                  .copyWith(color: AppColors.grey),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            GestureDetector(
                              onTap: () {
                                widget.onLike();
                              },
                              child: Icon(
                                widget.isUserLike
                                    ? FontAwesomeIcons.solidHeart
                                    : FontAwesomeIcons.heart,
                                size: 14,
                                color: widget.isUserLike
                                    ? AppColors.red
                                    : AppColors.grey,
                              ),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              widget.likeCount.toString(),
                              style: AppTextStyles.bodyMediumRegular
                                  .copyWith(color: AppColors.grey),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ));
    }

    return Visibility(
      visible: !widget.onlyImage,
      child: Container(
        decoration: BoxDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: widget.onTap,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      util.limitString(widget.title, 50, "..."),
                      style: AppTextStyles.titleMediumRegular,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 5,
            ),
            GestureDetector(
              onTap: widget.onTap,
              child: Row(
                children: [
                  SizedBox(
                    height: Sizing.w130px,
                    width: Sizing.w130px,
                    child: widget.usingImage == false
                        ? Image.asset(
                            widget.noImageAsset,
                            fit: BoxFit.cover,
                          )
                        : Image.network(
                            widget.imageUrl!,
                            fit: BoxFit.cover,
                          ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Text(
                      util.limitString(
                          util.parseHtmlString(widget.text) ?? "", 80, "..."),
                      style: AppTextStyles.bodyLargeRegular,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Row(
              children: [
                Icon(
                  FontAwesomeIcons.clock,
                  size: 14,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  widget.date,
                  style: AppTextStyles.bodyMediumRegular
                      .copyWith(color: AppColors.grey),
                ),
                SizedBox(
                  width: 10,
                ),
                Icon(
                  FontAwesomeIcons.comment,
                  size: 14,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  widget.commentCount.toString(),
                  style: AppTextStyles.bodyMediumRegular
                      .copyWith(color: AppColors.grey),
                ),
                SizedBox(
                  width: 10,
                ),
                GestureDetector(
                  onTap: () {
                    widget.onLike();
                  },
                  child: Icon(
                    widget.isUserLike
                        ? FontAwesomeIcons.solidHeart
                        : FontAwesomeIcons.heart,
                    size: 14,
                    color: widget.isUserLike ? AppColors.red : AppColors.grey,
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  widget.likeCount.toString(),
                  style: AppTextStyles.bodyMediumRegular
                      .copyWith(color: AppColors.grey),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Divider()
          ],
        ),
      ),
    );
  }
}
