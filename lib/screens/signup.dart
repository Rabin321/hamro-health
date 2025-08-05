import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/app/app_images.dart';
import 'package:hamrohealth/app/utils/routers_logic/app_routes.dart';
import 'package:hamrohealth/app/widgets/customTextField.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  int _currentStep = 1;
  final List<String> _schoolList = ['School A', 'School B', 'School C'];
  String? _selectedSchool;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.signUpTopColor,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.signUpBottomColor,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            return Container(
              width: double.infinity,
              height: constraints.maxHeight,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.signUpTopColor,
                    AppColors.signUpBottomColor,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: GestureDetector(
                onTap: () => FocusScope.of(context).unfocus(),
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: ConstrainedBox(
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 30.h),
                          Text("Welcome!",
                              style: TextStyle(
                                  fontSize: 28.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                          SizedBox(height: 4.h),
                          Text(
                            "Let's Setup Your Family Health Profile",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: Colors.white),
                          ),
                          SizedBox(height: 24.h),
                          // Step Indicator
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() => _currentStep = 1);
                                },
                                child: _stepCircle(1),
                              ),
                              _stepLine(),
                              GestureDetector(
                                onTap: () {
                                  setState(() => _currentStep = 2);
                                },
                                child: _stepCircle(2),
                              ),
                              _stepLine(),
                              GestureDetector(
                                onTap: () {
                                  setState(() => _currentStep = 3);
                                },
                                child: _stepCircle(3),
                              ),
                            ],
                          ),
                          SizedBox(height: 24.h),
                          // Form Card
                          Container(
                            padding: EdgeInsets.all(20.w)
                                .copyWith(top: 25.h, bottom: 40.h),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(30.r),
                            ),
                            child: _currentStep == 1
                                ? _parentInfoForm()
                                : _currentStep == 2
                                    ? _childInfoForm()
                                    : _submitForm(),
                          ),
                          Spacer(),
                          if (_currentStep == 1)
                            _step1Button()
                          else if (_currentStep == 2)
                            _step2Buttons()
                          else if (_currentStep == 3)
                            _step3Buttons(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Widget for step circle with dynamic icon or number
  Widget _stepCircle(int stepNumber) {
    bool isCompleted = _currentStep > stepNumber;
    bool isCurrent = _currentStep == stepNumber;

    return Container(
      width: 30.w,
      height: 30.w,
      decoration: BoxDecoration(
        color: isCurrent || isCompleted
            ? Colors.white
            : Colors.white.withOpacity(0.3),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: isCompleted
          ? Icon(Icons.check, size: 18.w, color: Colors.blue)
          : Text(
              "$stepNumber",
              style: TextStyle(
                color: isCurrent ? Colors.blue : Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }

  Widget _stepLine() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Container(
        width: 30.w,
        height: 2.h,
        color: Colors.white70,
      ),
    );
  }

  // Step-specific buttons
  Widget _step1Button() {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.blueAccent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
            padding: EdgeInsets.symmetric(vertical: 10.h),
          ),
          onPressed: () {
            setState(() {
              _currentStep = 2;
            });
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Continue", style: TextStyle(fontSize: 14.sp)),
              SizedBox(width: 8.w),
              Icon(Icons.arrow_forward, size: 20.w),
            ],
          ),
        ),
      ),
    );
  }

  Widget _step2Buttons() {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 10.h),
              ),
              onPressed: () {
                setState(() {
                  _currentStep = 1;
                });
              },
              child: Text("Back", style: TextStyle(fontSize: 14.sp)),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 10.h),
              ),
              onPressed: () {
                setState(() {
                  _currentStep = 3;
                });
              },
              child: Text("Continue", style: TextStyle(fontSize: 14.sp)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _step3Buttons() {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 10.h),
              ),
              onPressed: () {
                setState(() {
                  _currentStep = 2;
                });
              },
              child: Text("Back", style: TextStyle(fontSize: 14.sp)),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 10.h),
              ),
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.login);
              },
              child: Text("Submit", style: TextStyle(fontSize: 14.sp)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _schoolDropdown() {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 0.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              AppImagePath.school,
              color: Colors.grey[600],
              width: 22.w,
              height: 22.h,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedSchool,
                  hint: Text(
                    "Select School",
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  isExpanded: true,
                  onChanged: (value) {
                    setState(() => _selectedSchool = value);
                  },
                  items: _schoolList.map((school) {
                    return DropdownMenuItem<String>(
                      value: school,
                      child: Text(
                        school,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _parentInfoForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Parent Information",
            style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        SizedBox(height: 4.h),
        Text("Let's start with your basic details",
            style: TextStyle(fontSize: 12.sp, color: Colors.white)),
        SizedBox(height: 20.h),
        CustomTextField(
            icon: AppImagePath.name,
            hint: "Full Name",
            keyboardType: TextInputType.name),
        CustomTextField(
            icon: AppImagePath.email,
            hint: "Email Address",
            keyboardType: TextInputType.emailAddress),
        CustomTextField(
            icon: AppImagePath.phone,
            hint: "Phone Number",
            keyboardType: TextInputType.phone),
        CustomTextField(
            icon: AppImagePath.address,
            hint: "Home Address",
            keyboardType: TextInputType.multiline),
      ],
    );
  }

  Widget _childInfoForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Child Information",
            style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        SizedBox(height: 4.h),
        Text("Tell us about your child",
            style: TextStyle(fontSize: 12.sp, color: Colors.white)),
        SizedBox(height: 20.h),
        CustomTextField(
            icon: AppImagePath.name,
            hint: "Full Name",
            keyboardType: TextInputType.name),
        CustomTextField(
            icon: AppImagePath.dob,
            hint: "Date of Birth",
            keyboardType: TextInputType.text),
        _schoolDropdown(),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Text(
              "Note: If the school isn’t listed, please contact your school to enable full app features.",
              style: TextStyle(fontSize: 12.sp),
            ),
          ),
        ),
      ],
    );
  }

  Widget _submitForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Emergency Contact",
            style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        SizedBox(height: 4.h),
        Text("Who should we contact in case of emergency?",
            style: TextStyle(fontSize: 12.sp, color: Colors.white)),
        SizedBox(height: 20.h),
        CustomTextField(
            icon: AppImagePath.name,
            hint: "Emergency Contact Name",
            keyboardType: TextInputType.name),
        CustomTextField(
            icon: AppImagePath.phone,
            hint: "Emergency Contact Number",
            keyboardType: TextInputType.number),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Review Your Information:",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700]),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  "Parent:",
                  style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700]),
                ),
                Text(
                  "Email:",
                  style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700]),
                ),
                Text(
                  "Child",
                  style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700]),
                ),
                Text(
                  "DOB:",
                  style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700]),
                ),
                Text(
                  "Emergency Contact:",
                  style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 15.h),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.readyColor,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(8.h),
              child: Row(
                children: [
                  Icon(
                    Icons.check_outlined,
                    color: Colors.white,
                    size: 24.sp,
                  ),
                  SizedBox(
                    width: 15.w,
                  ),
                  Text("Ready to create your profile",
                      style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white)),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
