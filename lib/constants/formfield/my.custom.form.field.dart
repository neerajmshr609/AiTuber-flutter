import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ivy_influencer/constants/color/color.asset.dart';
import 'package:ivy_influencer/constants/textstyle/text.style.asset.dart';

class MyCustomFormField extends StatelessWidget {
  final String? Function(String? text) validator;
  final bool isPass;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final TextEditingController editingController;
  final String? hintText;
  final TextStyle? hintStyle;
  final InputDecoration? decoration;
  final FocusNode? focusNode;
  final TextStyle? style;
  final bool errorTop;
  final int? maxLength;
  final TextInputType? keyboardType;
  final AutovalidateMode? autovalidateMode;
  final Function(String)? onChanged;
  final TextStyle? helperStyle;
  final List<TextInputFormatter>? inputFormatters;

  const MyCustomFormField({
    super.key,
    required this.validator,
    this.isPass = false,
    this.prefixWidget,
    this.suffixWidget,
    this.keyboardType,
    required this.editingController,
    this.hintText,
    this.errorTop = true,
    this.hintStyle,
    this.maxLength,
    this.decoration,
    this.focusNode,
    this.style,
    this.autovalidateMode,
    this.onChanged,
    this.helperStyle,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      autovalidateMode: autovalidateMode ?? AutovalidateMode.onUserInteraction,
      validator: validator,
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (state.hasError && errorTop)
              Text(
                state.errorText ?? "",
                style: const TextStyle(
                    color: Color(0xffea0d36),
                    fontSize: 10,
                    fontWeight: FontWeight.w700),
              ),
            const SizedBox(
              height: 3,
            ),
            TextFormField(
                inputFormatters: inputFormatters,
                focusNode: focusNode,
                keyboardType: keyboardType ?? TextInputType.visiblePassword,
                obscureText: isPass,
                maxLength: maxLength,
                maxLengthEnforcement:
                    MaxLengthEnforcement.truncateAfterCompositionEnds,
                controller: editingController,
                style: style,
                decoration: decoration ??
                    InputDecoration(
                        helperStyle: helperStyle,
                        hintText: hintText ?? "Custom Name",
                        hintStyle: hintStyle,
                        fillColor:
                            state.hasError ? MyColor.fieldDanger : Colors.white,
                        filled: true,
                        suffixIcon: suffixWidget != null
                            ? Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: suffixWidget,
                              )
                            : null,
                        suffixIconConstraints: suffixWidget != null
                            ? const BoxConstraints.expand(height: 20, width: 40)
                            : null,
                        prefixIcon: prefixWidget != null
                            ? Padding(
                                padding: const EdgeInsets.only(
                                    top: 4, left: 8, right: 8),
                                child: prefixWidget,
                              )
                            : null,
                        prefixIconConstraints: prefixWidget != null
                            ? const BoxConstraints.expand(height: 20, width: 40)
                            : null,
                        isCollapsed: true,
                        contentPadding: EdgeInsets.only(
                            left: prefixWidget != null ? 10 : 17,
                            right: 10,
                            top: 15,
                            bottom: 15),
                        border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: state.hasError
                                    ? MyColor.otherDanger
                                    : const Color(0xffbbbbbb),
                                width: 1),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10))),
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: state.hasError
                                    ? MyColor.otherDanger
                                    : const Color(0xffbbbbbb),
                                width: 1),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10))),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: state.hasError
                                    ? MyColor.otherDanger
                                    : const Color(0xffbbbbbb),
                                width: 1),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(10)))),
                onChanged: (value) {
                  if (onChanged == null) {
                    return state.didChange(value);
                  } else {
                    state.didChange(value);
                    onChanged!(value);
                  }
                }),
            if (state.hasError && !errorTop) ...[
              const SizedBox(
                height: 3,
              ),
              Text(
                state.errorText ?? "",
                style: const TextStyle(
                    color: Color(0xffea0d36),
                    fontSize: 10,
                    fontWeight: FontWeight.w700),
              )
            ],
          ],
        );
      },
    );
  }
}

class MyCustomFormFieldWithTitle extends StatelessWidget {
  final String? Function(String? text) validator;
  final String title;
  final Widget? widgetTitle;
  final bool isPass;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final TextEditingController editingController;
  final String? hintText;
  final TextStyle? hintStyle;
  final TextStyle? titleStyle;
  final Function(String)? onChanged;
  final int? maxLength;
  final TextStyle? helperStyle;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;

  const MyCustomFormFieldWithTitle({
    super.key,
    required this.validator,
    required this.title,
    this.isPass = false,
    this.prefixWidget,
    this.widgetTitle,
    this.suffixWidget,
    required this.editingController,
    this.hintText,
    this.hintStyle,
    this.titleStyle,
    this.onChanged,
    this.maxLength,
    this.helperStyle,
    this.inputFormatters,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widgetTitle ??
            Text(
              title,
              style: titleStyle ??
                  MyTextStyle.title1.copyWith(
                    color: Colors.white,
                  ),
            ),
        const SizedBox(
          height: 5,
        ),
        MyCustomFormField(
          hintText: hintText,
          validator: validator,
          isPass: isPass,
          prefixWidget: prefixWidget,
          suffixWidget: suffixWidget,
          editingController: editingController,
          onChanged: onChanged,
          maxLength: maxLength,
          helperStyle: helperStyle,
          inputFormatters: inputFormatters,
          keyboardType: keyboardType,
        ),
      ],
    );
  }
}
