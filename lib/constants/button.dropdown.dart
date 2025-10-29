import 'package:collection/collection.dart' show IterableExtension;
import 'package:flutter/material.dart';

class ButtonDropdown<T> extends StatelessWidget {
  final String hintText;
  final Color textColor;
  final Color splashColor;
  final double fontSize;
  final List<T>? items;
  final Function(T value) callback;
  final T selectedItem;
  final List<DropdownMenuItem<T>>? childs;

  const ButtonDropdown({
    super.key,
    this.splashColor = Colors.blueGrey,
    this.fontSize = 16,
    this.textColor = Colors.white,
    this.hintText = '',
    this.items = const [],
    required this.callback,
    required this.selectedItem,
    this.childs,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 15, right: 5, top: 5, bottom: 5),
      height: 38,
      decoration: BoxDecoration(
          color: Colors.white, border: Border.all(color: Colors.grey), borderRadius: const BorderRadius.all(Radius.circular(10.0))),
      child: DropdownButton<T>(
        value: selectedItem != null ? items!.firstWhereOrNull((element) => element == selectedItem) : null,
        onChanged: (T? value) {
          if (value == null) return;
          callback(value);
        },
        items: childs,
        hint: Text(
          hintText,
        ),
        underline: const SizedBox(),
        dropdownColor: Colors.white,
        focusColor: Colors.white,
        padding: EdgeInsets.zero,
        isExpanded: true,
        icon: const Icon(
          Icons.arrow_drop_down,
          color: Colors.black,
        ),
      ),
    );
  }
}
