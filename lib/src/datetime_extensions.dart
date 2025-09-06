extension DateTimeExtensions on DateTime {
  /// Returns human readable "time ago".
  String get timeAgo {
    final diff = DateTime.now().difference(this);
    if (diff.inSeconds < 60) return "${diff.inSeconds}s ago";
    if (diff.inMinutes < 60) return "${diff.inMinutes}m ago";
    if (diff.inHours < 24) return "${diff.inHours}h ago";
    if (diff.inDays < 7) return "${diff.inDays}d ago";
    if (diff.inDays < 30) return "${(diff.inDays / 7).floor()}w ago";
    if (diff.inDays < 365) return "${(diff.inDays / 30).floor()}mo ago";
    return "${(diff.inDays / 365).floor()}y ago";
  }

  /// Start and end of the day
  DateTime get startOfDay => DateTime(year, month, day);
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59);

  /// Start and end of the month
  DateTime get startOfMonth => DateTime(year, month, 1);
  DateTime get endOfMonth => DateTime(year, month + 1, 0, 23, 59, 59);

  /// Start and end of the year
  DateTime get startOfYear => DateTime(year, 1, 1);
  DateTime get endOfYear => DateTime(year, 12, 31, 23, 59, 59);

  /// Checks
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }

  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }

  bool get isWeekend => weekday == DateTime.saturday || weekday == DateTime.sunday;
  bool get isWeekday => !isWeekend;

  /// Age calculation (useful for DOB).
  int get age {
    final today = DateTime.now();
    int age = today.year - year;
    if (today.month < month || (today.month == month && today.day < day)) {
      age--;
    }
    return age;
  }

  /// Format into yyyy-MM-dd
  String get yMd => "$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}";

  /// Format into dd/MM/yyyy
  String get dMy => "${day.toString().padLeft(2, '0')}/${month.toString().padLeft(2, '0')}/$year";

  /// Format into HH:mm
  String get hm => "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}";

  /// Add or subtract days easily
  DateTime addDays(int days) => add(Duration(days: days));
  DateTime subtractDays(int days) => subtract(Duration(days: days));

  /// Next or previous weekday
  DateTime next(int weekday) {
    var date = this;
    do {
      date = date.add(const Duration(days: 1));
    } while (date.weekday != weekday);
    return date;
  }

  DateTime previous(int weekday) {
    var date = this;
    do {
      date = date.subtract(const Duration(days: 1));
    } while (date.weekday != weekday);
    return date;
  }
}
