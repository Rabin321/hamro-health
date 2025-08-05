import 'package:nepali_date_picker/nepali_date_picker.dart';

class AppHelpers {
  static bool isSameDayForBS(NepaliDateTime? dateA, NepaliDateTime? dateB) {
    return dateA?.year == dateB?.year &&
        dateA?.month == dateB?.month &&
        dateA?.day == dateB?.day;
  }

  static bool isSameDayForAD(DateTime? dateA, DateTime? dateB) {
    return dateA?.year == dateB?.year &&
        dateA?.month == dateB?.month &&
        dateA?.day == dateB?.day;
  }

  static bool isTodayForBS(NepaliDateTime date) {
    return isSameDayForBS(date, NepaliDateTime.now());
  }

  static String getDayName(int dayIndex) {
    switch (dayIndex) {
      case 7:
        return 'Sunday';
      case 1:
        return 'Monday';
      case 2:
        return 'Tuesday';
      case 3:
        return 'Wednesday';
      case 4:
        return 'Thursday';
      case 5:
        return 'Friday';
      case 6:
        return 'Saturday';
      default:
        return '';
    }
  }

  static int getDayIndex(String dayName) {
    switch (dayName.toLowerCase()) {
      case 'sunday':
        return 7;
      case 'monday':
        return 1;
      case 'tuesday':
        return 2;
      case 'wednesday':
        return 3;
      case 'thursday':
        return 4;
      case 'friday':
        return 5;
      case 'saturday':
        return 6;
      default:
        return -1;
    }
  }
}
