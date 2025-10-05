
import 'package:expense_management_app/app/values/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonInputField {
  static inputField(
      {
         bool? focusBorder=false,
        required TextEditingController controller,
        required String hint,
        TextInputType? inputType,
        Widget? suffixIcon,
        Widget? prefixIcon,
        bool? isObSecure,
        FocusNode? focusNode,
        bool? autoFocus,
        Function()? onTap,
        bool? enable,
        bool? readOnly,
        int? maxLine,
        Function(String value)? onChange}) =>
      Container(
        height: maxLine == null ? 45 : 45.0 * 2,
        padding: EdgeInsets.only(
          left: 12,
          right: 8,
        ),
        decoration: BoxDecoration(
             color: focusBorder == true ?  Colors.white.withOpacity(0.6) : Color(0xFFF5F6F7),
            // color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: focusBorder == true ? Colors.blue :  AppColors.onSurfaceColor.withOpacity(.1),
              width: 1,
            ),
            // boxShadow: [
            //   // BoxShadow(
            //   //   color: AppColors.onSurfaceColor.withOpacity(0.1),
            //   //   blurRadius: 4,
            //   //   spreadRadius: 1,
            //   //   offset: Offset.zero,
            //   // )
            // ]
        ),
        child: Row(
          children: [
            prefixIcon ?? Container(),
            SizedBox(width:4,),
            Expanded(
              child: TextField(
                onChanged: onChange,
                controller: controller,
                keyboardType: inputType ?? TextInputType.name,
                obscureText: isObSecure ?? false,
                autofocus: autoFocus ?? false,
                onTap: onTap,
                enabled: enable,
                focusNode: focusNode,
                readOnly: readOnly ?? false,
                maxLines: maxLine ?? 1,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: TextStyle(
                      color: AppColors.onSurfaceColor.withOpacity(.4),
                      fontSize: 12
                  ),
                  // contentPadding: EdgeInsets.only(bottom: 8),
                ),
              ),
            ),
            suffixIcon ?? Container(),

          ],
        ),
      );
}