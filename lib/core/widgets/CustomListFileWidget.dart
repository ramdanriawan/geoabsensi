import 'package:flutter/cupertino.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:responsive_screen_utils/responsive_screen_size_extension.dart';

class CustomListFileWidget extends StatefulWidget {
  List<String?> items;
  String title;
  void Function(dynamic item) onTap;

  CustomListFileWidget(
      {super.key,
      required this.title,
      required this.items,
      required this.onTap});

  @override
  State<CustomListFileWidget> createState() => _CustomListFileWidgetState();
}

class _CustomListFileWidgetState extends State<CustomListFileWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: Sizing.h6px),
      decoration: BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(
            width: 1,
            color: AppColors.grey
          )
        )
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 10.0.h,
          ),
          Text(
            widget.title,
            style: AppTextStyles.titleSmallBold,
          ),
          ListView.builder(
              shrinkWrap: true,
              primary: false,
              itemCount: widget.items.length,
              itemBuilder: (context, index) {
            var item = widget.items[index];

            if (item == null) {
              return SizedBox.shrink();
            }

            return GestureDetector(
              onTap: () {
                widget.onTap(item);
              },
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: Sizing.h6px),
                child: Text(
                  item,
                  style: AppTextStyles.bodySmallRegular
                      .copyWith(color: AppColors.primaryTheme),
                ),
              ),
            );
          })
        ],
      ),
    );
  }
}
