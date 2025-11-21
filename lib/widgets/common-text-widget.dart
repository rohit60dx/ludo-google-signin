import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Widget modernTextFormField({
  required TextEditingController controller,
  required String hintText,
  TextInputType keyboardType = TextInputType.text,
  bool obscureText = false,
  String? Function(String?)? validator,
  Widget? prefixIcon,
  Widget? suffixIcon,
  int? maxLines = 1,
  int? maximumLength,
  VoidCallback? onTap,
  bool readOnly = false,
  List<TextInputFormatter>? inputFormatters,
  FocusNode? focusNode,
  TextCapitalization textCapitalization = TextCapitalization.none,
  Function(String)? onChanged,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    obscureText: obscureText,
    maxLines: maxLines,
    readOnly: readOnly,
    focusNode: focusNode,
    textCapitalization: textCapitalization,
    inputFormatters: inputFormatters,
    onTap: onTap,
    onChanged: onChanged,
    style: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Colors.black87,
    ),
    decoration: InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        color: Colors.grey.shade400,
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: prefixIcon != null
          ? Padding(
              padding: const EdgeInsets.all(12),
              child: prefixIcon,
            )
          : null,

      // Auto Clear Button (X icon)
      suffixIcon: controller.text.isNotEmpty
          ? IconButton(
              icon: const Icon(Icons.clear, color: Colors.grey),
              onPressed: () {
                controller.clear();
                if (onChanged != null) onChanged('');
              },
            )
          : suffixIcon,

      filled: true,
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      
      // Border Styles
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF6366F1), width: 2), // Indigo color
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
      ),

      errorStyle: const TextStyle(
        color: Colors.redAccent,
        fontSize: 12,
      ),
      counterText: "", // hide character counter
    ),
    validator: validator ??
        (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $hintText'.toLowerCase();
          }
          return null;
        },
  );
}