import 'package:intl/intl.dart';

extension DateTimeExtenstion on DateTime {
  String ddmmYYYY() {
    return DateFormat('d.M.yyyy').format(this);
  }

  String ddmm() {
    return DateFormat('d.M.').format(this);
  }
}

extension DurationExtension on Duration {
  String formatDuration() {
    final safeDuration = isNegative ? Duration.zero : this;
    final totalMinutes = safeDuration.inMinutes;
    if (totalMinutes < 60) {
      return '${totalMinutes}m';
    }

    if (safeDuration < const Duration(days: 1)) {
      final hours = safeDuration.inHours;
      final minutes = totalMinutes - hours * 60;
      return minutes == 0 ? '${hours}h' : '${hours}h ${minutes}m';
    }

    final days = safeDuration.inDays;
    final hours = safeDuration.inHours - days * 24;
    return hours == 0 ? '${days}d' : '${days}d ${hours}h';
  }
}
