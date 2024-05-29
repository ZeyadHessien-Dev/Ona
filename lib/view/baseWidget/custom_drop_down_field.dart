import 'package:flutter/material.dart';
import 'package:newcairo/util/color_resources.dart';
import 'package:newcairo/util/dimensions.dart';
import 'package:newcairo/view/baseWidget/bottom_sheet_shape.dart';
import 'package:newcairo/view/baseWidget/items_bottom_sheet_list_builder.dart';
import 'package:newcairo/view/baseWidget/main_text_field.dart';

class CustomDropDownField<T> extends StatefulWidget {
  const CustomDropDownField({
    required this.items,
    required this.initSelection,
    required this.onItemSelected,
    required this.title,
    this.subTitle,
    required this.selectedItemTitle,
    this.leading,
    this.onSearch,
    this.onClear,
    this.centerItemTitle,
    this.itemExtent = 50,
    this.itemContainerPadding = const EdgeInsets.symmetric(
      horizontal: Dimensions.PADDING_SIZE_LARGE,
      // vertical: Dimensions.PADDING_SIZE_EXTRA_SMALL,
    ),
    this.enabled = true,
    this.controller,
    this.backWhenSelect = true,
    this.validator,
    required this.hintText,
    this.labelText,
    this.prefixIcon,
    required this.isSelected,
  });

  final List<T> items;
  final T? initSelection;
  final void Function(T value) onItemSelected;
  final String title;
  final String? subTitle;
  final String Function(T value) selectedItemTitle;
  final Widget Function(T value)? leading;
  final List<T> Function(String value)? onSearch;
  final void Function()? onClear;
  final bool? centerItemTitle;
  final double itemExtent;
  final EdgeInsets itemContainerPadding;
  final bool backWhenSelect;

  // text field parameters
  final bool enabled;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final String hintText;
  final String? labelText;
  final Widget? prefixIcon;
  final bool Function(T item, T? selected) isSelected;

  @override
  State<CustomDropDownField<T>> createState() => _CustomDropDownFieldState<T>();
}

class _CustomDropDownFieldState<T> extends State<CustomDropDownField<T>> {
  late final controller = widget.controller ?? TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    late final String initialTextValue = widget.initSelection != null ? widget.selectedItemTitle(widget.initSelection as T) : '';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.text = initialTextValue;
    });

    return GestureDetector(
      onTap: widget.enabled
          ? () {
              _selectItem(context);
            }
          : null,
      child: MainTextField(
        controller: controller,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.enabled ? const Icon(Icons.arrow_drop_down, color: Colors.black87) : null,
        padding: const EdgeInsets.symmetric(
          horizontal: Dimensions.PADDING_SIZE_DEFAULT,
          // vertical: Dimensions.PADDING_SIZE_SMALL,
        ),
        hintText: widget.hintText,
        labelText: widget.labelText,
        labelStyle: const TextStyle(
          color: ColorResources.HINT_TEXT_COLOR,
        ),
        iconSpace: false,
        filled: true,
        fillColor: widget.enabled ? Colors.white : Colors.grey.withOpacity(0.25),
        enabled: false,
        validator: widget.validator,
      ),
    );
  }

  Future<void> _selectItem(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      shape: MyBottomSheetShape(),
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      builder: (context) {
        return ItemsBottomSheetListBuilder<T>(
          items: widget.items,
          initSelection: widget.initSelection,
          onItemSelected: (item) {
            setState(() {
              widget.onItemSelected.call(item);
              controller.text = widget.selectedItemTitle(item);
            });
          },
          isSelected: widget.isSelected,
          title: widget.title,
          subTitle: widget.subTitle,
          selectedItemTitle: widget.selectedItemTitle,
          leading: widget.leading,
          onSearch: widget.onSearch,
          centerItemTitle: widget.centerItemTitle,
          itemExtent: widget.itemExtent,
          itemPadding: widget.itemContainerPadding,
          backWhenSelect: widget.backWhenSelect,
          onClear: widget.onClear != null
              ? () {
                  setState(() {
                    controller.clear();
                    widget.onClear?.call();
                  });
                }
              : null,
        );
      },
    );
    if (!context.mounted) return;
    FocusScope.of(context).unfocus();
  }
}
