import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharad/core/utils/navigate.dart';
import 'package:tharad/core/utils/utils.dart';
import 'package:tharad/core/widgets/button_widget.dart';
import 'package:tharad/core/widgets/app_image_widget.dart';
import 'package:tharad/core/widgets/App_text_form_filed.dart';
import 'package:tharad/core/widgets/terms_and_conditions.dart';
import 'package:tharad/views/register.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final email_controller = TextEditingController();
  final password_controller = TextEditingController();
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
                100.ph,
                Text("تسجيل الدخول", style: theme.titleLarge),
                24.ph,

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
                8.ph,
                Row(
                  children: [
                    TermsAndConditionsWidget(
                      onChanged: (value) {
                        setState(() {
                          isTermsAccepted = value;
                        });
                      },
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'هل نسيت كلمة المرور؟',
                        style: theme.titleSmall!.copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF42867B),
                        ),
                      ),
                    ),
                  ],
                ),
                40.ph,

                ButtonWidget(
                  title: "تسجيل الدخول",
                  onTap: () {},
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
                      'ليس لديك حساب؟ ',
                      style: theme.titleSmall!.copyWith(fontSize: 12.sp),
                    ),
                    GestureDetector(
                      onTap: () {
                        context.nextScreen(const Register());
                      },
                      child: Text(
                        ' إنشاء حساب جديد',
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
