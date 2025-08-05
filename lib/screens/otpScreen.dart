import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/app/app_images.dart';
import 'package:hamrohealth/app/utils/routers_logic/app_routes.dart';
import 'package:hamrohealth/app/widgets/customTextField.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatefulWidget {
  String? phoneNumber;

  OtpScreen({super.key, this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  late StreamController<ErrorAnimationType> errorController;

  bool hasError = false;
  var code = '';

  Timer? _timer;
  int _remainingSeconds = 120;
  bool _canResendEmail = false;

  @override
  void initState() {
    errorController = StreamController<ErrorAnimationType>();
    super.initState();
    _startResendTimer();
  }

  void _startResendTimer() {
    setState(() {
      _canResendEmail = false;
      _remainingSeconds = 20;
    });

    _timer?.cancel(); // Cancel any existing timer

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        setState(() {
          _canResendEmail = true;
        });
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    errorController.close();
    _timer?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 80.h, bottom: 20.h),
                    child: Image.asset(
                      AppImagePath.splash,
                      height: 60.h,
                    ),
                  ),

                  Text(
                    'Verify Your Number',
                    style:
                        TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 14.h),

                  Text(
                    'Enter 6 digit code sent to your phone number',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 50.h),
                  Padding(
                    padding: EdgeInsets.only(bottom: 6.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Code sent to ${widget.phoneNumber ?? ''}",
                            style: TextStyle(
                              fontSize: 14.sp,
                            )),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Column(
                      children: [
                        Form(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 15.h, horizontal: 5.h),
                            child: PinCodeTextField(
                              onChanged: (value) {
                                code = value;
                              },
                              appContext: context,
                              length: 6,
                              cursorWidth: 1,
                              animationType: AnimationType.fade,
                              pinTheme: PinTheme(
                                activeFillColor: Colors.white,
                                activeColor: AppColors.appPrimaryColor,
                                borderWidth: 0.2,
                                shape: PinCodeFieldShape.box,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(12.r),
                                ),
                                fieldHeight: 45.h,
                                fieldWidth: 45.w,
                                selectedColor: Colors.black,
                                selectedFillColor: Colors.white,
                                inactiveColor: Colors.black45,
                                inactiveFillColor: Colors.white,
                              ),
                              cursorColor: Colors.black,
                              animationDuration:
                                  const Duration(milliseconds: 300),
                              textStyle:
                                  TextStyle(fontSize: 20.sp, height: 1.h),
                              enableActiveFill: true,
                              errorAnimationController: errorController,
                              controller: otpController,
                              // keyboardType: TextInputType.number,
                              boxShadows: const [
                                BoxShadow(
                                  offset: Offset(0, 1),
                                  color: Colors.black26,
                                  blurRadius: 5,
                                )
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: Text(
                            hasError
                                ? "*Please fill up all the cells properly"
                                : "",
                            style: TextStyle(
                                color: Colors.red,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400),
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Resend code in",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  _canResendEmail
                                      ? " 0s"
                                      : " ${_remainingSeconds}s",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: AppColors.appPrimaryColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: _canResendEmail
                                  ? () {
                                      _startResendTimer(); // Your resend logic
                                    }
                                  : null, // Disabled when timer is running
                              child: Text(
                                "Resend Otp",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: _canResendEmail
                                      ? Colors.green[600]
                                      : Colors.grey,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 32.h),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (otpController.text.isEmpty ||
                              otpController.text.length < 5) {
                            setState(() {
                              hasError = true;
                            });
                          } else {
                            setState(() {
                              hasError = false;
                              Navigator.pushNamed(
                                  context, AppRoutes.customBottomNavbar);
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          backgroundColor: Colors.transparent,
                          elevation: 0,
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.hamroColor,
                                AppColors.continueGradientColor
                              ],
                            ),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              child: Text(
                                'Verify & Continue',
                                style: TextStyle(
                                    fontSize: 16.sp, color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 28.h),

                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                            text: 'By continuing, you agree to our ',
                            style: TextStyle(
                                fontSize: 12.sp, color: Colors.grey[700])),
                        TextSpan(
                          text: 'Terms of Service',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.appPrimaryColor,
                              fontSize: 12.sp),
                        ),
                        TextSpan(
                            text: ' and ',
                            style: TextStyle(
                                fontSize: 12.sp, color: Colors.grey[700])),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.appPrimaryColor,
                              fontSize: 12.sp),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  // const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
