import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class FlagWidget {
  static void success(String message) {
    _toast(
      message: message,
      backgroundColor: Colors.green,
    );
  }

  static void error(String message) {
    _toast(
      message: message,
      backgroundColor: Colors.red,
    );
  }

  static void _toast({
    required String message,
    required Color backgroundColor,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 3,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 14.sp,
    );
  }
}
