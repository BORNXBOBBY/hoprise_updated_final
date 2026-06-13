import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    Key? key,
    this.onChanged,
    this.maxline,
    this.expand = false,
    this.fillColor = true,
    this.filledColor,
    this.inputType = TextInputType.text,
    this.length,
    this.validator,
    this.hintText = "",
    this.value,
    this.iconData,
    this.autoFocus = false,
    this.enabled = true,
    this.suffix,
    this.autofillHints = const [],
    this.inputFormatter = const [],
    this.successIconData,
    this.autoValidateMode,
    this.controller,
    this.isBorder = false,
    this.obscureText = false,
    this.onFieldSubmitted,
  }) : super(key: key);

  final void Function(String value)? onChanged;
  final void Function(String value)? onFieldSubmitted;
  final bool enabled;
  final bool obscureText;
  final bool expand;
  final bool fillColor;
  final Color? filledColor;
  final TextInputType inputType;
  final int? length;
  final String? Function(String?)? validator;
  final String hintText;
  final int? maxline;
  final IconData? iconData;
  final IconData? successIconData;
  final String? value;
  final List<String>? autofillHints;
  final Widget? suffix;
  final bool autoFocus;
  final bool isBorder;
  final List<TextInputFormatter> inputFormatter;
  final AutovalidateMode? autoValidateMode;
  final TextEditingController? controller;

  @override
  _CustomTextFormFieldState createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late FocusNode _focusNode;
  late bool isObscure;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    isObscure = widget.obscureText;
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextFormField(
      controller: widget.controller,
      autofillHints: widget.autofillHints,
      onChanged: (value) {
        widget.onChanged?.call(value);
        _focusNode.requestFocus();
      },
      autofocus: widget.autoFocus,
      enabled: widget.enabled,
      obscureText: isObscure,
      maxLength: widget.length,
      keyboardType: widget.inputType,
      autovalidateMode: widget.autoValidateMode,
      validator: widget.validator,
      expands: widget.expand,
      maxLines: widget.maxline ?? 1,
      initialValue: widget.value,
      inputFormatters: widget.inputFormatter,
      textInputAction: TextInputAction.done,
      focusNode: _focusNode,
      onFieldSubmitted: (value) {
        widget.onFieldSubmitted?.call(value);
        _focusNode.unfocus();
      },
      decoration: widget.enabled
          ? InputDecoration(
              prefixIcon: widget.iconData != null
                  ? Icon(
                      widget.iconData,
                      size: 24,
                      color: const Color(0xFF8189B0),
                    )
                  : null,
              suffixIcon: widget.obscureText
                  ? IconButton(
                      icon: Icon(
                        isObscure ? Icons.visibility_off : Icons.visibility,
                        color: const Color(0xFF8189B0),
                      ),
                      onPressed: () {
                        setState(() {
                          isObscure = !isObscure;
                        });
                      },
                    )
                  : widget.successIconData != null
                      ? Icon(
                          widget.successIconData,
                          color: Colors.green,
                          size: 24,
                        )
                      : widget.suffix,
              suffixIconColor: const Color(0xFF8189B0),
              isDense: true,
              labelText: widget.hintText,
              labelStyle: const TextStyle(
                color: Color(0xFF8189B0),
              ),
              filled: widget.fillColor,
              fillColor: Colors.white,
              counter: const SizedBox(),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.radius),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: widget.isBorder
                    ? const BorderSide(
                        color: Color(0xFF8189B0),
                      )
                    : BorderSide.none,
                borderRadius: BorderRadius.circular(AppTheme.radius),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: widget.isBorder
                    ? BorderSide(color: theme.colorScheme.primary)
                    : BorderSide.none,
                borderRadius: BorderRadius.circular(AppTheme.radius),
              ),
            )
          : InputDecoration(
              labelText: widget.hintText,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppTheme.radius),
                borderSide: BorderSide.none,
              ),
              filled: widget.fillColor,
              fillColor: Colors.white,
              isDense: true,
              counter: const SizedBox(),
              prefixIcon: widget.iconData != null
                  ? Icon(
                      widget.iconData,
                      size: 24,
                      color: const Color(0xFF8189B0),
                    )
                  : null,
              suffixIcon: widget.obscureText
                  ? IconButton(
                      icon: Icon(
                        isObscure ? Icons.visibility_off : Icons.visibility,
                        color: const Color(0xFF8189B0),
                      ),
                      onPressed: () {
                        setState(() {
                          isObscure = !isObscure;
                        });
                      },
                    )
                  : widget.successIconData != null
                      ? Icon(
                          widget.successIconData,
                          color: Colors.green,
                          size: 24,
                        )
                      : widget.suffix,
              suffixIconColor: const Color(0xFF8189B0),
            ),
    );
  }
}
