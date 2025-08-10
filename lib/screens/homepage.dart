// home_page.dart
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/app/app_images.dart';
import 'package:hamrohealth/app/utils/routers_logic/app_routes.dart';
import 'package:hamrohealth/app/widgets/customBottomNavBar.dart';
import 'package:hamrohealth/app/widgets/customShimmer.dart';
import 'package:hamrohealth/cubit/get_child_profile/get_child_profile_cubit.dart';
import 'package:hamrohealth/cubit/get_user_data/get_user_data_cubit.dart';
import 'package:hamrohealth/cubit/recent_updates/recent_updates_cubit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  IconData _getIconForType(String? type) {
    switch (type?.toLowerCase()) {
      case 'medication':
        return Icons.check_circle;
      case 'alert':
        return Icons.warning;
      case 'incident':
        return Icons.error;
      default:
        return Icons.notifications;
    }
  }

  Color _getColorForType(String? type) {
    switch (type?.toLowerCase()) {
      case 'medical_report':
        return Colors.green;
      case 'message':
        return Colors.orange;
      case 'incident':
        return Colors.red;
      default:
        return Colors.blueGrey;
    }
  }

  String _formatTime(BuildContext context, DateTime? date) {
    if (date == null) return "";
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return "Today, ${TimeOfDay.fromDateTime(date).format(context)}";
    } else if (difference.inDays == 1) {
      return "Yesterday, ${TimeOfDay.fromDateTime(date).format(context)}";
    } else {
      return "${date.year}/${date.month}/${date.day}";
    }
  }

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();
  String _id = "";

  @override
  void initState() {
    super.initState();
    _initializeIdAndFetchData();
  }

  Future<void> _initializeIdAndFetchData() async {
    _id = await _secureStorage.read(key: "id") ?? "";
    log("Fetched ID: $_id");
    await _fetchDatas();
  }

  Future<void> _fetchDatas() async {
    await context
        .read<GetChildProfileCubit>()
        .fetchChildProfile(context: context, id: int.tryParse(_id) ?? 0);
    // await context
    //     .read<RecentUpdatesCubit>()
    //     .fetchRecentUpdates(context: context);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        // statusBarColor: AppColors.buttonColor,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        // backgroundColor: AppColors.buttonColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Top Section
                BlocBuilder<GetChildProfileCubit, GetChildProfileState>(
                  builder: (context, state) {
                    final detail = state.childProfile?.data?.child;
                    final name = detail?.fullName ?? "Hello";
                    final dob = detail?.dob ?? "";

                    return Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                          horizontal: 18.w, vertical: 18.h),
                      decoration: const BoxDecoration(
                        color: AppColors.buttonColor,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.logout,
                                  size: 22.sp,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: Text(
                                        "Logout Confirmation",
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      content: Text(
                                        "Are you sure you want to logout?",
                                        style: TextStyle(fontSize: 14.sp),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context)
                                                .pop(); // Dismiss the dialog
                                          },
                                          child: Text(
                                            "Cancel",
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 14.sp),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context)
                                                .pop(); // Dismiss dialog first
                                            Navigator.pushNamedAndRemoveUntil(
                                              context,
                                              AppRoutes.login,
                                              (route) => false,
                                            );
                                          },
                                          child: Text(
                                            "Logout",
                                            style: TextStyle(
                                                color: Colors.red,
                                                fontSize: 14.sp),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                          Text('Good Morning!',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.w500)),
                          Text("Managing Sugam Limbu's's Health Care",
                              style: TextStyle(
                                  color: Colors.grey[200], fontSize: 14.sp)),
                          SizedBox(height: 20.h),
                          Container(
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Sugam Limbu",
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            letterSpacing: 1,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        "DOB: 2072/01/01",
                                        style: TextStyle(
                                            fontSize: 12.sp,
                                            letterSpacing: 1,
                                            color: Colors.grey[100],
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                  // const Spacer(),
                                  // Icon(Icons.keyboard_arrow_right,
                                  //     size: 18.h, color: Colors.white),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),

                // Bottom Section
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14.r),
                      topRight: Radius.circular(14.r),
                    ),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
                    child: Wrap(
                      spacing: 12.h,
                      runSpacing: 12.h,
                      children: [
                        Row(children: [
                          Text(
                            'Quick Actions',
                            style: TextStyle(
                                fontSize: 14.sp, fontWeight: FontWeight.w600),
                          ),
                        ]),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: gridItems.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12.w,
                            mainAxisSpacing: 12.h,
                            childAspectRatio: 1.2,
                          ),
                          itemBuilder: (context, index) {
                            final item = gridItems[index];
                            return GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, item.routeName);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: item.backgroundColor,
                                  borderRadius: BorderRadius.circular(16.r),
                                  border: Border.all(
                                    color: Colors.grey[300]!,
                                    width: 1.w,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      item.svg,
                                      height: 32.sp,
                                      color: Colors.black,
                                    ),
                                    SizedBox(height: 10.h),
                                    Text(
                                      item.label,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      item.sublabel,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: Colors.grey[700],
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 20.h),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.homeContainertopgradientColor,
                                  AppColors.homeContainerbottomgradientColor,
                                ],
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 18.h, horizontal: 34.w),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 8.h),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 15.r,
                                          backgroundImage: const AssetImage(
                                              AppImagePath.splash),
                                        ),
                                        SizedBox(width: 10.w),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text("Sarita",
                                                style: TextStyle(
                                                    fontSize: 16.sp,
                                                    letterSpacing: 1,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.white)),
                                            Text("School Health Nurse",
                                                style: TextStyle(
                                                    fontSize: 12.sp,
                                                    letterSpacing: 1,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.white)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          "test studentt took his inhaler as scheduled. He's feeling much better now and back in class.",
                                          style: TextStyle(
                                              fontSize: 12.sp,
                                              letterSpacing: 1,
                                              color: Colors.white,
                                              fontWeight: FontWeight.w400),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 4.h,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Flexible(
                                        child: Text("Today, 10:30 AM",
                                            style: TextStyle(
                                                fontSize: 12.sp,
                                                letterSpacing: 1,
                                                color: Colors.white70,
                                                fontWeight: FontWeight.w400)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        BlocBuilder<RecentUpdatesCubit, RecentUpdatesState>(
                          builder: (context, state) {
                            if (state.status == RecentUpdatesStatus.loading) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Recent Updates',
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 12.h),
                                  const ShimmerNotificationCard(),
                                ],
                              );
                            }

                            final updates = state.updates;

                            if (updates == null || updates.isEmpty) {
                              return const SizedBox.shrink();
                            }

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Recent Updates',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                ...updates.map((update) {
                                  final iconData = _getIconForType(update.type);
                                  final color = _getColorForType(update.type);
                                  final formattedTime =
                                      _formatTime(context, update.date);

                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 12.h),
                                    child: NotificationCard(
                                      isNotification: true,
                                      icon: iconData,
                                      color: color,
                                      title: update.type ?? "Update",
                                      subtitle: update.description ?? "",
                                      time: formattedTime,
                                    ),
                                  );
                                }).toList(),
                              ],
                            );
                          },
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: 10.h),
                          child: Row(children: [
                            Text(
                              'Follow-ups',
                              style: TextStyle(
                                  fontSize: 14.sp, fontWeight: FontWeight.w600),
                            ),
                          ]),
                        ),
                        const NotificationCard(
                          isNotification: false,
                          icon: Icons.error,
                          color: Colors.red,
                          title: "Dental Checkup",
                          subtitle: "Dental Checkup at school premises",
                          time: "2082-04-05, 3:30 pm",
                        ),
                      ],
                    ),
                  ),
                ),
                // SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GridItem {
  final String svg;
  final String label;
  final String sublabel;
  final String routeName;
  final Color backgroundColor;
  GridItem({
    required this.svg,
    required this.label,
    required this.sublabel,
    required this.routeName,
    required this.backgroundColor,
  });
}

List<GridItem> gridItems = [
  GridItem(
      backgroundColor: AppColors.chatColor,
      svg: AppImagePath.chat,
      label: "Chat With Nurse",
      sublabel: "Send Message",
      routeName: AppRoutes.chatScreen),
  GridItem(
      backgroundColor: AppColors.medicalColor,
      svg: AppImagePath.medical,
      label: "Medical Report",
      sublabel: "View",
      routeName: AppRoutes.childDataChartPage),
  GridItem(
      backgroundColor: AppColors.emergencyColor,
      svg: AppImagePath.emergency,
      label: "Emergency Info",
      sublabel: " Contact & Alert",
      routeName: AppRoutes.emergencyInfoScreen),
  GridItem(
      backgroundColor: AppColors.childColor,
      svg: AppImagePath.childProfile,
      label: "Child Profile",
      sublabel: "Health Overview",
      routeName: AppRoutes.profile),
];

//

class NotificationCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String time;
  final bool isNotification;

  const NotificationCard({
    Key? key,
    required this.isNotification,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.time,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.2), // Light background based on color
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Colored left bar
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 1.w),
              child: Container(
                width: 4.w,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
            ),
            // Content
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                    top: 16.h, left: 16.w, right: 16.w, bottom: 6.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (isNotification)
                          Padding(
                            padding: EdgeInsets.only(right: 6.w),
                            child: Icon(icon, color: color, size: 20.sp),
                          ),
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        if (!isNotification) ...[
                          Spacer(),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  vertical: 2.h, horizontal: 6.w),
                              child: Text(
                                "Upcoming",
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                          )
                        ]
                      ],
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.black45,
                      ),
                    ),
                    if (!isNotification)
                      Padding(
                        padding: EdgeInsets.only(top: 18.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            MaterialButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: Text(
                                        "This event will be notified after 3 days",
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context)
                                                .pop(); // Close the dialog
                                          },
                                          child: Text(
                                            "OK",
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.blue,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              color: Colors.blue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                "Remind me later",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            MaterialButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                    context, AppRoutes.calenderScreen);
                              },
                              color: Colors.blue,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                "Schedule Now",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
