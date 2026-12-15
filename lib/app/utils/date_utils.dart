// Lightweight, dependency-free date parsing/formatting helpers.

DateTime? parseDateFromString(String dateString) {
  try {
    final parts = dateString.split(' ');
    if (parts.length < 3) return null;

    final day = int.tryParse(parts[0]);
    final year = int.tryParse(parts[2]);
    if (day == null || year == null) return null;

    final monthIndex = getMonthIndexFromName(parts[1]);
    if (monthIndex == -1) return null;

    return DateTime(year, monthIndex, day);
  } catch (_) {
    return null;
  }
}

int getMonthIndexFromName(String monthName) {
  const monthNames = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  return monthNames.indexOf(monthName) + 1;
}

String getMonthNameFromIndex(int monthIndex) {
  const monthNames = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  return monthNames[monthIndex - 1];
}

String getDayNameFromWeekday(int weekday) {
  const dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  return dayNames[weekday - 1];
}

String formatDateForDisplay(DateTime date) {
  final dayName = getDayNameFromWeekday(date.weekday);
  final monthName = getMonthNameFromIndex(date.month);
  return '$dayName, ${date.day} $monthName ${date.year}';
}
