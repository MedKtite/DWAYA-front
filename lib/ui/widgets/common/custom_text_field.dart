import 'package:dwaya/providers/theme_mode_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

InputDecoration inputDecoration(String hintText, AppThemeMode themeMode) {
  return InputDecoration(
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: themeMode.borderColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: themeMode.primaryTextColor, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: themeMode.errorColor, width: 1.0),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: themeMode.errorColor, width: 1.5),
    ),
    hintText: hintText,
    hintStyle: GoogleFonts.inter(
      color: themeMode.secondaryTextColor,
      fontWeight: FontWeight.w400,
      fontSize: 12,
    ),
    fillColor: themeMode.cardColor,
    filled: true,
  );
}

class CustomTextField extends ConsumerWidget {
  final String hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;
  final VoidCallback? onTap;
  final bool obscureText;
  final Widget? suffixIcon;
  final BoxConstraints? suffixIconConstraints;
  final Color? color;
  final Color? borderColor;
  final int? maxLines;
  final bool showLeftBorder;
  final bool showBorder;
  final bool readOnly;
  final ValueChanged<String>? onChanged;
  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? style;
  final FocusNode? focusNode;
  final InputDecoration? decoration;
  final TextAlign textAlign;
  final TextInputAction? textInputAction;
  final bool autofocus;
  final bool enabled;
  final ValueChanged<String>? onFieldSubmitted;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.keyboardType,
    this.validator,
    this.onTap,
    this.obscureText = false,
    this.suffixIcon,
    this.suffixIconConstraints,
    this.color,
    this.borderColor,
    this.maxLines,
    this.showLeftBorder = true,
    this.showBorder = true,
    this.readOnly = false,
    this.onChanged,
    this.contentPadding,
    this.style,
    this.focusNode,
    this.decoration,
    this.textAlign = TextAlign.start,
    this.textInputAction,
    this.autofocus = false,
    this.enabled = true,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return SizedBox(
      height: (maxLines != null && maxLines! > 1) ? null : 45,
      width: double.infinity,
      child: TextFormField(
        controller: controller,
        decoration: (decoration ?? inputDecoration(hintText, themeMode)).copyWith(
          suffixIcon: suffixIcon,
          suffixIconConstraints: suffixIcon != null
              ? (suffixIconConstraints ??
                    const BoxConstraints(maxHeight: 40, minHeight: 40))
              : suffixIconConstraints,
          filled: color != null || !showBorder,
          fillColor: color ?? (showBorder ? null : Colors.transparent),
          border: showBorder
              ? OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(
                    color: borderColor ?? themeMode.borderColor,
                    width: 1,
                  ),
                )
              : InputBorder.none,
          enabledBorder: showBorder ? null : InputBorder.none,
          focusedBorder: showBorder
              ? null
              : InputBorder.none,
          contentPadding: contentPadding ??
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          isDense: true,
        ),
        onTap: onTap,
        style: style ??
            Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: themeMode.secondaryTextColor,
              fontWeight: FontWeight.w500,
            ),
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        maxLines: maxLines ?? 1,
        readOnly: readOnly,
        onChanged: onChanged,
        focusNode: focusNode,
        textAlign: textAlign,
        textInputAction: textInputAction,
        autofocus: autofocus,
        enabled: enabled,
        onFieldSubmitted: onFieldSubmitted,
      ),
    );
  }
}
