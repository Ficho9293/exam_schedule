import 'package:material_ui/material_ui.dart';

import 'screens/exam_list_screen.dart';

// TODO: Внесете го вашиот број на индекс
const String indexNumber = '243252';

void main() {
  runApp(const ExamScheduleApp());
}

class ExamScheduleApp extends StatelessWidget {
  const ExamScheduleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const ExamListScreen(indexNumber: indexNumber),
    );
  }
}
