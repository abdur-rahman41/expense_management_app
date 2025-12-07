import 'package:flutter/material.dart';

class CommonLoading {
  static loading({Color? color, double? size, double? strok}) => Center(
    child: Container(
      height: size ?? 40,
      width: size ?? 40,
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation(
          color ?? Color(0xffec7e23),
        ),
        strokeWidth: strok ?? .7,
      ),
    ),
  );
}
