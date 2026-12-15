# Распоред за испити – Лабораториска вежба 1

Flutter апликација која прикажува распоред на испити.

## Функционалности
- Листа од 12 испити (статички податоци), подредени хронолошки
- Картички (Card) со име на предмет, датум, време и простории + икони
- Различни бои за поминати (сиви) и идни (сини) испити
- Беџ најдолу со вкупниот број испити
- Детален екран со преостанато време во формат „X дена, Y часа“

## Структура
```
lib/
├── main.dart
├── data/exams_data.dart
├── models/exam.dart
├── screens/
│   ├── exam_list_screen.dart
│   └── exam_detail_screen.dart
└── widgets/
    ├── exam_card.dart
    ├── exam_count_badge.dart
    └── date_utils.dart
```

## Стартување
```bash
flutter create .
flutter pub get
flutter run
```

## Screenshots
| Листа на испити | Детален преглед |
|---|---|
| ![list](screenshots/list.png) | ![detail](screenshots/detail.png) |
