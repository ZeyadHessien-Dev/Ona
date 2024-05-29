import 'package:flutter/material.dart';
import 'package:newcairo/util/dimensions.dart';

class MyBottomSheetDragWidget extends StatelessWidget {
  const MyBottomSheetDragWidget({
    this.padding = const EdgeInsets.only(
      top: Dimensions.PADDING_SIZE_DEFAULT,
      bottom: Dimensions.PADDING_SIZE_EXTRA_LARGE,
    ),
    this.color = Colors.grey,
  });

  final EdgeInsets padding;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        margin: padding,
        child: Container(
          height: 7,
          width: 45,
          decoration: ShapeDecoration(
            color: color,
            shape: const StadiumBorder(),
          ),
        ),
      ),
    );
  }
}
