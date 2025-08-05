// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/main.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class CustomTextField extends StatefulWidget {
  String icon;
  String hint;
  TextEditingController? controller;
  TextInputType? keyboardType;
  int? maxLines;
  CustomTextField({
    super.key,
    required this.icon,
    required this.hint,
    this.controller,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(bottom: 14.h),
        child: TextField(
          controller: widget.controller,
          keyboardType: widget.maxLines! > 1
              ? TextInputType.multiline
              : widget.keyboardType,
          textInputAction: widget.maxLines! > 1
              ? TextInputAction.newline
              : TextInputAction.done,
          maxLines: widget.maxLines,
          style: TextStyle(color: Colors.grey[600]),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 2.h),
            hintText: widget.hint,
            hintStyle: TextStyle(
              color: Colors.grey[500],
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
            prefixIcon: Padding(
              padding: EdgeInsets.all(12.w),
              child: SvgPicture.asset(
                height: 18.h,
                width: 18.w,
                widget.icon,
                color: Colors.grey[600],
              ),
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide.none,
            ),
          ),
        ));
  }
}

//
class PhoneInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isFocused;

  const PhoneInputWidget({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.isFocused,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color.fromARGB(31, 29, 28, 28),
            blurRadius: 20,
            offset: Offset(0, 3),
          ),
        ],
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: isFocused
              ? AppColors.appPrimaryColor
              : Colors.black.withOpacity(0.15),
          width: 1.w,
        ),
      ),
      child: Stack(
        children: [
          InternationalPhoneNumberInput(
            initialValue: PhoneNumber(isoCode: 'NP'),
            textFieldController: controller,
            focusNode: focusNode,
            onInputChanged: (value) {
              log(value.phoneNumber ?? '');
            },
            formatInput: false,
            selectorConfig: const SelectorConfig(
              selectorType: PhoneInputSelectorType.DIALOG,
            ),
            cursorColor: Colors.black,
            inputDecoration: InputDecoration(
              contentPadding: EdgeInsets.only(bottom: 10.h, left: 10.w),
              hintText: "98XXXXXXXX",
              hintStyle: TextStyle(
                letterSpacing: 0.6,
                color: Colors.grey.shade500,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
            ),
          ),
          Positioned(
            left: 80.w,
            top: 8.h,
            bottom: 8.h,
            child: Container(
              height: 40.h,
              width: 1.w,
              color: Colors.black.withOpacity(0.4),
            ),
          ),
        ],
      ),
    );
  }
}

//
// login

class RequiredFieldLabel extends StatelessWidget {
  final String? labelText;

  const RequiredFieldLabel({
    super.key,
    this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: labelText,
        style: TextStyle(
            fontSize: 14.sp, color: Colors.black, fontWeight: FontWeight.w500),
      ),
    );
  }
}

class LoginCustomTextField extends StatefulWidget {
  final String? labelText;
  final bool isRequired;
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final TextInputType keyboardType;
  final double fieldWidth;
  final bool autoCapitalize;
  final bool acceptBothLanguages;
  final bool isPasswordField;
  final bool isEmailField;
  final ValueChanged<String>? onChanged;
  final bool isEditable;

  // New:
  final Widget? customSuffixIcon;
  final String? Function(String)? customValidator;

  const LoginCustomTextField({
    Key? key,
    this.labelText,
    this.isRequired = false,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.fieldWidth = double.infinity,
    this.autoCapitalize = false,
    this.acceptBothLanguages = false,
    this.isPasswordField = false,
    this.isEmailField = false,
    this.onChanged,
    this.isEditable = true,
    this.customSuffixIcon,
    this.customValidator,
  }) : super(key: key);

  @override
  _LoginCustomTextFieldState createState() => _LoginCustomTextFieldState();
}

class _LoginCustomTextFieldState extends State<LoginCustomTextField> {
  late bool _obscureText;
  String? _errorText;
  bool _isSubmitted = false;

  final passwordRegex = RegExp(
      r'^(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%\^&\*])[A-Za-z\d!@#\$%\^&\*]{8,}$');
  final emailRegex =
      RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

  @override
  void initState() {
    super.initState();
    // _obscureText = widget.obscureText;
    _obscureText = widget.isPasswordField ? true : widget.obscureText;
  }

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  String _capitalizeFirstLetter(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }

  String _capitalizeEachWord(String value) {
    if (value.isEmpty) return value;

    return value
        .split(' ') // Split the string into words
        .map((word) =>
            word.isNotEmpty ? word[0].toUpperCase() + word.substring(1) : word)
        .join(' '); // Join the words back with spaces
  }

  String? _validate(String value) {
    if (widget.customValidator != null) {
      return widget.customValidator!(value);
    }

    if (value.isNotEmpty) {
      if (widget.isEmailField && !emailRegex.hasMatch(value)) {
        return 'Please enter a valid email address';
      }

      if (widget.isPasswordField && !passwordRegex.hasMatch(value)) {
        return 'Password: uppercase, symbol, number, and 8+ chars';
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: RequiredFieldLabel(
              labelText: widget.labelText ?? '',
            ),
          ),
          SizedBox(height: 8.h),
          SizedBox(
            width: widget.fieldWidth,
            child: TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,

              controller: widget.controller,
              obscureText: _obscureText,
              keyboardType: widget.keyboardType,
              enabled: widget.isEditable,
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: TextStyle(
                  color: widget.isEditable
                      ? Colors.grey.shade700
                      : Colors.grey.shade500,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
                filled: !widget.isEditable,
                fillColor: widget.isEditable
                    ? null
                    : Colors.grey.shade200, // Background
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: widget.isEditable
                      ? BorderSide(color: Colors.grey.shade400, width: 1.0)
                      : BorderSide(color: Colors.grey.shade400, width: 1.0),
                ),
                focusedBorder: widget.isEditable
                    ? OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        borderSide: BorderSide(
                            color: AppColors.appPrimaryColor, width: 1),
                      )
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                        borderSide: BorderSide(
                            color: AppColors.appPrimaryColor, width: 1),
                      ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(color: Colors.red, width: 1),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: const BorderSide(color: Colors.red, width: 1),
                ),
                errorText: _errorText,
                suffixIcon: widget.isPasswordField
                    ? IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey.shade700,
                        ),
                        onPressed: _toggleVisibility,
                      )
                    : widget.customSuffixIcon,
              ),
              // og
              // onChanged: (value) {
              //   setState(() {
              //     _errorText = _validate(value);
              //   });
              //   widget.onChanged?.call(value);
              // },

              onChanged: (value) {
                String updatedValue = value;

                if (widget.autoCapitalize) {
                  // Capitalize each word in the input
                  updatedValue = _capitalizeEachWord(value);
                  // Update the controller to reflect the capitalization
                  widget.controller.value = TextEditingValue(
                    text: updatedValue,
                    selection:
                        TextSelection.collapsed(offset: updatedValue.length),
                  );
                }

                setState(() {
                  _errorText = _validate(updatedValue);
                });
                widget.onChanged?.call(updatedValue);
              },

              validator: (value) {
                return _validate(value ?? '');
              },
            ),
          ),
        ],
      ),
    );
  }

  void submitForm() {
    setState(() {
      _isSubmitted = true;
      _errorText = _validate(widget.controller.text);
    });
  }
}
