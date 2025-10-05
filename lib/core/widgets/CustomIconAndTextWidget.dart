import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:responsive_screen_utils/responsive_screen_size_extension.dart';

class CustomIconAndTextWidget extends StatefulWidget {
  IconData icon;
  double iconSize;
  String text;
  double space;
  double marginRight;
  bool visible;

  CustomIconAndTextWidget(
      {super.key,
      required this.icon,
      required this.text,
      this.space = 5.0,
      this.visible = true,
      this.marginRight = 5.0,
      this.iconSize = 14.0,
      });

  @override
  State<CustomIconAndTextWidget> createState() =>
      _CustomIconAndTextWidgetState();
}

class _CustomIconAndTextWidgetState extends State<CustomIconAndTextWidget> {
  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: widget.visible,
      child: Row(
        children: [
          Icon(
            widget.icon,
            size: widget.iconSize,
          ),
          SizedBox(
            width: widget.space.w,
          ),
          Text(
            widget.text,
            style:
                AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey),
          ),
          SizedBox(
            width: widget.marginRight.w,
          )
        ],
      ),
    );
  }
}
