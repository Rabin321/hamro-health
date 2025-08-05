import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/app/app_images.dart';
import 'package:hamrohealth/cubit/get_child_profile/get_child_profile_cubit.dart';
import 'package:hamrohealth/cubit/get_user_data/get_user_data_cubit.dart';
import 'package:hamrohealth/screens/homepage.dart';

class Events extends StatefulWidget {
  const Events({super.key});

  @override
  State<Events> createState() => _EventsState();
}

class _EventsState extends State<Events> {
  @override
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
      // backgroundColor: AppColors.buttonColor,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      // Top Blue Section
                      BlocBuilder<GetChildProfileCubit, GetChildProfileState>(
                        builder: (context, state) {
                          final user = state.childProfile;

                          return Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                                horizontal: 18.w, vertical: 18.h),
                            color: AppColors.buttonColor,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Row(
                                //   mainAxisAlignment: MainAxisAlignment.end,
                                //   children: [
                                //     SvgPicture.asset(AppImagePath.scanner),
                                //   ],
                                // ),
                                // SizedBox(height: 10.h),
                                Text(
                                  'Events',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  "${user?.data?.child?.fullName ?? ""}'s Health Schedule",
                                  style: TextStyle(
                                      color: Colors.grey[200], fontSize: 14.sp),
                                ),
                                SizedBox(height: 30.h),
                              ],
                            ),
                          );
                        },
                      ),

                      // Bottom White Section (fills remaining screen if needed)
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
                              Text(
                                'Today',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              Text(
                                'This week',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 10.h),
                              const NotificationCard(
                                isNotification: false,
                                icon: Icons.error,
                                color: Colors.red,
                                title: "Dental Checkup",
                                subtitle: "Dental Checkup at school premises",
                                time: "2082-04-05, 3:30 pm",
                              ),
                              SizedBox(height: 20.h),
                            ],
                          ),
                        ),
                      ),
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
}
