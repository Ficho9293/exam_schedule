import 'package:material_ui/material_ui.dart';

import '../data/exams_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  final String indexNumber;

  const ExamListScreen({
    super.key,
    required this.indexNumber,
  });

  @override
  Widget build(BuildContext context) {
    // Хронолошко подредување по датум
    final List<Exam> exams = [...examsData]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $indexNumber'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return ExamCard(
            exam: exam,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ExamDetailScreen(exam: exam),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: ExamCountBadge(count: exams.length),
    );
  }
}
