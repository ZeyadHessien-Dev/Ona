// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:newcairo/util/textStyle.dart';
import '../../util/color_resources.dart';
import '../../util/responsive.dart';

void showCustomSnackBar(String message, BuildContext context, {bool isError = true}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: Duration(seconds: 2),
      dismissDirection: DismissDirection.down,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.only(
        // bottom: height(context) - height(context)*0.22,
        bottom: 20,
        right: 20,
        left: 20,
      ),
      backgroundColor: isError ? ColorResources.RED : ColorResources.GREEN,
      content: Text(
        message,
        textAlign: TextAlign.center,
        style: cairoBold,
      ),
    ),
  );
}
