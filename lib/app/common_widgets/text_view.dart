
import 'package:expense_management_app/app/values/colors.dart';
import 'package:flutter/material.dart';

class CommonTextView {
  static textView({
    required String? text,
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    int? maxLine,
    FontStyle? fontStyle,
    TextDecoration? textDecoration,
  }) =>
      Text(
        text ?? '',
        textScaleFactor: 1.0,
        maxLines: maxLine ?? 1,
        style: TextStyle(
            fontSize: fontSize ?? 14,
            fontWeight: fontWeight ?? FontWeight.normal,
            color: color ?? AppColors.primaryColor,
            fontStyle: fontStyle ?? FontStyle.normal,
            decoration: textDecoration ?? TextDecoration.none),
        overflow: TextOverflow.ellipsis,
      );
}
