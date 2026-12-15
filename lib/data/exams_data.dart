import '../models/exam.dart';

/// Статички (hardcoded) податоци за испитите.
final List<Exam> examsData = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Лаб 138', 'Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 15, 12, 30),
    rooms: ['Лаб 215', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 11, 18, 8, 0),
    rooms: ['Б1', 'Б2'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2027, 1, 25, 10, 0),
    rooms: ['Амфитеатар ФИНКИ'],
  ),
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 12, 2, 14, 0),
    rooms: ['Лаб 117', 'Лаб 138'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи',
    dateTime: DateTime(2027, 2, 1, 11, 0),
    rooms: ['Б3.2'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2026, 12, 10, 9, 30),
    rooms: ['Лаб 200В', 'Лаб 215'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 28, 13, 0),
    rooms: ['Амфитеатар 2', 'Б1'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 11, 25, 10, 0),
    rooms: ['Амфитеатар ТМФ'],
  ),
  Exam(
    subjectName: 'Објектно ориентирано програмирање',
    dateTime: DateTime(2027, 1, 18, 15, 0),
    rooms: ['Лаб 3', 'Лаб 12'],
  ),
  Exam(
    subjectName: 'Интеракција човек-компјутер',
    dateTime: DateTime(2027, 2, 5, 8, 30),
    rooms: ['Лаб 138'],
  ),
  Exam(
    subjectName: 'Веројатност и статистика',
    dateTime: DateTime(2026, 12, 20, 12, 0),
    rooms: ['Б2', 'Б3.2'],
  ),
];
