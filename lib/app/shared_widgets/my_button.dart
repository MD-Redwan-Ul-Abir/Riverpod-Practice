import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/app_colors.dart';

/// A flexible, gradient-capable button with a built-in loading state.
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPress;
  final double? height;
  final double? width;
  final Color textColor;
  final Color? boxColor;
  final double? fontSize;
  final double? radius;
  final FontWeight? weight;
  final BoxBorder? boxBorder;
  final Gradient? gradient;
  final List<BoxShadow>? boxShadow;
  final Widget? leadingIcon;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPress,
    this.textColor = Colors.white,
    this.boxColor,
    this.height,
    this.width,
    this.fontSize,
    this.radius,
    this.weight,
    this.boxBorder,
    this.gradient,
    this.boxShadow,
    this.leadingIcon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPress == null || isLoading;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isDisabled ? null : onPress,
        borderRadius: BorderRadius.circular(radius ?? 16),
        child: Opacity(
          opacity: isDisabled ? 0.6 : 1.0,
          child: Container(
            width: width,
            height: height ?? 50,
            decoration: BoxDecoration(
              color: gradient == null ? (boxColor ?? AppColors.primary) : null,
              gradient: gradient,
              boxShadow: boxShadow,
              border: boxBorder,
              borderRadius: BorderRadius.circular(radius ?? 16),
            ),
            child: Center(
              child: isLoading
                  ? const CupertinoActivityIndicator(color: Colors.white)
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (leadingIcon != null) ...[
                          leadingIcon!,
                          const SizedBox(width: 8),
                        ],
                        Text(
                          text,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontWeight: weight ?? FontWeight.w600,
                            fontSize: fontSize ?? 16,
                            color: textColor,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
