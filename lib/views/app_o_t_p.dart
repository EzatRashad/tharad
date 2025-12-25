import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tharad/core/utils/navigate.dart';
import 'package:tharad/core/utils/utils.dart';
import 'package:tharad/core/widgets/app_image_widget.dart';
import 'package:tharad/core/widgets/button_widget.dart';
import 'package:tharad/core/widgets/verify_code_fields.dart';
import 'package:tharad/views/profile.dart';

class AppOTP extends StatefulWidget {
  const AppOTP({super.key});
  @override
  State<AppOTP> createState() => _AppOTPState();
}

class _AppOTPState extends State<AppOTP> {
  final List<TextEditingController> controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );

  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in controllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void onCodeChanged(String value, int index) {
    setState(() {});

    // write
    if (value.length == 1) {
      if (index < 3) {
        FocusScope.of(context).requestFocus(focusNodes[index + 1]);
      }
    }

    // remove
    if (value.isEmpty && index > 0) {
      FocusScope.of(context).requestFocus(focusNodes[index - 1]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),

        children: [
          Column(
            children: [
              100.ph,
              AppImageWidget(imageName: "logo.png", height: 58.h, width: 178.w),
              116.ph,

              Text("رمز التحقق", style: theme.titleLarge),
              8.ph,
              Text(
                ' لاستكمال فتح حسابك ادخل رمز التحقق المرسل عبر البريد \nالإلكتروني',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF998C8C),
                  fontSize: 12,
                  fontFamily: 'Tajawal',
                  fontWeight: FontWeight.w500,
                ),
              ),
              40.ph,
              VerifyCodeFields(
                controllers: controllers,
                focusNodes: focusNodes,
                onCodeChanged: onCodeChanged,
              ),

              12.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("00:59 Sec", style: theme.titleSmall),
                  Spacer(),
                  Text("لم يصلك رمز؟", style: theme.titleSmall),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      ' إعادة إرسال',
                      textAlign: TextAlign.center,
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
                title: "المتابعة",
                onTap: () {
                  context.nextScreen(Profile());
                },
                gradient: const LinearGradient(
                  begin: Alignment(0.00, 0.58),
                  end: Alignment(1.00, 0.57),
                  colors: [Color(0xFF5CC7A3), Color(0xFF265355)],
                ),
              ),
              // VerifyButton(),
            ],
          ),
        ],
      ),
    );
  }
}
