import 'package:flutter/material.dart';
import 'package:newcairo/util/color_resources.dart';
import 'package:newcairo/util/dimensions.dart';
import 'package:newcairo/util/textStyle.dart';
import 'package:newcairo/view/baseWidget/my_bottom_sheet_drag_widget.dart';
import 'package:newcairo/localization/language_constrants.dart';

class ItemsBottomSheetListBuilder<T> extends StatefulWidget {
  const ItemsBottomSheetListBuilder({
    required this.items,
    required this.onItemSelected,
    this.initSelection,
    required this.title,
    this.subTitle,
    this.onSearch,
    required this.isSelected,

    /// set how does you want to show your item text,
    ///
    /// i.e: when select [WorkTime] show `"${e.from} - ${e.to}"`.
    required this.selectedItemTitle,
    this.centerItemTitle,
    this.leading,
    this.itemExtent = 50,
    this.itemPadding = const EdgeInsets.symmetric(
      horizontal: Dimensions.PADDING_SIZE_LARGE,
      vertical: Dimensions.PADDING_SIZE_DEFAULT,
    ),
    this.onClear,
    this.backWhenSelect = true,
  });

  final List<T> items;
  final T? initSelection;
  final void Function(T value) onItemSelected;
  final String title;
  final String? subTitle;
  final String Function(T value) selectedItemTitle;
  final Widget Function(T value)? leading;
  final List<T> Function(String value)? onSearch;
  final bool Function(T item, T? selected) isSelected;
  final void Function()? onClear;
  final bool? centerItemTitle;
  final double itemExtent;
  final EdgeInsets itemPadding;
  final bool backWhenSelect;

  @override
  State<ItemsBottomSheetListBuilder<T>> createState() => _ItemsBottomSheetListBuilderState<T>();
}

class _ItemsBottomSheetListBuilderState<T> extends State<ItemsBottomSheetListBuilder<T>> {
  late T? _selected = widget.initSelection;
  late ScrollController _scrollController;
  late final double _itemExtent = widget.itemExtent;
  late List<T> items = widget.items;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToSelectedItem();
    });
  }

  void _scrollToSelectedItem() {
    final selectedIndex = _selected != null ? items.indexOf(_selected as T) : -1;
    if(selectedIndex == -1) return;
    final index = selectedIndex != -1 ? selectedIndex : 2.5;
    final offset = index * _itemExtent;
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).viewInsets.bottom == 0 ? MediaQuery.of(context).size.height * 0.55 : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Dimensions.PADDING_SIZE_EXTRA_LARGE,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const MyBottomSheetDragWidget(),
            Text(
              widget.title,
                style: cairoRegular.copyWith(fontSize: Dimensions.FONT_SIZE_LARGE),
            ),
            if (widget.subTitle != null)
              Text(
                widget.subTitle!,
              ),
            const SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
            // search
            TextFormField(
              maxLines: 1,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.search,
              onChanged: _onSearch,
              decoration: InputDecoration(
                hintText: 'search_here'.tr(context),
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            const SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
            // content
            items.isNotEmpty
                ? Expanded(
                    child: ListView.builder(
                      controller: _scrollController,
                      itemExtent: _itemExtent,
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        // final isSelected = item == _selected;
                        final isSelected = widget.isSelected(item, _selected);
                        return GestureDetector(
                          onTap: () async {
                            setState(() {
                              _selected = item;
                              _scrollToSelectedItem();
                              widget.onItemSelected(item);
                            });

                            if (widget.backWhenSelect) {
                              await Future.delayed(const Duration(milliseconds: 300));
                              if (!context.mounted) return;
                              Navigator.pop(context);
                              FocusScope.of(context).unfocus();
                            }
                          },
                          child: Container(
                            width: double.maxFinite,
                            height: double.maxFinite,
                            padding: widget.itemPadding,
                            alignment: Alignment.center,
                            decoration: ShapeDecoration(
                              color: isSelected ? Theme.of(context).primaryColor.withOpacity(0.06) : null,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                if (widget.leading != null) ...[
                                  widget.leading!(item),
                                  const SizedBox(width: Dimensions.PADDING_SIZE_SMALL),
                                ],
                                Expanded(
                                  child: Text(
                                    widget.selectedItemTitle(item),
                                    style: cairoMedium.copyWith(
                                      fontSize: isSelected ? Dimensions.FONT_SIZE_DEFAULT + 1 : Dimensions.FONT_SIZE_DEFAULT - 1,
                                      color: ColorResources.getTextTitle(context).withOpacity(isSelected ? 1 : 0.6),
                                    ),
                                    textAlign: widget.centerItemTitle == true
                                        ? TextAlign.center
                                        : widget.centerItemTitle == false
                                            ? TextAlign.start
                                            : widget.leading != null
                                                ? TextAlign.start
                                                : TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  )
                : Expanded(
                    child: Center(
                      child: Text('no_items'.tr(context)),
                    ),
                  ),
            // cancel
            if (widget.onClear != null)
              Padding(
                padding: const EdgeInsets.only(
                  top: Dimensions.PADDING_SIZE_SMALL,
                ),
                child: GestureDetector(
                  onTap: () {
                    widget.onClear!.call();
                    Navigator.pop(context);
                  },
                  child: Text(
                    'clear'.tr(context),
                    style: cairoBold.copyWith(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: Dimensions.PADDING_SIZE_DEFAULT),
          ],
        ),
      ),
    );
  }

  void _onSearch(String value) {
    if (value.isNotEmpty) {
      setState(() {
        if (widget.onSearch != null) {
          items = widget.onSearch?.call(value.toLowerCase()) ?? <T>[];
        } else {
          items = widget.items.where((element) => widget.selectedItemTitle(element).toLowerCase().contains(value)).toList();
        }
      });
    } else {
      setState(() {
        items = widget.items;
      });
    }
  }
}
