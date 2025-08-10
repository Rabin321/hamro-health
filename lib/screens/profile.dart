import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:hamrohealth/app/app_colors.dart';
import 'package:hamrohealth/app/app_images.dart';

import 'dart:math' as math;

class Profile extends StatefulWidget {
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  int selectedTabIndex = 0;
  int selectedTimeIndex = 1; // Default to 4:00 PM

  final List<String> tabLabels = ['Overview', 'Medical', 'Report', 'Graph'];
  final List<String> tabIconPaths = [
    AppImagePath.overview,
    AppImagePath.medicall,
    AppImagePath.report,
    AppImagePath.graph,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.buttonColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    'Health Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Student Dashboard',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 20),

                  // Profile Card
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.orange,
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Sugam Limbu',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Dob: 2072/01/01',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Content Section with Stack for overlapping tab
            Expanded(
              child: Stack(
                children: [
                  // White background container
                  Container(
                    margin: EdgeInsets.only(top: 40),
                    decoration: BoxDecoration(
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: 60, left: 20, right: 20, bottom: 20),
                      child: SingleChildScrollView(
                        child: _buildContent(),
                      ),
                    ),
                  ),

                  // Overlapping Tab Navigation
                  Positioned(
                    top: 10,
                    left: 20,
                    right: 20,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: List.generate(4, (index) {
                          bool isSelected = selectedTabIndex == index;
                          return Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedTabIndex = index;
                                });
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.2),
                                            blurRadius: 4,
                                            offset: Offset(0, 2),
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: SvgPicture.asset(
                                          tabIconPaths[index],
                                          color: isSelected
                                              ? Colors.black
                                              : Color(0xFF5B9BD5)),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      tabLabels[index],
                                      style: TextStyle(
                                        color: isSelected
                                            ? AppColors.buttonColor
                                            : Colors.grey,
                                        fontSize: 12,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (selectedTabIndex) {
      case 1: // Medical tab
        return _buildMedicalContent();
      case 2: // Report tab
        return _buildReportContent();
      case 3: // Graph tab
        return ChartsWidget();
      default: // Overview tab
        return _buildOverviewContent();
    }
  }

  Widget _buildOverviewContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        Text(
          'Medical Overview',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 16),

        // Medical Cards Grid
        Row(
          children: [
            Expanded(
                child: _buildMedicalCard(
              "Heart Rate",
              "72 bpm",
              LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.color1Blood,
                  AppColors.color2Blood,
                ],
              ),
            )),
            SizedBox(width: 12),
            Expanded(
              child: _buildMedicalCard(
                'Peanuts, Shellfish',
                'Allergies',
                LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.color1Allergy,
                    AppColors.color2Allergy,
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildMedicalCard(
                'Multivitamins',
                'Current Medications',
                LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.color1Vitamins,
                    AppColors.color2Vitamins,
                  ],
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _buildMedicalCard(
                'N/A',
                'Chronic Conditions',
                LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.color1Illness,
                    AppColors.color2Illness,
                  ],
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),

        // Last Updated Text
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'Last updated: 6/15/2023',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ),
        SizedBox(height: 24),

        // Current Status Section
        Text(
          'Current Status',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 16),

        // Status Items
        _buildStatusItem(
            'Vaccination Up to Date', 'Completed', Color(0xFF4CAF50)),
        SizedBox(height: 12),
        _buildStatusItem('Annual Checkup', 'Dec 10', Color(0xFF5B9BD5)),
        SizedBox(height: 12),
        _buildStatusItem('Dental Checkup', 'Jan 5', Color(0xFF5B9BD5)),
      ],
    );
  }

  Widget _buildMedicalContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Add New Medicine Button
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16),
          margin: EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.buttonColor,
                AppColors.buttonColor.withOpacity(0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text(
                'Add New Medicine',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        // Medicine Cards
        _buildMedicineCard(
          'Amoxicillin',
          '250mg • Morning Medicine',
          Icons.visibility_outlined,
          Icons.edit_outlined,
          Icons.delete_outline,
        ),
        SizedBox(height: 12),

        _buildMedicineCard(
          'Children Vitamin',
          '100mg • Morning Medicine',
          Icons.visibility_outlined,
          Icons.edit_outlined,
          Icons.delete_outline,
        ),
        SizedBox(height: 20),

        // Time Selection
        Row(
          children: [
            _buildTimeButton('8:00 AM', 0),
            SizedBox(width: 12),
            _buildTimeButton('4:00 PM', 1),
            SizedBox(width: 12),
            _buildTimeButton('12:00 AM', 2),
          ],
        ),
        SizedBox(height: 20),

        // Current Medicine Card
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFFF9C4),
                Color(0xFFFFF59D),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Amoxicillin',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                '250mg • Morning Medicine',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Next Dose Due',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Text(
                '4:00 PM',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Don\'t Forget to take pills',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black45,
                ),
              ),
              SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.buttonColor,
                      AppColors.buttonColor.withOpacity(0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Take Dose Now',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReportContent() {
    return Center(
      child: Text(
        'Report Content\nComing Soon',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildGraphContent() {
    return Center(
      child: Text(
        'Graph Content\nComing Soon',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildMedicineCard(String title, String subtitle, IconData viewIcon,
      IconData editIcon, IconData deleteIcon) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  // Handle view action
                },
                child: Icon(viewIcon, color: Colors.blue, size: 20),
              ),
              SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  // Handle edit action
                },
                child: Icon(editIcon, color: Colors.orange, size: 20),
              ),
              SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  // Handle delete action
                },
                child: Icon(deleteIcon, color: Colors.red, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeButton(String time, int index) {
    bool isSelected = selectedTimeIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTimeIndex = index;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? Colors.green : Colors.grey.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              time,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMedicalCard(
      String title, String subtitle, LinearGradient gradient) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusItem(String title, String status, Color statusColor) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChartsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bar Chart Section
          Text(
            'Health Statistics',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 16),

          Container(
            width: double.infinity,
            height: 250,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1E3A8A),
                  Color(0xFF1E40AF),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Monthly Clinic Visits',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.more_horiz, color: Colors.white, size: 20),
                  ],
                ),
                SizedBox(height: 20),
                Expanded(
                  child: CustomPaint(
                    size: Size(double.infinity, double.infinity),
                    painter: BarChartPainter(),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 32),

          // Pie Chart Section
          Text(
            'Health Categories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 16),

          Container(
            width: double.infinity,
            height: 300,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF6366F1),
                  Color(0xFF8B5CF6),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Health Distribution',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.more_horiz, color: Colors.white, size: 20),
                  ],
                ),
                SizedBox(height: 20),
                Expanded(
                  child: Row(
                    children: [
                      // Pie Chart
                      Expanded(
                        flex: 2,
                        child: CustomPaint(
                          size: Size(double.infinity, double.infinity),
                          painter: PieChartPainter(),
                        ),
                      ),

                      // Legend
                      Expanded(
                        flex: 1,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildLegendItem(
                                'Checkups', Color(0xFF4CAF50), '35%'),
                            SizedBox(height: 12),
                            _buildLegendItem(
                                'Medication', Color(0xFFFF9800), '25%'),
                            SizedBox(height: 12),
                            _buildLegendItem('Tests', Color(0xFF2196F3), '20%'),
                            SizedBox(height: 12),
                            _buildLegendItem(
                                'Emergency', Color(0xFFF44336), '20%'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, String percentage) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                percentage,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class BarChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final barWidth = size.width / 15;
    final maxHeight = size.height - 30;

    // Sample data for 12 months
    final data = [40, 65, 45, 80, 35, 90, 55, 70, 45, 60, 85, 50];
    final months = [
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

    final maxValue = data.reduce(math.max).toDouble();

    for (int i = 0; i < data.length; i++) {
      final barHeight = (data[i] / maxValue) * maxHeight;
      final x = (i + 1) * barWidth;

      // Create gradient for each bar
      final rect = Rect.fromLTWH(
          x, size.height - barHeight - 20, barWidth * 0.6, barHeight);
      final gradient = LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [
          Colors.lightBlueAccent,
          Colors.white,
        ],
      );

      final paint = Paint()..shader = gradient.createShader(rect);

      // Draw bar
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(4)),
        paint,
      );

      // Draw month labels
      final textPainter = TextPainter(
        text: TextSpan(
          text: months[i],
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 10,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x + (barWidth * 0.6 - textPainter.width) / 2, size.height - 15),
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class PieChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 3;

    // Data for pie chart
    final data = [35.0, 25.0, 20.0, 20.0]; // percentages
    final colors = [
      Color(0xFF4CAF50), // Green - Checkups
      Color(0xFFFF9800), // Orange - Medication
      Color(0xFF2196F3), // Blue - Tests
      Color(0xFFF44336), // Red - Emergency
    ];

    double startAngle = -math.pi / 2; // Start from top

    for (int i = 0; i < data.length; i++) {
      final sweepAngle = (data[i] / 100) * 2 * math.pi;

      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.fill;

      // Draw pie slice
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        paint,
      );

      // Add white border between slices
      final borderPaint = Paint()
        ..color = Colors.white
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        borderPaint,
      );

      startAngle += sweepAngle;
    }

    // Draw center circle for donut effect
    final centerPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.4, centerPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
