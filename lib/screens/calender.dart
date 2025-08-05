import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/cubit/get_child_profile/get_child_profile_cubit.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart' as picker;
import 'package:nepali_utils/nepali_utils.dart';

class CalenderScreen extends StatefulWidget {
  const CalenderScreen({super.key});

  @override
  State<CalenderScreen> createState() => _CalenderScreenState();
}

class _CalenderScreenState extends State<CalenderScreen> {
  NepaliDateTime? _selectedDate;
  // late NepaliDateTime vaccinatedDate;
  late NepaliDateTime scheduleDate;
  late NepaliDateTime _focusedMonth;

  @override
  void initState() {
    super.initState();
    scheduleDate = NepaliDateTime(2081, 10, 5);
    _focusedMonth = scheduleDate;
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

  bool _isSameDay(NepaliDateTime? d1, NepaliDateTime? d2) {
    if (d1 == null || d2 == null) return false;
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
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
                      /// TOP BLUE SECTION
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
                                  'Calendar',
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

                      /// WHITE CONTENT SECTION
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
                              horizontal: 16.w, vertical: 16.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// CALENDAR
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.8),
                                      spreadRadius: 1,
                                      blurRadius: 5,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                height: 250.h,
                                child: picker.CalendarDatePicker(
                                  selectedDayDecoration: BoxDecoration(
                                    color: Colors.purple.shade100,
                                    shape: BoxShape.circle,
                                  ),
                                  initialDate: _focusedMonth,
                                  firstDate: NepaliDateTime(1969),
                                  lastDate: NepaliDateTime(2099),
                                  onDisplayedMonthChanged: (date) {
                                    setState(() {
                                      _focusedMonth = date;
                                    });
                                  },
                                  onDateChanged: (date) {
                                    setState(() {
                                      _selectedDate = date;
                                    });
                                  },
                                  dayBuilder: (day) {
                                    // final isVaccinated =
                                    //     _isSameDay(day, vaccinatedDate);
                                    final isScheduled =
                                        _isSameDay(day, scheduleDate);
                                    final isSelected =
                                        _isSameDay(day, _selectedDate);

                                    Color? bgColor;
                                    Color borderColor = Colors.transparent;

                                    // if (isVaccinated) {
                                    //   bgColor = Colors.green.withOpacity(0.5);
                                    // }
                                    if (isScheduled) {
                                      bgColor = Colors.orange.withOpacity(0.5);
                                    } else if (isSelected) {
                                      bgColor = Colors.purple.shade100;
                                    }

                                    return Container(
                                      decoration: BoxDecoration(
                                        color: bgColor,
                                        borderRadius:
                                            BorderRadius.circular(8.r),
                                        border: Border.all(color: borderColor),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        '${day.day}',
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),

                              SizedBox(height: 20.h),

                              /// INCIDENT
                              Text("Dental Checkup",
                                  style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w500)),
                              SizedBox(height: 6.h),
                              Text("Dental Checkup at school premises",
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500)),
                              SizedBox(height: 30.h),

                              /// LEGEND
                              Text("Color Legend:",
                                  style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(height: 5.h),
                              // _buildLegend(Colors.green, "Vaccinated Date"),
                              _buildLegend(Colors.orange, "Scheduled Date"),
                              _buildLegend(
                                  Colors.purple.shade100, "Selected Date"),
                              SizedBox(height: 20.h),

                              /// SAVE BUTTON
                              MaterialButton(
                                onPressed: () {
                                  if (_selectedDate != null) {
                                    final date =
                                        _selectedDate!.format("yyyy-MM-dd");
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(SnackBar(
                                      content:
                                          Text("Selected reminder date: $date"),
                                      backgroundColor: Colors.deepPurple,
                                    ));
                                    Navigator.pop(context);
                                  } else {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                      content: Text("Please select a date."),
                                      backgroundColor: Colors.red,
                                    ));
                                  }
                                },
                                color: Colors.deepPurple,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.r)),
                                padding: EdgeInsets.symmetric(
                                    vertical: 10.h, horizontal: 20.w),
                                minWidth: double.infinity,
                                child: Text("Save",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w500)),
                              )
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

  Widget _buildLegend(Color color, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            color: color,
            margin: const EdgeInsets.only(right: 10),
          ),
          Text(label),
        ],
      ),
    );
  }
}
