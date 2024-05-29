import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:newcairo/util/color_resources.dart';
import 'package:newcairo/util/dimensions.dart';

class MainTextField extends StatefulWidget {
  const MainTextField({
    this.isPassword = false,
    this.icon,
    this.prefixIcon,
    this.iconSpace = false,
    this.labelText,
    this.hintText,
    this.errorText,
    this.controller,
    this.validator,
    this.onSubmitted,
    this.keyboardType,
    this.required = false,
    this.maxLines = 1,
    this.minLines,
    this.enabled = true,
    this.inputFormatters,
    this.textInputAction,
    this.padding = const EdgeInsetsDirectional.only(
      top: Dimensions.PADDING_SIZE_DEFAULT,
    ),
    this.suffixIcon,
    this.suffix,
    this.maxLength,
    this.prefix,
    this.onChanged,
    this.autoValidateMode,
    this.initialValue,
    this.filled = false,
    this.fillColor,
    this.focusNode,
    this.labelStyle,
  });

  final bool isPassword;
  final IconData? icon;
  final Widget? prefixIcon;

  /// replace icon with space
  final bool iconSpace;
  final String? labelText;
  final String? hintText;
  final String? errorText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String?)? onSubmitted;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool required;
  final int? maxLines;
  final int? minLines;
  final bool enabled;
  final List<TextInputFormatter>? inputFormatters;
  final EdgeInsetsGeometry padding;
  final Widget? suffixIcon;
  final Widget? suffix;
  final int? maxLength;
  final Widget? prefix;
  final void Function(String)? onChanged;
  final AutovalidateMode? autoValidateMode;
  final String? initialValue;
  final bool filled;
  final Color? fillColor;
  final FocusNode? focusNode;
  final TextStyle? labelStyle;

  @override
  State<MainTextField> createState() => _MainTextFieldState();
}

class _MainTextFieldState extends State<MainTextField> {
  late bool _hidePassword;

  void changeObscureText() {
    setState(() {
      _hidePassword = !_hidePassword;
    });
  }

  @override
  void initState() {
    super.initState();
    _hidePassword = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding,
      child: TextFormField(
        style: TextStyle(
          color: ColorResources.getTextTitle(context),
        ),
        onTapOutside: (pointer){
          FocusScope.of(context).unfocus();
        },
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(
              color: ColorResources.getTextTitle(context),
              width: 1.5,
            ),
          ),
          focusedBorder:  OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(
              color: Theme.of(context).primaryColor,
              width: 2,
            ),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Theme.of(context).primaryColor),
            borderRadius: BorderRadius.all(
              Radius.circular(5),
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.5,
            ),
          ),
          icon: widget.icon != null || widget.iconSpace
              ? Icon(
                  widget.icon,
                  color: Theme.of(context).primaryColor,
                  size: widget.iconSpace ? 25 : 0,
                )
              : null,
          errorText: widget.errorText,
          errorMaxLines: 2,
          filled: widget.filled,
          fillColor: widget.fillColor,
          hintText: widget.hintText,
          // hintStyle: const TextStyle(
          //   color: kPrimaryLightColor,
          // ),
          enabled: widget.enabled,
          labelText: widget.labelText,
          labelStyle: widget.labelStyle,
          contentPadding: const EdgeInsets.symmetric(
            vertical: Dimensions.PADDING_SIZE_DEFAULT,
            horizontal: Dimensions.PADDING_SIZE_DEFAULT,
          ),
          prefixIcon: widget.prefixIcon,
          // prefixIconConstraints: BoxConstraints(
          //   maxHeight: 100,
          //   maxWidth: 100,
          // ),
          prefix: widget.prefix,
          suffix: widget.suffix,
          suffixIcon: widget.suffixIcon,
          counter: const SizedBox(),
        ),
        controller: widget.controller,
        focusNode: widget.focusNode,
        obscureText: _hidePassword,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        validator: widget.validator,
        inputFormatters: widget.inputFormatters,
        onFieldSubmitted: widget.onSubmitted,
        textAlign: TextAlign.start,
        autovalidateMode: widget.autoValidateMode,
        textAlignVertical: TextAlignVertical.center,
        maxLength: widget.maxLength,
        onChanged: widget.onChanged,
        initialValue: widget.initialValue,
      ),
    );
  }
}
