import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharad/core/utils/navigate.dart';
import 'package:tharad/core/utils/utils.dart';
import 'package:tharad/core/widgets/button_widget.dart';
import 'package:tharad/core/widgets/app_image_widget.dart';
import 'package:tharad/core/widgets/App_text_form_filed.dart';
import 'package:tharad/core/widgets/terms_and_conditions.dart';
import 'package:tharad/views/app_o_t_p.dart';
import 'package:tharad/views/login.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final name_controller = TextEditingController();
  final email_controller = TextEditingController();
  final password_controller = TextEditingController();
  final confirm_password_controller = TextEditingController();

  bool isTermsAccepted = false;

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),

          children: [
            Column(
              children: [
                100.ph,
                AppImageWidget(
                  imageName: "logo.png",
                  height: 58.h,
                  width: 178.w,
                ),
                40.ph,

                Text("إنشاء حساب جديد", style: theme.titleLarge),

                24.ph,
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "الصورة الشخصية",
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                6.ph,
                DottedBorder(
                  options: RoundedRectDottedBorderOptions(
                    color: Color(0xff42867B),
                    radius: Radius.circular(8.r),
                    dashPattern: [10, 10],
                  ),
                  child: Container(
                    color: Color(0xffF4F7F6),
                    width: double.infinity,
                    height: 90.h,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppImageWidget(imageName: 'camera.svg'),
                        6.ph,
                        Text(
                          textAlign: TextAlign.center,
                          'الملفات المسموح بيها :  JPEG , PNG\nالحد الاقصي : 5MB',
                          style: TextStyle(
                            color: const Color(0xFF998C8C),
                            fontSize: 8.sp,
                            fontFamily: 'Alexandria',
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                12.ph,
                AppTextFormFiled(
                  label: "اسم المستخدم",
                  hint: "أدخل اسم المستخدم",
                  controller: name_controller,
                ),

                12.ph,
                AppTextFormFiled(
                  label: "البريد الإلكتروني",
                  hint: "أدخل البريد الإلكتروني",
                  controller: email_controller,
                ),

                12.ph,
                AppTextFormFiled(
                  label: "كلمة المرور",
                  hint: "أدخل كلمة المرور",
                  controller: password_controller,
                  obscureText: true,
                  suffixIcon: AppImageWidget(
                    imageName: "eye_off.svg",
                    fit: BoxFit.scaleDown,
                  ),
                ),
                12.ph,
                AppTextFormFiled(
                  label: "تأكيد كلمة المرور",
                  hint: "أدخل كلمة المرور",
                  controller: password_controller,
                  obscureText: true,
                  suffixIcon: AppImageWidget(
                    imageName: "eye_off.svg",
                    fit: BoxFit.scaleDown,
                  ),
                ),
                40.ph,

                ButtonWidget(
                  title: "إنشاء حساب جديد",
                  onTap: () {
                    context.nextScreen(const AppOTP());
                  },
                  gradient: const LinearGradient(
                    begin: Alignment(0.00, 0.58),
                    end: Alignment(1.00, 0.57),
                    colors: [Color(0xFF5CC7A3), Color(0xFF265355)],
                  ),
                ),
                12.ph,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "لديك حساب؟",
                      style: theme.titleSmall!.copyWith(fontSize: 12.sp),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.nextScreen(const Login());
                      },
                      child: Text(
                        "تسجيل الدخول",
                        textAlign: TextAlign.center,
                        style: theme.titleMedium!.copyWith(
                          fontSize: 12,
                          color: const Color(0xFF42867B),
                          //  color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
