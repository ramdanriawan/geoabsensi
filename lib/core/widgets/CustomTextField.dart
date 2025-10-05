import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:geoabsensi/infrastructure/services/theme_service.dart';
import 'package:geoabsensi/infrastructure/theme/Sizing.dart';
import 'package:geoabsensi/infrastructure/theme/color_scheme.dart';

class CustomTextField {
  var themeService = Get.put(ThemeService());

  static Container text(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container textWithsuffixIcon(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged,
      required Function() sufficIconOnTap}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          suffixIcon: GestureDetector(
              onTap: () {
                sufficIconOnTap();
                            },
              child: Icon(Icons.check)),
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container textReadOnly(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged,
      Function()? onTap}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        onChanged: onChanged,
        readOnly: true,
        onTap: onTap,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container number(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        keyboardType: TextInputType.numberWithOptions(signed: true),
        inputFormatters: [
          LengthLimitingTextInputFormatter(12),
          FilteringTextInputFormatter.digitsOnly,
        ],
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container email(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        keyboardType: TextInputType.emailAddress,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container emailReadOnly(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        keyboardType: TextInputType.emailAddress,
        onChanged: onChanged,
        readOnly: true,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static TextEditingController nameEditingController = TextEditingController();

  static Container name(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        keyboardType: TextInputType.name,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container datetime(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        keyboardType: TextInputType.datetime,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container time(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        onTap: () async {
          var time = await showTimePicker(
              context: Get.context!,
              initialTime: TimeOfDay(hour: 8, minute: 0));

          if (time != null) {
            editingController.text = time.toString();
          }
        },
        readOnly: true,
        controller: editingController,
        keyboardType: TextInputType.datetime,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container dateBirth(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        readOnly: true,
        onTap: () async {
          var selectedDate = await showDatePicker(
            context: Get.context!,
            initialDate: DateTime(DateTime.now().year - 10),
            firstDate: DateTime(DateTime.now().year - 100),
            lastDate: DateTime(DateTime.now().year - 10),
          );

          if (selectedDate != null) {
            editingController.text = selectedDate.toString().substring(0, 10);
          }
        },
        onChanged: onChanged,
        decoration: InputDecoration(
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            hintText: text,
            hintStyle: GoogleFonts.montserrat(
                fontSize: Sizing.f14px,
                fontWeight: FontWeight.w600,
                color: AppColors.grey.shade400),
            suffixIconColor: AppColors.grey,
            suffixIcon: Icon(Icons.calendar_month)),
      ),
    );
  }

  static Container dateOpen(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        readOnly: true,
        onTap: () async {
          var selectedDate = await showDatePicker(
            context: Get.context!,
            initialDate: DateTime.now(),
            firstDate: DateTime.now(),
            lastDate: DateTime(DateTime.now().year, DateTime.now().day + 30),
          );

          if (selectedDate != null) {
            editingController.text = selectedDate.toString().substring(0, 10);
          }
        },
        onChanged: onChanged,
        decoration: InputDecoration(
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            hintText: text,
            hintStyle: GoogleFonts.montserrat(
                fontSize: Sizing.f14px,
                fontWeight: FontWeight.w600,
                color: AppColors.grey.shade400),
            suffixIconColor: AppColors.grey,
            suffixIcon: Icon(Icons.calendar_month)),
      ),
    );
  }

  static Container dateClose(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        readOnly: true,
        onTap: () async {
          var selectedDate = await showDatePicker(
            context: Get.context!,
            initialDate: DateTime.now().add(Duration(days: 1)),
            firstDate: DateTime.now().add(Duration(days: 1)),
            lastDate: DateTime.now().add(Duration(days: 180)),
          );

          if (selectedDate != null) {
            editingController.text = selectedDate.toString().substring(0, 10);
          }
        },
        onChanged: onChanged,
        decoration: InputDecoration(
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            hintText: text,
            hintStyle: GoogleFonts.montserrat(
                fontSize: Sizing.f14px,
                fontWeight: FontWeight.w600,
                color: AppColors.grey.shade400),
            suffixIconColor: AppColors.grey,
            suffixIcon: Icon(Icons.calendar_month)),
      ),
    );
  }

  static Container phone(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        keyboardType: TextInputType.phone,
        onChanged: onChanged,
        inputFormatters: [LengthLimitingTextInputFormatter(13)],
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container url(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        keyboardType: TextInputType.url,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container multiline(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        keyboardType: TextInputType.multiline,
        minLines: null,
        maxLines: 3,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container multiline5(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: editingController,
        keyboardType: TextInputType.multiline,
        minLines: null,
        maxLines: 5,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container textWithDefaultValue(
      {required String text,
      required String defaultValue,
      required Function(String text) onChanged}) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: TextField(
        controller: TextEditingController()..text = defaultValue,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          hintText: text,
          hintStyle: GoogleFonts.montserrat(
              fontSize: Sizing.f14px,
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade400),
        ),
      ),
    );
  }

  static Container password(
      {required String text,
      required TextEditingController editingController,
      required Function(String text) onChanged}) {
    RxBool showPassword = false.obs;

    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey.shade400),
          borderRadius: BorderRadius.circular(Sizing.r12px)),
      height: Sizing.h54px,
      padding: EdgeInsets.symmetric(horizontal: Sizing.w16px),
      child: Obx(
        () => TextField(
          controller: editingController,
          onChanged: onChanged,
          obscureText: !showPassword.value,
          inputFormatters: [LengthLimitingTextInputFormatter(30)],
          decoration: InputDecoration(
            suffixIcon: Obx(
              () {
                if (showPassword.value) {
                  return GestureDetector(
                    onTap: () {
                      showPassword.value = false;
                      showPassword.refresh();
                    },
                    child: Icon(
                      FontAwesomeIcons.eye,
                      size: 18,
                    ),
                  );
                }

                return GestureDetector(
                  onTap: () {
                    showPassword.value = true;
                    showPassword.refresh();
                  },
                  child: Icon(
                    FontAwesomeIcons.eyeSlash,
                    size: 18,
                  ),
                );
              },
            ),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            hintText: text,
            hintStyle: GoogleFonts.montserrat(
                fontSize: Sizing.f14px,
                fontWeight: FontWeight.w600,
                color: AppColors.grey.shade400),
          ),
        ),
      ),
    );
  }
}
