import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class Inputfieldwidget extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final FormFieldValidator validator;
  final int? maxLength;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  const Inputfieldwidget({
    super.key,
    required this.controller,
    required this.hintText,
    required this.label,
    required this.validator,
    this.maxLength,
    this.keyboardType,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    final colorSheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: .start,
      children: [
        // ------------------------------------------------------- Input Name
        Text(
          label,
          style: GoogleFonts.inter(
            textStyle: TextStyle(fontWeight: .bold, fontSize: 16),
          ),
        ),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          maxLength: maxLength,
          decoration: InputDecoration(
            counterText: "",
            hint: Text(
              hintText,
              style: GoogleFonts.inter(
                textStyle: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.withAlpha(150),
                ),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: colorSheme.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: colorSheme.error, width: 2),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: colorSheme.error, // Tetap merah saat fokus
                width: 2,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16),
          ),
          validator: validator,
        ),
        // -------------------------------------------------------
      ],
    );
  }
}
