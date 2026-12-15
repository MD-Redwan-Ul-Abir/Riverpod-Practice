import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import '../config/app_colors.dart';
import '../extensions/extensions.dart';
import '../utils/utils.dart';

/// A styled [TextFormField] with optional asset prefix/suffix icons.
class InputTextField extends StatelessWidget {
  final String? initial;
  final String? hint;
  final FocusNode? focusNode;
  final String? prefixIcon;
  final String? suffixIcon;
  final Color? suffixColor;
  final Color? prefixColor;
  final VoidCallback? suffixOnTap;
  final bool isObscure;
  final bool readOnly;
  final int maxLines;
  final Color? fillColor;
  final TextInputType? textInputType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String?)? onSaved;
  final VoidCallback? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final double? textSize;

  const InputTextField({
    super.key,
    this.initial,
    this.hint,
    this.focusNode,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixColor,
    this.prefixColor,
    this.suffixOnTap,
    this.isObscure = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.fillColor,
    this.textInputType,
    this.controller,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.onTap,
    this.inputFormatters,
    this.textSize,
  });

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(width: 1, color: color),
      );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      inputFormatters: inputFormatters,
      textInputAction: TextInputAction.next,
      autocorrect: false,
      initialValue: initial,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      readOnly: readOnly,
      keyboardType: textInputType ?? TextInputType.text,
      validator: validator,
      onSaved: onSaved,
      focusNode: focusNode,
      onChanged: onChanged,
      onTap: onTap,
      obscureText: isObscure,
      controller: controller,
      cursorColor: AppColors.textColor,
      maxLines: maxLines,
      style: GoogleFonts.inter(
        color: AppColors.textColor,
        fontSize: textSize ?? 14.sp,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        hintText: hint,
        hintStyle: GoogleFonts.inter(
          fontSize: textSize ?? 14.sp,
          fontWeight: FontWeight.w400,
          color: AppColors.textColor.withOpacityValue(0.6),
        ),
        filled: true,
        fillColor: fillColor ?? AppColors.white,
        border: _border(AppColors.inputBorder),
        enabledBorder: _border(AppColors.inputBorder),
        focusedBorder: _border(AppColors.primary),
        errorBorder: _border(AppColors.error),
        focusedErrorBorder: _border(AppColors.error),
        prefixIcon: prefixIcon == null
            ? null
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Image.asset(
                  Utils.getIconPath(prefixIcon!),
                  width: 20,
                  height: 20,
                  color: prefixColor,
                ),
              ),
        suffixIcon: suffixIcon == null
            ? null
            : GestureDetector(
                onTap: suffixOnTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Image.asset(
                    Utils.getIconPath(suffixIcon!),
                    width: 20,
                    height: 20,
                    color: suffixColor,
                  ),
                ),
              ),
      ),
    );
  }
}
