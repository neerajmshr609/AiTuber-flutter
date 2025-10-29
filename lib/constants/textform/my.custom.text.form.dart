import 'package:flutter/material.dart';

import '../color/color.asset.dart';
import '../textstyle/text.style.asset.dart';

class MyCustomTextFormHint extends StatelessWidget {
  final bool isValid;
  final String hintText;
  final String keyValue;
  final Widget? suffixIcon;
  final bool? obscureText;
  final int? maxLine;
  final Widget? sufflixStack;
  final TextEditingController? controller;
  final Widget? suffixWidget;

  final TextInputType? keyboardType;
  final Function(String) onChange;
  const MyCustomTextFormHint(
      {super.key,
      required this.isValid,
      required this.hintText,
      required this.onChange,
      required this.keyValue,
      this.keyboardType,
      this.suffixIcon,
      this.obscureText,
      this.suffixWidget,
      this.maxLine,
      this.controller,
      this.sufflixStack});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TextFormField(
          key: Key(keyValue),
          onChanged: onChange,
          maxLines: maxLine ?? 1,
          minLines: 1,
          controller: controller,
          obscureText: obscureText ?? false,
          keyboardType: keyboardType ?? TextInputType.text,
          decoration: InputDecoration(
              hintText: hintText,
              contentPadding: const EdgeInsets.only(bottom: 4.0),
              floatingLabelBehavior: FloatingLabelBehavior.never,
              suffixIcon: sufflixStack == null
                  ? Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 5.0),
                        child: suffixWidget ?? suffixIcon,
                      ),
                    )
                  : const SizedBox.shrink(),
              isCollapsed: true,
              suffixIconConstraints:
                  suffixWidget == null && sufflixStack == null
                      ? null
                      : const BoxConstraints.expand(width: 50, height: 20),
              hintStyle: MyTextStyle.body1.copyWith(
                  color: isValid
                      ? MyColor.otherDanger
                      : MyColor.neutralSecondaryText),
              border: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: isValid
                          ? MyColor.otherDanger
                          : MyColor.neutralDivider,
                      strokeAlign: 6)),
              enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: isValid
                          ? MyColor.otherDanger
                          : MyColor.neutralDivider,
                      strokeAlign: 6)),
              focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: isValid
                          ? MyColor.otherDanger
                          : MyColor.neutralDivider,
                      strokeAlign: 6))),
        ),
        sufflixStack != null
            ? Positioned(
                bottom: 6,
                right: 0,
                child: sufflixStack!,
              )
            : const SizedBox.shrink()
      ],
    );
  }
}

class MyCustomTextForm extends StatelessWidget {
  final bool isValid;
  final String hintText;
  final String keyValue;
  final Widget? suffixIcon;
  final bool? obscureText;
  final int? maxLine;
  final Widget? sufflixStack;
  final Widget? suffixWidget;
  final double? paddingRight;
  final String? initialData;
  final TextInputType? keyboardType;
  final Function(String) onChange;
  const MyCustomTextForm(
      {super.key,
      required this.isValid,
      required this.hintText,
      required this.onChange,
      required this.keyValue,
      this.keyboardType,
      this.suffixIcon,
      this.obscureText,
      this.suffixWidget,
      this.maxLine,
      this.sufflixStack,
      this.paddingRight,
      this.initialData});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TextFormField(
          key: Key(keyValue),
          onChanged: onChange,
          maxLines: maxLine ?? 1,
          minLines: 1,
          initialValue: initialData,
          obscureText: obscureText ?? false,
          keyboardType: keyboardType ?? TextInputType.text,
          decoration: InputDecoration(
              label: Align(
                heightFactor: 1,
                alignment: Alignment.bottomLeft,
                child: Text.rich(TextSpan(
                  text: hintText,
                  style: MyTextStyle.body1
                      .copyWith(color: MyColor.neutralSecondaryText),
                )),
              ),
              contentPadding: paddingRight != null
                  ? EdgeInsets.only(right: paddingRight! - 6, bottom: 6)
                  : const EdgeInsets.only(bottom: 6),
              floatingLabelBehavior: FloatingLabelBehavior.never,
              suffixIcon: sufflixStack == null
                  ? Align(
                      heightFactor: 2,
                      widthFactor: 1,
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 6.0),
                        child: suffixWidget ?? suffixIcon,
                      ),
                    )
                  : const SizedBox.shrink(),
              isCollapsed: true,
              suffixIconConstraints: suffixWidget != null
                  ? null
                  : const BoxConstraints.expand(width: 20, height: 20),
              hintStyle: MyTextStyle.body1.copyWith(
                  color: isValid
                      ? MyColor.otherDanger
                      : MyColor.neutralSecondaryText),
              border: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: isValid
                          ? MyColor.otherDanger
                          : MyColor.neutralDivider,
                      strokeAlign: 6)),
              enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: isValid
                          ? MyColor.otherDanger
                          : MyColor.neutralDivider,
                      strokeAlign: 6)),
              focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: isValid
                          ? MyColor.otherDanger
                          : MyColor.neutralDivider,
                      strokeAlign: 6))),
        ),
        sufflixStack != null
            ? Positioned(
                bottom: 6,
                right: 0,
                child: sufflixStack!,
              )
            : const SizedBox.shrink()
      ],
    );
  }
}

class MyCustomTextFormRequired extends StatelessWidget {
  final bool isValid;
  final bool isRequired;
  final String hintText;
  final String keyValue;
  final Widget? suffixIcon;
  final bool? obscureText;
  final int? maxLine;
  final TextInputType? keyboardType;
  final Function(String) onChange;
  final String? initialData;
  const MyCustomTextFormRequired(
      {super.key,
      required this.isValid,
      required this.hintText,
      required this.onChange,
      required this.keyValue,
      this.keyboardType,
      this.suffixIcon,
      this.obscureText,
      this.maxLine,
      this.isRequired = true,
      this.initialData});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: Key(keyValue),
      onChanged: onChange,
      maxLines: maxLine,
      initialValue: initialData,
      obscureText: obscureText ?? false,
      keyboardType: keyboardType ?? TextInputType.text,
      strutStyle: const StrutStyle(height: 1.5),
      decoration: InputDecoration(
          contentPadding: const EdgeInsets.only(bottom: 6),
          label: Align(
            heightFactor: 1,
            alignment: Alignment.bottomLeft,
            child: Text.rich(TextSpan(
                text: hintText,
                style: MyTextStyle.body1
                    .copyWith(color: MyColor.neutralSecondaryText),
                children: [
                  if (isRequired)
                    const TextSpan(
                        text: ' *', style: TextStyle(color: MyColor.primayMain))
                ])),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.never,
          suffixIcon: suffixIcon,
          isCollapsed: true,
          suffixIconConstraints:
              const BoxConstraints.expand(width: 20, height: 20),
          hintStyle: MyTextStyle.body1.copyWith(
              color:
                  isValid ? MyColor.otherDanger : MyColor.neutralSecondaryText),
          border: UnderlineInputBorder(
              borderSide: BorderSide(
                  color: isValid ? MyColor.otherDanger : MyColor.neutralDivider,
                  strokeAlign: 6)),
          enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                  color: isValid ? MyColor.otherDanger : MyColor.neutralDivider,
                  strokeAlign: 6)),
          focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                  color: isValid ? MyColor.otherDanger : MyColor.neutralDivider,
                  strokeAlign: 6))),
    );
  }
}
