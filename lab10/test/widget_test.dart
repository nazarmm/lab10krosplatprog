import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab10/main.dart'; // Переконайтеся, що тут назва вашого проекту

void main() {
  testWidgets('Theater app smoke test', (WidgetTester tester) async {
    // Запускаємо наш додаток, огорнутий у MaterialApp
    await tester.pumpWidget(const MaterialApp(
      home: TheaterActorsApp(),
    ));

    // Перевіряємо, чи є на екрані текст "Актори театру" або ім'я першого актора
    // Зверніть увагу: текст має точно співпадати з тим, що у вас в коді
    expect(find.text('Варіант 4: Актори театру'), findsOneWidget);
    expect(find.text('Богдан Ступка'), findsOneWidget);
  });
}