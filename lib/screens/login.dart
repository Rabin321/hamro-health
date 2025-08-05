// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:hamrohealth/app/app_colors.dart';
// import 'package:hamrohealth/app/app_images.dart';
// import 'package:hamrohealth/app/utils/routers_logic/app_routes.dart';
// import 'package:hamrohealth/app/widgets/customTextField.dart';
// import 'package:hamrohealth/app/widgets/flag_widget.dart';

// class Login extends StatefulWidget {
//   const Login({super.key});
//   static String verify = "";

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   TextEditingController phoneNumberController = TextEditingController();
//   TextEditingController countrycode = TextEditingController();
//   final FocusNode phoneFocusNode = FocusNode();
//   bool isPhoneFocused = false;

//   @override
//   void initState() {
//     super.initState();

//     countrycode.text = "+977 ";
//     phoneFocusNode.addListener(() {
//       setState(() {
//         isPhoneFocused = phoneFocusNode.hasFocus;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     phoneNumberController.dispose();
//     phoneFocusNode.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: const SystemUiOverlayStyle(
//         statusBarColor: Colors.white,
//         statusBarIconBrightness: Brightness.dark,
//         systemNavigationBarColor: Colors.white,
//         systemNavigationBarIconBrightness: Brightness.light,
//       ),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 18.w),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(top: 80.h, bottom: 20.h),
//                     child: Image.asset(
//                       AppImagePath.splash,
//                       height: 60.h,
//                     ),
//                   ),

//                   Text(
//                     'Welcome To',
//                     style:
//                         TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
//                   ),
//                   Text.rich(
//                     TextSpan(
//                       children: [
//                         TextSpan(
//                           text: 'Hamro ',
//                           style: TextStyle(
//                             fontSize: 24.sp,
//                             fontWeight: FontWeight.bold,
//                             color: AppColors.hamroColor,
//                           ),
//                         ),
//                         TextSpan(
//                           text: 'Health',
//                           style: TextStyle(
//                             fontSize: 24.sp,
//                             fontWeight: FontWeight.bold,
//                             color: AppColors.healthColor,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   SizedBox(height: 14.h),

//                   Text(
//                     'Get started with Your Healthcare Journey',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
//                   ),
//                   SizedBox(height: 50.h),
//                   Padding(
//                     padding: EdgeInsets.only(bottom: 6.h),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Text("Phone Number",
//                             style: TextStyle(
//                                 fontSize: 16.sp, fontWeight: FontWeight.w600)),
//                       ],
//                     ),
//                   ),
//                   PhoneInputWidget(
//                     controller: phoneNumberController,
//                     focusNode: phoneFocusNode,
//                     isFocused: isPhoneFocused,
//                   ),
//                   SizedBox(height: 10.h),

//                   Padding(
//                     padding: EdgeInsets.symmetric(vertical: 32.h),
//                     child: SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           if (phoneNumberController.text.isEmpty) {
//                             FlagWidget.error("Please enter your phone number");
//                             return;
//                           }
//                           Navigator.pushNamed(context, AppRoutes.otpScreen,
//                               arguments: {
//                                 "phoneNumber": phoneNumberController.text,
//                               });
//                         },
//                         style: ElevatedButton.styleFrom(
//                           padding: EdgeInsets.zero,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10.r),
//                           ),
//                           backgroundColor: Colors.transparent,
//                           elevation: 0,
//                         ),
//                         child: Ink(
//                           decoration: BoxDecoration(
//                             gradient: const LinearGradient(
//                               colors: [
//                                 AppColors.hamroColor,
//                                 AppColors.continueGradientColor
//                               ],
//                             ),
//                             borderRadius: BorderRadius.circular(10.r),
//                           ),
//                           child: Container(
//                             alignment: Alignment.center,
//                             child: Padding(
//                               padding: EdgeInsets.symmetric(vertical: 10.h),
//                               child: Text(
//                                 'Continue',
//                                 style: TextStyle(
//                                     fontSize: 16.sp, color: Colors.white),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         "Don't have an account?",
//                         style:
//                             TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
//                       ),
//                       TextButton(
//                         onPressed: () {},
//                         child: Text(
//                           'Sign Up',
//                           style: TextStyle(
//                               fontWeight: FontWeight.bold, fontSize: 14.sp),
//                         ),
//                       )
//                     ],
//                   ),

//                   SizedBox(height: 28.h),

//                   Text.rich(
//                     TextSpan(
//                       children: [
//                         TextSpan(
//                             text: 'By continuing, you agree to our ',
//                             style: TextStyle(
//                                 fontSize: 12.sp, color: Colors.grey[700])),
//                         TextSpan(
//                           text: 'Terms of Service',
//                           style: TextStyle(
//                               fontWeight: FontWeight.w600,
//                               color: AppColors.appPrimaryColor,
//                               fontSize: 12.sp),
//                         ),
//                         TextSpan(
//                             text: ' and ',
//                             style: TextStyle(
//                                 fontSize: 12.sp, color: Colors.grey[700])),
//                         TextSpan(
//                           text: 'Privacy Policy',
//                           style: TextStyle(
//                               fontWeight: FontWeight.w600,
//                               color: AppColors.appPrimaryColor,
//                               fontSize: 12.sp),
//                         ),
//                       ],
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   // const Spacer(),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class HalfCircle extends StatelessWidget {
//   final double size;
//   final Color color;
//   final bool isLeft;

//   const HalfCircle({
//     super.key,
//     required this.size,
//     required this.color,
//     this.isLeft = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ClipPath(
//       clipper: _HalfCircleClipper(isLeft: isLeft),
//       child: Container(
//         width: size,
//         height: size,
//         color: color,
//       ),
//     );
//   }
// }

// class _HalfCircleClipper extends CustomClipper<Path> {
//   final bool isLeft;
//   _HalfCircleClipper({this.isLeft = false});

//   @override
//   Path getClip(Size size) {
//     final path = Path();
//     if (isLeft) {
//       path.moveTo(size.width, 0);
//       path.arcToPoint(Offset(size.width, size.height),
//           radius: Radius.circular(size.width), clockwise: false);
//       path.lineTo(size.width, size.height);
//       path.close();
//     } else {
//       path.moveTo(0, 0);
//       path.arcToPoint(Offset(0, size.height),
//           radius: Radius.circular(size.width), clockwise: true);
//       path.lineTo(0, size.height);
//       path.close();
//     }
//     return path;
//   }

//   @override
//   bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
// }
