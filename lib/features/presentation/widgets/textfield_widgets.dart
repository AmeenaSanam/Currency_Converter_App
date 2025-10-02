import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final dynamic keyboardType;
  final FormFieldValidator<String>? validator;
  final void Function(String)? onChanged;
  final bool readOnly;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.keyboardType,
    this.validator,
    this.onChanged,
    this.readOnly = false,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      cursorColor: AppColors.black,
      readOnly: readOnly,
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      style: const TextStyle(color: AppColors.textBlack, fontSize: 13),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        filled: true,
        fillColor: AppColors.lightGrey.withValues(alpha: 0.2),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            width: 2.0,
            color: AppColors.lightGrey.withValues(alpha: 0.4),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.lightGrey.withValues(alpha: 0.4),
          ),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.textBlack),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        labelText: labelText,
        labelStyle: const TextStyle(color: AppColors.textBlack, fontSize: 13),
        hintText: hintText,
        hintStyle: const TextStyle(color: AppColors.lightGrey, fontSize: 13),
      ),
      validator: validator,
      onChanged: onChanged,
    );
  }
}

class CustomPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final dynamic keyboardType;
  final FormFieldValidator<String>? validator;
  final void Function(String)? onChanged;

  const CustomPasswordField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.keyboardType,
    this.validator,
    this.onChanged,
    required this.labelText,
  });

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool _obscureText = true;

  void toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      cursorColor: AppColors.black,
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      style: const TextStyle(color: AppColors.black, fontSize: 13),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        suffixIcon: GestureDetector(
          onTap: toggle,
          child: _obscureText
              ? Icon(Icons.visibility_outlined, color: AppColors.textBlack)
              : Icon(Icons.visibility_off_outlined, color: AppColors.textBlack),
        ),
        filled: true,
        fillColor: AppColors.lightGrey.withValues(alpha: 0.2),
        border: OutlineInputBorder(
          borderSide: BorderSide(width: 2.0, color: AppColors.lightGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.lightGrey.withValues(alpha: 0.4),
          ),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.textBlack),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
        labelText: widget.labelText,
        labelStyle: const TextStyle(color: AppColors.textBlack, fontSize: 13),
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: AppColors.lightGrey, fontSize: 13),
      ),
      validator: widget.validator,
      onChanged: widget.onChanged,
      obscureText: _obscureText,
    );
  }
}

class CustomTextFormFieldCurrency extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final dynamic keyboardType;
  final FormFieldValidator<String>? validator;
  final Widget prefixIcon;

  const CustomTextFormFieldCurrency({
    super.key,
    required this.controller,
    required this.hintText,
    required this.keyboardType,
    this.validator,
    required this.labelText,
    required this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      cursorColor: AppColors.primaryColor,
      onTapOutside: (event) {
        FocusScope.of(context).unfocus();
      },
      style: const TextStyle(color: AppColors.textBlack, fontSize: 13),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        prefixIcon: prefixIcon,

        border: OutlineInputBorder(
          borderSide: BorderSide(width: 2.0, color: AppColors.lightGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightGrey),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryColor),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.red),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        labelText: labelText,
        labelStyle: const TextStyle(color: AppColors.textBlack, fontSize: 13),
        hintText: hintText,
        hintStyle: const TextStyle(color: AppColors.lightGrey, fontSize: 13),
      ),
      validator: validator,
    );
  }
}
