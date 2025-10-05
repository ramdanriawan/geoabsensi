import 'package:flutter/material.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';
import 'package:geoabsensi/infrastructure/theme/text_style.dart';
import 'package:get/get.dart';

class CustomMenuSelection extends StatefulWidget {
  Function(dynamic selected) callback;
  List<CustomSelectionMenuItem> types;
  String buttonString;
  bool disableChanged;

  CustomMenuSelection(
      {super.key,
      required this.callback,
      required this.types,
      required this.buttonString,
      this.disableChanged = false});

  @override
  State<CustomMenuSelection> createState() => _CustomMenuSelectionState();
}

class _CustomMenuSelectionState extends State<CustomMenuSelection> {
  void selectBreakType(CustomSelectionMenuItem type) {
    if (widget.disableChanged) {
      return;
    }

    for (var e in widget.types) {
      e.isSelected = false;
    }

    type.isSelected = true;

    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 16),
              GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.2,
                  children: widget.types.map((type) {
                    return GestureDetector(
                      onTap: () => selectBreakType(type),
                      child: Container(
                        decoration: BoxDecoration(
                          color: type.isSelected
                              ? AppColors.primaryTheme.shade100
                              : Colors.grey.shade100,
                          border: Border.all(
                            color: type.isSelected
                                ? AppColors.primaryTheme
                                : Colors.grey.shade300,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: EdgeInsets.all(12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(type.icon,
                                size: 36,
                                color: type.isSelected
                                    ? AppColors.primaryTheme
                                    : Colors.grey.shade800),
                            SizedBox(height: 8),
                            Text(
                              type.name,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: type.isSelected
                                    ? AppColors.primaryTheme
                                    : Colors.grey.shade800,
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    widget.callback(
                      widget.types.firstWhereOrNull((e) => e.isSelected)?.id,
                    );
                  },
                  icon: Icon(Icons.play_arrow),
                  label: Text(
                    widget.buttonString,
                    style: AppTextStyles.titleLargeBold,
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppColors.primaryTheme,
                    foregroundColor: Colors.white,
                    textStyle:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomSelectionMenuItem {
  final dynamic id;
  final String name;
  final IconData icon;
  bool isSelected;

  CustomSelectionMenuItem(
      {required this.id,
      required this.name,
      required this.icon,
      this.isSelected = false});
}
