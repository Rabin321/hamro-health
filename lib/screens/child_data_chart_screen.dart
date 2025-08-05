import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hamrohealth/cubit/get_all_chart_data/get_all_chart_data_cubit.dart';
import 'package:hamrohealth/model/get_all_chart_data_response_model.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:hamrohealth/app/app_colors.dart';

import 'package:hamrohealth/cubit/get_child_profile/get_child_profile_cubit.dart';

class ChildDataChartPage extends StatefulWidget {
  const ChildDataChartPage({super.key});

  @override
  State<ChildDataChartPage> createState() => _ChildDataChartPageState();
}

class _ChildDataChartPageState extends State<ChildDataChartPage> {
  @override
  void initState() {
    super.initState();
    _initializeIdAndFetchData();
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
                      // Top Section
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
                                Text(
                                  'Events',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  "${user?.data?.child?.fullName ?? ""}'s Health Overview",
                                  style: TextStyle(
                                      color: Colors.grey[200], fontSize: 14.sp),
                                ),
                                SizedBox(height: 30.h),
                              ],
                            ),
                          );
                        },
                      ),
                      // Bottom Section with Charts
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
                          padding: EdgeInsets.all(18.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Clinic Visit (Bar Chart)",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.sp)),
                              SizedBox(height: 12.h),
                              SizedBox(
                                height: 200,
                                child: BarChart(
                                  BarChartData(
                                    borderData: FlBorderData(show: false),
                                    titlesData: FlTitlesData(
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          getTitlesWidget: (value, _) {
                                            const months = [
                                              'Jan',
                                              'Feb',
                                              'Mar',
                                              'Apr',
                                              'May',
                                              'Jun',
                                              'Jul',
                                              'Aug',
                                              'Sep',
                                              'Oct',
                                              'Nov',
                                              'Dec'
                                            ];
                                            return Text(
                                                months[value.toInt() % 12],
                                                style:
                                                    TextStyle(fontSize: 10.sp));
                                          },
                                          reservedSize: 30,
                                        ),
                                      ),
                                      leftTitles: AxisTitles(
                                        sideTitles:
                                            SideTitles(showTitles: false),
                                      ),
                                      rightTitles: AxisTitles(
                                        sideTitles:
                                            SideTitles(showTitles: false),
                                      ),
                                      topTitles: AxisTitles(
                                        sideTitles:
                                            SideTitles(showTitles: false),
                                      ),
                                    ),
                                    barGroups: List.generate(12, (index) {
                                      return BarChartGroupData(
                                        x: index,
                                        barRods: [
                                          BarChartRodData(
                                            toY: (index * 7 % 100).toDouble(),
                                            color: AppColors.buttonColor,
                                            width: 12,
                                            borderRadius:
                                                BorderRadius.circular(4.r),
                                          ),
                                        ],
                                      );
                                    }),
                                  ),
                                ),
                              ),
                              SizedBox(height: 24.h),
                              Text("Parents Informed (Pie Chart)",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16.sp)),
                              SizedBox(
                                height: 160,
                                child: PieChart(
                                  PieChartData(
                                    sections: [
                                      PieChartSectionData(
                                        value: 65,
                                        title: 'Yes',
                                        color: Colors.green,
                                        titleStyle: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12.sp),
                                      ),
                                      PieChartSectionData(
                                        value: 35,
                                        title: 'No',
                                        color: Colors.red,
                                        titleStyle: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12.sp),
                                      ),
                                    ],
                                    sectionsSpace: 4,
                                    centerSpaceRadius: 30,
                                  ),
                                ),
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
}
