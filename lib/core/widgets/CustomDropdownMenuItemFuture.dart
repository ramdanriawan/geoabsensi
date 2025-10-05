import 'package:dartz/dartz.dart' as dartz;
import 'package:flutter/material.dart';
import 'package:geoabsensi/app/data/local/models/user/custom_dropdown_item.dart';
import 'package:geoabsensi/core/domain/models/input_error_model.dart';
import 'package:geoabsensi/core/domain/models/response_model.dart';
import 'package:geoabsensi/core/widgets/CustomLoadingWidget.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';

class CustomDropdownMenuItemFuture<T> extends StatefulWidget {
  Future<
      dartz.Either<ResponseModel<InputErrorModel>,
          ResponseModel<List<CustomDropdownItem<T>>>>> future;

  Function(CustomDropdownItem item) onItemSelected;
  Function(CustomDropdownItem item) onItemLoaded;

  CustomDropdownMenuItemFuture({
    super.key,
    required this.future,
    required this.onItemLoaded,
    required this.onItemSelected,
  });

  @override
  State<CustomDropdownMenuItemFuture> createState() =>
      _CustomDropdownMenuItemFutureState();
}

class _CustomDropdownMenuItemFutureState
    extends State<CustomDropdownMenuItemFuture> {
  CustomDropdownItem? itemSelected;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: widget.future,
      builder: (context, snapshot) {
        if (snapshot.hasData &&
            snapshot.connectionState == ConnectionState.done) {
          return snapshot.data!.fold((ifLeft) {
            return Text(
              ifLeft.data!.getErrorsString(),
              style: AppTextStyles.bodyMediumRegular,
            );
          }, (ifRight) {
            var items = ifRight.data!;

            widget.onItemLoaded(items[0]);
            return DropdownButton<CustomDropdownItem>(
                value: itemSelected ?? items[0],
                // value: localeService.getCurrentLocale().toString(),
                isExpanded: true,
                items: items.map((e) {
                  return DropdownMenuItem(
                      value: e,
                      child: Text(
                        e.text ?? "",
                        style: AppTextStyles.titleSmallRegular,
                      ));
                }).toList(),
                onChanged: (value) {
                  var item = value as CustomDropdownItem;

                  itemSelected = item;

                  widget.onItemSelected(item);

                  setState(() {});
                });
          });
        }

        return CustomLoadingWidget(visibility: true);
      },
    );
  }
}
