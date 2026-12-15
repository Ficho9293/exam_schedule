import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import 'date_utils.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool past = exam.isPast;
    final Color accent = past ? Colors.grey.shade600 : Colors.indigo;
    final Color background =
        past ? Colors.grey.shade200 : Colors.indigo.shade50;

    return Card(
      color: background,
      elevation: past ? 1 : 4,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: accent.withValues(alpha: 0.4)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.school, color: accent),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: past ? Colors.grey.shade700 : Colors.black87,
                        decoration: past ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: past ? Colors.grey : Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      past ? 'Поминат' : 'Претстои',
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Text(formatDate(exam.dateTime)),
                  const SizedBox(width: 18),
                  Icon(Icons.access_time, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Text(formatTime(exam.dateTime)),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.meeting_room, size: 18, color: accent),
                  const SizedBox(width: 6),
                  Expanded(child: Text(exam.rooms.join(', '))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
