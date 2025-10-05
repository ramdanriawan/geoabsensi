import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText {
  static Text regular14(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }
  static Text regular10(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }
  static Text regular12(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium14(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold14(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text regular16(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight,

      ),
      overflow: textOverflow,
    );
  }

  static Text regular16Center(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.montserrat(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium16(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      key: Key("Text medium 16${DateTime.now()}"),
      style: GoogleFonts.montserrat(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold16(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text regular18(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium18(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium18Center(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
      textAlign: TextAlign.center,
    );
  }

  static Text bold18(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold18Center(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight,
      ),
      textAlign: TextAlign.center,
    );
  }

  static Text regular20(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium20(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold20(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text regular22(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium22(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold22(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text regular24(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium24(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold24(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text regular26(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 26,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium26(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 26,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold26(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text regular28(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 28,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium28(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold28(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text regular30(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 30,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium30(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 30,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold30(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text regular32(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 32,
          fontWeight: FontWeight.w500,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text medium32(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }

  static Text bold32(String text, Color? color, {double? lineHeight, TextOverflow? textOverflow}) {
    return Text(
      text,
      style: GoogleFonts.montserrat(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: color,
          height: lineHeight),
      overflow: textOverflow,
    );
  }
}
