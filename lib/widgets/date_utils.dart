String _two(int n) => n.toString().padLeft(2, '0');

/// Формат: 20.01.2027
String formatDate(DateTime d) => '${_two(d.day)}.${_two(d.month)}.${d.year}';

/// Формат: 09:00
String formatTime(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}';

/// Формат: "X дена, Y часа"
String formatRemaining(Duration duration) {
  final days = duration.inDays;
  final hours = duration.inHours.remainder(24);
  return '$days дена, $hours часа';
}
