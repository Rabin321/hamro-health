import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/app/app_images.dart';
import 'package:hamrohealth/app/doubleback_press_to_close.dart';
import 'package:hamrohealth/app/utils/routers_logic/app_routes.dart';
import 'package:hamrohealth/cubit/get_child_profile/get_child_profile_cubit.dart';
import 'package:hamrohealth/cubit/medical_report/medical_report_cubit.dart';
import 'package:shimmer/shimmer.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

String _formatDate(DateTime date) {
  return "${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}";
}

class _ProfileState extends State<Profile> {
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
      backgroundColor: AppColors.buttonColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
                decoration: const BoxDecoration(
                  color: AppColors.buttonColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Health Profile',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w500)),
                    Text("Student Dashboard",
                        style: TextStyle(
                            color: Colors.grey[200], fontSize: 14.sp)),
                    SizedBox(height: 20.h),
                    BlocBuilder<GetChildProfileCubit, GetChildProfileState>(
                      builder: (context, state) {
                        final profile = state.childProfile;

                        return Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 128, 180, 253),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 12.h, horizontal: 10.w),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 35.r,
                                  backgroundImage:
                                      const AssetImage(AppImagePath.splash),
                                ),
                                SizedBox(width: 12.w),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      profile?.data?.child?.fullName ??
                                          "Unknown",
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        letterSpacing: 1,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      "DOB: ${profile?.data?.child?.dob ?? 'NA'}",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        letterSpacing: 1,
                                        color: Colors.grey[100],
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                // const Spacer(),
                                // SvgPicture.asset(
                                //   AppImagePath.addIcon,
                                //   height: 24.sp,
                                // ),
                              ],
                            ),
                          ),
                        );
                      },
                    )
                  ],
                ),
              ),

              // Bottom Section
              Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      BlocBuilder<MedicalReportCubit, MedicalReportState>(
                        builder: (context, state) {
                          String lastUpdated = '';

                          if (state.status == MedicalReportStatus.loaded &&
                              state.reports.isNotEmpty) {
                            final latestReport = state.reports.first;
                            final date = latestReport.createdAt;
                            if (date != null) {
                              lastUpdated =
                                  "${date.month}/${date.day}/${date.year}"; // Format: MM/DD/YYYY
                            }
                          }

                          return Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 18.w, vertical: 18.h),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.4),
                                    spreadRadius: 2,
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(12.w),
                                child: Wrap(
                                  spacing: 12.h,
                                  runSpacing: 12.h,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Medical Overview',
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                    BlocBuilder<GetChildProfileCubit,
                                        GetChildProfileState>(
                                      builder: (context, state) {
                                        if (state.status ==
                                            GetChildProfileStatus.loading) {
                                          return const Center(
                                              child:
                                                  CircularProgressIndicator());
                                        }

                                        if (state.childProfile == null) {
                                          return const SizedBox.shrink();
                                        }

                                        final report = state.childProfile;
                                        final dynamicGridItems = [
                                          GridItem(
                                            color1: AppColors.color1Blood,
                                            color2: AppColors.color2Blood,
                                            label: "B+",
                                            sublabel: "Blood Group",
                                            routeName: AppRoutes.login,
                                          ),
                                          GridItem(
                                            color1: AppColors.color1Allergy,
                                            color2: AppColors.color2Allergy,
                                            label: "Bee, Wasp",
                                            sublabel: "Allergies",
                                            routeName: AppRoutes.login,
                                          ),
                                          GridItem(
                                            color1: AppColors.color1Vitamins,
                                            color2: AppColors.color2Vitamins,
                                            label: "Multivitamins",
                                            sublabel: "Medication",
                                            routeName: AppRoutes.login,
                                          ),
                                          GridItem(
                                            color1: AppColors.color1Illness,
                                            color2: AppColors.color2Illness,
                                            label: "Chicken Pox",
                                            sublabel: "Recent Illness",
                                            routeName: AppRoutes.login,
                                          ),
                                        ];

                                        return GridView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          itemCount: dynamicGridItems.length,
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            crossAxisSpacing: 12.w,
                                            mainAxisSpacing: 12.h,
                                            childAspectRatio: 1.9,
                                          ),
                                          itemBuilder: (context, index) {
                                            final item =
                                                dynamicGridItems[index];
                                            return GestureDetector(
                                              onTap: () {
                                                Navigator.pushNamed(
                                                    context, item.routeName);
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          16.r),
                                                  border: Border.all(
                                                    color: Colors.grey[300]!,
                                                    width: 1.w,
                                                  ),
                                                  gradient: LinearGradient(
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                    colors: [
                                                      item.color1,
                                                      item.color2,
                                                    ],
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsets.all(12.w),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      Text(
                                                        item.label,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                          fontSize: 14.sp,
                                                          color: Colors.white,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                      Text(
                                                        item.sublabel,
                                                        style: TextStyle(
                                                          fontSize: 12.sp,
                                                          color:
                                                              Colors.grey[200],
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        if (state.status ==
                                            MedicalReportStatus.loading)
                                          SizedBox(
                                            width: 80.w,
                                            height: 12.h,
                                            child: Container(
                                              color: Colors.grey[300],
                                            ),
                                          )
                                        else if (lastUpdated.isNotEmpty)
                                          Text(
                                            "Last Updated: $lastUpdated",
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.grey[700],
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      BlocBuilder<GetChildProfileCubit, GetChildProfileState>(
                        builder: (context, state) {
                          String height = "N/A", weight = "N/A", bmi = "N/A";

                          return Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 18.w, vertical: 4.h),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.4),
                                    spreadRadius: 2,
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding:
                                    EdgeInsets.all(12.w).copyWith(bottom: 25.h),
                                child: Wrap(
                                  spacing: 12.h,
                                  runSpacing: 12.h,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Current Status',
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                    ),
                                    _buildStatusCard("Height", "$height cm"),
                                    _buildStatusCard("Weight", "$weight kg"),
                                    _buildStatusCard("BMI", bmi),
                                    _buildStatusCard(
                                        "Vaccination up to date", "Completed",
                                        isHighlight: true),
                                    _buildStatusCard("Annual Checkup", "Dec 15",
                                        color: AppColors.annualCheckup,
                                        textColor:
                                            AppColors.annualCheckupCompleted),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      // Padding(
                      //   padding: EdgeInsets.symmetric(
                      //       horizontal: 18.w, vertical: 4.h),
                      //   child: Container(
                      //     decoration: BoxDecoration(
                      //       color: Colors.white,
                      //       borderRadius: BorderRadius.circular(16.r),
                      //       boxShadow: [
                      //         BoxShadow(
                      //           color: Colors.grey.withOpacity(0.4),
                      //           spreadRadius: 2,
                      //           blurRadius: 10,
                      //           offset: const Offset(0, 4),
                      //         ),
                      //       ],
                      //     ),
                      //     child: Padding(
                      //       padding:
                      //           EdgeInsets.all(12.w).copyWith(bottom: 25.h),
                      //       child: Wrap(
                      //         spacing: 12.h,
                      //         runSpacing: 12.h,
                      //         children: [
                      //           Row(
                      //               mainAxisAlignment: MainAxisAlignment.start,
                      //               children: [
                      //                 Text(
                      //                   'Immunization',
                      //                   style: TextStyle(
                      //                       fontSize: 14.sp,
                      //                       fontWeight: FontWeight.w600),
                      //                 ),
                      //               ]),
                      //           Container(
                      //             decoration: BoxDecoration(
                      //                 borderRadius: BorderRadius.circular(6.r),
                      //                 color: AppColors.currentStatusColor),
                      //             child: Padding(
                      //               padding: EdgeInsets.symmetric(
                      //                   vertical: 8.h, horizontal: 12.w),
                      //               child: Row(
                      //                 mainAxisAlignment:
                      //                     MainAxisAlignment.spaceBetween,
                      //                 children: [
                      //                   Text(
                      //                     "Covid-19",
                      //                     style: TextStyle(
                      //                         fontSize: 14.sp,
                      //                         color: Colors.black,
                      //                         fontWeight: FontWeight.w400),
                      //                   ),
                      //                   CircleAvatar(
                      //                     radius: 8.r,
                      //                     backgroundColor: AppColors
                      //                         .currentStatusCompletedColor,
                      //                     child: Icon(Icons.check,
                      //                         size: 14.sp, color: Colors.white),
                      //                   )
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //           Container(
                      //             decoration: BoxDecoration(
                      //                 borderRadius: BorderRadius.circular(6.r),
                      //                 color: AppColors.currentStatusColor),
                      //             child: Padding(
                      //               padding: EdgeInsets.symmetric(
                      //                   vertical: 8.h, horizontal: 12.w),
                      //               child: Row(
                      //                 mainAxisAlignment:
                      //                     MainAxisAlignment.spaceBetween,
                      //                 children: [
                      //                   Text(
                      //                     "Full Shot 2024",
                      //                     style: TextStyle(
                      //                         fontSize: 14.sp,
                      //                         color: Colors.black,
                      //                         fontWeight: FontWeight.w400),
                      //                   ),
                      //                   CircleAvatar(
                      //                     radius: 8.r,
                      //                     backgroundColor: AppColors
                      //                         .currentStatusCompletedColor,
                      //                     child: Icon(Icons.check,
                      //                         size: 14.sp, color: Colors.white),
                      //                   )
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //           Container(
                      //             decoration: BoxDecoration(
                      //                 borderRadius: BorderRadius.circular(6.r),
                      //                 color: AppColors.currentStatusColor),
                      //             child: Padding(
                      //               padding: EdgeInsets.symmetric(
                      //                   vertical: 8.h, horizontal: 12.w),
                      //               child: Row(
                      //                 mainAxisAlignment:
                      //                     MainAxisAlignment.spaceBetween,
                      //                 children: [
                      //                   Text(
                      //                     "MMR",
                      //                     style: TextStyle(
                      //                         fontSize: 14.sp,
                      //                         color: Colors.black,
                      //                         fontWeight: FontWeight.w400),
                      //                   ),
                      //                   CircleAvatar(
                      //                     radius: 8.r,
                      //                     backgroundColor: AppColors
                      //                         .currentStatusCompletedColor,
                      //                     child: Icon(Icons.check,
                      //                         size: 14.sp, color: Colors.white),
                      //                   )
                      //                 ],
                      //               ),
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // )
                    ],
                  )),
              // SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildStatusCard(String label, String value,
    {bool isHighlight = false,
    Color color = AppColors.currentStatusColor,
    Color textColor = AppColors.currentStatusCompletedColor}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(6.r),
      color: color,
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              color: isHighlight ? textColor : Colors.black,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildShimmer({required double width, required double height}) {
  return Shimmer.fromColors(
    baseColor: Colors.grey.shade100,
    highlightColor: Colors.grey.shade100,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(6.r),
      ),
    ),
  );
}

class GridItem {
  final String label;
  final String sublabel;
  final String routeName;
  final Color color1;
  final Color color2;
  GridItem({
    required this.label,
    required this.sublabel,
    required this.routeName,
    required this.color1,
    required this.color2,
  });
}

List<GridItem> gridItems = [
  GridItem(
      color1: AppColors.color1Blood,
      color2: AppColors.color2Blood,
      label: "O Positive",
      sublabel: "Blood Group",
      routeName: AppRoutes.login),
  GridItem(
      color1: AppColors.color1Allergy,
      color2: AppColors.color2Allergy,
      label: "Peanuts, Shellfish",
      sublabel: "Allergies",
      routeName: AppRoutes.login),
  GridItem(
      color1: AppColors.color1Vitamins,
      color2: AppColors.color2Vitamins,
      label: "Mutivitatamins",
      sublabel: "Current Medications",
      routeName: AppRoutes.login),
  GridItem(
      color1: AppColors.color1Illness,
      color2: AppColors.color2Illness,
      label: "N/A",
      sublabel: "Recent Illness",
      routeName: AppRoutes.login),
];
