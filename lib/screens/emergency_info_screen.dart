import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/cubit/get_child_profile/get_child_profile_cubit.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyInfoPage extends StatefulWidget {
  const EmergencyInfoPage({super.key});

  @override
  State<EmergencyInfoPage> createState() => _EmergencyInfoPageState();
}

class _EmergencyInfoPageState extends State<EmergencyInfoPage> {
  void _makeCall(String phoneNumber) async {
    final Uri callUri = Uri(scheme: 'tel', path: phoneNumber);
    try {
      final bool launched =
          await launchUrl(callUri, mode: LaunchMode.externalApplication);
      if (!launched) {
        log("Failed to launch call URL: $callUri");
      }
    } catch (e) {
      log("Call failed: $e");
    }
  }

  void initState() {
    super.initState();
    context
        .read<GetChildProfileCubit>()
        .fetchChildProfile(context: context, id: int.tryParse(_id) ?? 0);
    // context.read<MedicalReportCubit>().getMedicalReport(context: context);
  }

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  String _id = "";

  Future<void> _initializeIdAndFetchData() async {
    _id = await _secureStorage.read(key: "id") ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      BlocBuilder<GetChildProfileCubit, GetChildProfileState>(
                        builder: (context, state) {
                          final user = state.childProfile?.data?.child;

                          return Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                                horizontal: 18.w, vertical: 18.h),
                            color: AppColors.buttonColor,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Emergency Info',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  "${user?.fullName ?? ""}'s Emergency Contacts",
                                  style: TextStyle(
                                      color: Colors.grey[200], fontSize: 14.sp),
                                ),
                                SizedBox(height: 30.h),
                              ],
                            ),
                          );
                        },
                      ),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20.r),
                              topRight: Radius.circular(20.r),
                            ),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 18.w, vertical: 18.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildContactCard(
                                context: context,
                                title: "Guardian",
                                subtitle: "Father: Ramesh Shrestha",
                                phone: "9801234567",
                                icon: Icons.family_restroom,
                              ),
                              SizedBox(height: 16.h),
                              _buildContactCard(
                                context: context,
                                title: "Class Teacher",
                                subtitle: "Ms. Sarita Joshi",
                                phone: "9812345678",
                                icon: Icons.school,
                              ),
                              SizedBox(height: 16.h),
                              _buildContactCard(
                                context: context,
                                title: "Nurse",
                                subtitle: "Sarita",
                                phone: "9841239876",
                                icon: Icons.local_hospital,
                              ),
                              SizedBox(height: 16.h),
                              _buildContactCard(
                                context: context,
                                title: "Emergency Number",
                                subtitle: "School Reception",
                                phone: "014412345",
                                icon: Icons.phone_in_talk,
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContactCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String phone,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FC),
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.appPrimaryColor.withOpacity(0.1),
            radius: 24.r,
            child: Icon(icon, color: AppColors.appPrimaryColor),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 14.sp, fontWeight: FontWeight.w600)),
                SizedBox(height: 4.h),
                Text(subtitle,
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey[700])),
                SizedBox(height: 2.h),
                Text(phone,
                    style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.appPrimaryColor)),
              ],
            ),
          ),
          // IconButton(
          //   icon: const Icon(Icons.call, color: Colors.green),
          //   onPressed: () => _makeCall(phone),
          // )
        ],
      ),
    );
  }
}
