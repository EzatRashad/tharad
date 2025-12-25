import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VerifyCodeFields extends StatelessWidget {
  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final void Function(String value, int index) onCodeChanged;

  const VerifyCodeFields({
    super.key,
    required this.controllers,
    required this.focusNodes,
    required this.onCodeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        4,
        (index) => SizedBox(
          width: 45.w,
          height: 45.h,
          child: TextFormField(
            controller: controllers[index],
            focusNode: focusNodes[index],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
             onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            onChanged: (value) => onCodeChanged(value, index),
            style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 16.sp),
            decoration: InputDecoration(
              counterText: '',
              hintText: "_",
              
              hintStyle: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: Color(0xffC4C4C4),

              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide:   BorderSide(
                  color: Color(0xffF0E6DE),
                  width: 1.5.w,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  width: 1.5.w,
                  color: controllers[index].text.isNotEmpty
                      ? Color(0xff42867B)
                      : Color(0xff898992).withValues(alpha: .5),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
