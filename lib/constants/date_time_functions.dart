

import 'package:intl/intl.dart';

String calculateDuration(String fromTime, String toTime) {
  final fromParts = fromTime.split(":");
  final toParts = toTime.split(":");

  final from = DateTime(
    0,
    0,
    0,
    int.parse(fromParts[0]),
    int.parse(fromParts[1]),
  );

  final to = DateTime(
    0,
    0,
    0,
    int.parse(toParts[0]),
    int.parse(toParts[1]),
  );

  final difference = to.difference(from);

  final hours = difference.inHours;
  final minutes = difference.inMinutes.remainder(60);

  return "${hours}h ${minutes}m";
}



String formatDate(String isoDate) {
  final date =
      DateTime.parse(isoDate).toLocal();

  return DateFormat('MMM dd, yyyy')
      .format(date);
}

String formatTime(String time) {

  final parts = time.split(":");

  final hour =
      int.parse(parts[0]);

  final minute =
      int.parse(parts[1]);

  final dateTime = DateTime(
    2026,
    1,
    1,
    hour,
    minute,
  );

  return DateFormat('hh:mm a')
      .format(dateTime);
}