import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A thin wrapper around [Text] using a single GoogleFonts family so typography
/// stays consistent. Swap [GoogleFonts.inter] for your brand font here.
class MyText extends StatelessWidget {
  final String? title;
  final double? size;
  final FontWeight? weight;
  final Color? color;
  final TextAlign? align;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final double? letterSpacing;
  final FontStyle? fontStyle;

  const MyText({
    super.key,
    this.title,
    this.size,
    this.weight,
    this.color,
    this.align,
    this.maxLines,
    this.overflow,
    this.decoration,
    this.letterSpacing,
    this.fontStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title ?? '',
      maxLines: maxLines,
      softWrap: true,
      overflow: overflow,
      textAlign: align,
      style: GoogleFonts.inter(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: letterSpacing,
        fontStyle: fontStyle,
        decoration: decoration ?? TextDecoration.none,
      ),
    );
  }
}
