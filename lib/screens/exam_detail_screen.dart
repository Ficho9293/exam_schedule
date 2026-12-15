import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../widgets/date_utils.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final bool past = exam.isPast;
    final Color accent = past ? Colors.grey.shade700 : Colors.indigo;

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subjectName),
        backgroundColor: accent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.school, size: 32, color: accent),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        exam.subjectName,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 32),
                _DetailRow(
                  icon: Icons.calendar_today,
                  label: 'Датум',
                  value: formatDate(exam.dateTime),
                  color: accent,
                ),
                _DetailRow(
                  icon: Icons.access_time,
                  label: 'Време',
                  value: formatTime(exam.dateTime),
                  color: accent,
                ),
                _DetailRow(
                  icon: Icons.meeting_room,
                  label: 'Простории',
                  value: exam.rooms.join(', '),
                  color: accent,
                ),
                _DetailRow(
                  icon: past ? Icons.check_circle : Icons.event_available,
                  label: 'Статус',
                  value: past ? 'Поминат испит' : 'Претстоен испит',
                  color: accent,
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: past ? Colors.grey.shade200 : Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: past ? Colors.grey : Colors.green.shade400),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.hourglass_bottom,
                          size: 30,
                          color: past ? Colors.grey : Colors.green.shade700),
                      const SizedBox(height: 6),
                      Text(
                        past ? 'Испитот е завршен' : 'Преостанато време:',
                        style: const TextStyle(fontSize: 15),
                      ),
                      if (!past) ...[
                        const SizedBox(height: 4),
                        Text(
                          formatRemaining(exam.timeRemaining),
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade800,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Text('$label: ',
              style:
                  const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
