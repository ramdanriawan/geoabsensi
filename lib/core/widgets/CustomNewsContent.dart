import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:geoabsensi/core/helpers/util.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

class CustomNewscontent extends StatefulWidget {
  final String title;
  final String date;
  final String text;

  const CustomNewscontent({
    super.key,
    required this.title,
    required this.date,
    required this.text,
  });

  @override
  State<CustomNewscontent> createState() => _CustomNewscontentState();
}

class _CustomNewscontentState extends State<CustomNewscontent> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: AppTextStyles.titleLargeBold,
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
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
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
                  textStyle: AppTextStyles.bodyLargeRegular.copyWith(),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}
