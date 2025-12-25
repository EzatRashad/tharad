import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharad/core/utils/utils.dart';

class AppTextFormFiled extends StatelessWidget {
  const AppTextFormFiled({
    super.key,
    required this.label,
    required this.controller,
    this.obscureText = false,
    this.suffixIcon,
    this.validator,
    required this.hint,
  });
  final String label;
  final String hint;
  final TextEditingController controller;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w500),
        ),
        6.ph,

        TextFormField(
          validator: validator,

          onTapOutside: (event) =>
              FocusManager.instance.primaryFocus!.unfocus(),

          controller: controller,
          obscureText: obscureText,
          decoration: InputDecoration(
            isDense: true,

            hint: Text(hint),
            suffixIcon: suffixIcon,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Color(0xffF0E6DE), width: 1.5.w),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),

              borderSide: BorderSide(color: Color(0xffF0E6DE), width: 1.5.w),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(width: 1.5.w, color: Color(0xffF0E6DE)),
            ),
            errorMaxLines: 3,
            errorStyle: Theme.of(
              context,
            ).textTheme.titleSmall!.copyWith(color: Colors.red),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),

              borderSide: BorderSide(color: Colors.red, width: .5.w),
            ),
          ),
        ),
      ],
    );
  }
}
