import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/app/app_images.dart';
import 'package:hamrohealth/screens/chat.dart';
import 'package:hamrohealth/screens/calender.dart';
import 'package:hamrohealth/screens/events.dart';
import 'package:hamrohealth/screens/homepage.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hamrohealth/screens/profile.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  _CustomBottomNavBarState createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomePage(),
    const CalenderScreen(),
    const ChatScreen(),
    const Events(),
    const Profile(),
  ];

  final PageController _pageController = PageController();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.jumpToPage(index);

    // Update system nav bar color
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      systemNavigationBarColor: AppColors.bottomNavBarColor,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));
  }

  @override
  void initState() {
    super.initState();
    // Set system navigation bar color initially
    // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    //   statusBarColor: Colors.transparent,
    //   systemNavigationBarColor: AppColors.bottomNavBarColor,
    //   systemNavigationBarIconBrightness: Brightness.light,
    // ));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bottomNavBarColor,
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          children: _screens,
          physics: const NeverScrollableScrollPhysics(),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.bottomNavBarColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 1.r,
              spreadRadius: 1.r,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(6.w),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12.r),
              topRight: Radius.circular(12.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  icon: AppImagePath.homeB,
                  label: "Home",
                  index: 0,
                ),
                _buildNavItem(
                  icon: AppImagePath.calenderB,
                  label: "Calendar",
                  index: 1,
                ),
                _buildChatItem(index: 2),
                _buildNavItem(
                  icon: AppImagePath.eventB,
                  label: "Events",
                  index: 3,
                ),
                _buildNavItem(
                  icon: AppImagePath.profileB,
                  label: "Profile",
                  index: 4,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required String icon,
    required String label,
    required int index,
  }) {
    final isSelected = _selectedIndex == index;
    final Color iconColor = isSelected ? Colors.white : Colors.grey;

    return InkWell(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            icon,
            color: iconColor,
            height: 16.h,
          ),
          Text(
            label,
            style: TextStyle(
              color: iconColor,
              fontWeight: FontWeight.w500,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatItem({required int index}) {
    final isSelected = _selectedIndex == index;

    return InkWell(
      onTap: () => _onItemTapped(index),
      child: CircleAvatar(
        radius: 24.r,
        backgroundColor: isSelected ? Colors.white : Colors.grey[300],
        child: SvgPicture.asset(
          AppImagePath.chatB,
          color: isSelected ? AppColors.buttonColor : Colors.black,
          height: 18.h,
        ),
      ),
    );
  }
}
