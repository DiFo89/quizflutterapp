import 'package:flutter/material.dart';
import 'package:quizgameflutterapp/core/extensions/build_context_extension.dart';

import '../../extensions/phone_input_formatter.dart';

class TextFieldWidget extends StatelessWidget {
  final String? initText;
  final String? placeholder;
  final void Function(String text) onChanged;
  final TextInputType keyboardType;
  final int minLines;
  final bool isValid;
  final bool enabled;
  final bool readOnly;
  final MaskTextInputFormatter? formatter;
  final TextEditingController? controller;
  final Widget? suffix;
  final bool isObscure;

  const TextFieldWidget({
    super.key,
    this.initText,
    this.placeholder,
    required this.onChanged,
    required this.keyboardType,
    this.minLines = 1,
    this.enabled = true,
    this.isValid = true,
    this.readOnly = false,
    this.formatter,
    this.controller,
    this.suffix,
    this.isObscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerRight,
      children: [
        TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          keyboardType: keyboardType,
          obscureText: isObscure,
          initialValue: initText,
          controller: controller,
          readOnly: readOnly,
          enabled: enabled,
          validator: (value) {
            if (!isValid) {
              return null;
            }
            if (value == null || value.isEmpty) {
              return '';
            }
            if (formatter != null && !formatter!.isFill()) {
              return '';
            }
            return null;
          },
          inputFormatters: [if (formatter != null) formatter!],
          onTapOutside: (event) {
            FocusScope.of(context).unfocus();
          },
          onChanged: onChanged,
          style: context.textStyles.textField,
          showCursor: true,
          minLines: minLines,
          maxLines: minLines,
          cursorErrorColor: context.colors.textFieldErrorBorder,
          cursorColor: context.colors.textFieldCursor,
          decoration: InputDecoration(
            //suffixIcon: suffix,
            errorStyle: const TextStyle(height: 0, fontSize: 0),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: context.colors.textFieldErrorBorder,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: context.colors.textFieldActiveBorder,
                width: 1,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(width: 1, color: Colors.transparent),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(width: 0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: context.colors.textFieldActiveBorder,
                width: 2,
              ),
            ),

            focusColor: context.colors.textFieldActiveBorder,
            fillColor: context.colors.textFieldBackground,
            hintText: placeholder,
            hintStyle: context.textStyles.textFieldHint,
            filled: true,
          ),
        ),
        if (suffix != null)
          Positioned(top: 6, right: 6, bottom: 6, child: suffix!),
      ],
    );
  }
}
