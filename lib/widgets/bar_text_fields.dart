import 'package:contact_app_c20/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class BarTextFields extends StatelessWidget {
  final String? hintText;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;

  const BarTextFields({
    super.key,
    this.hintText,
    this.validator,
    this.controller,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      onChanged: onChanged,
      autocorrect: true,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      cursorColor: AppColors.lightBlue,
      validator: validator,
      style: const TextStyle(color: AppColors.lightBlue,fontWeight: FontWeight.w400,fontSize: 16),
      decoration: InputDecoration(
        hintText: hintText ,
        hintStyle: const TextStyle(color: AppColors.lightBlue,fontWeight: FontWeight.w400,fontSize: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.lightBlue),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.lightBlue, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.redColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.redColor),
        ),
      ),
    );
  }
}
