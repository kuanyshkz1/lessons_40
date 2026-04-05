import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lesson_40/presentation/notes_screen.dart'; 

void main() {
  // Вспомогательная функция для запуска экрана в тестах
  Widget createWidgetUnderTest() {
    return const MaterialApp(
      home: NotesScreen(),
    );
  }

  group('UI Тесты Экрана Заметок', () {

    testWidgets('1. Состояния: Пустое -> Загрузка -> Отображение (Empty -> Loading)', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      // Сразу после запуска должна быть крутилка загрузки (проверяем по ключу)
      expect(find.byKey(const Key('loading_indicator')), findsOneWidget);

      // Ждем, пока таймер (Future.delayed) отработает и крутилка исчезнет
      await tester.pumpAndSettle();

      // Крутилки нет, появилось состояние "Пока нет идей"
      expect(find.byKey(const Key('loading_indicator')), findsNothing);
      expect(find.byKey(const Key('empty_state')), findsOneWidget);
    });

    testWidgets('2. Добавление: Ввод текста -> Тап -> Появление в списке', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle(); // Ждем окончания загрузки

      // Находим поле ввода по ключу и вводим текст
      await tester.enterText(find.byKey(const Key('note_input')), 'Сделать Flutter приложение');
      
      // Нажимаем на кнопку добавления по ключу
      await tester.tap(find.byKey(const Key('add_button')));
      await tester.pumpAndSettle(); // Ждем обновления UI

      // Проверяем, что текст появился в списке, а пустого состояния больше нет
      expect(find.text('Сделать Flutter приложение'), findsOneWidget);
      expect(find.byKey(const Key('empty_state')), findsNothing);
    });

    testWidgets('3. Ошибки: Симуляция ошибки и показ SnackBar', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle();

      // Вводим триггерное слово "ошибка", чтобы сработала наша симуляция сбоя
      await tester.enterText(find.byKey(const Key('note_input')), 'ошибка');
      await tester.tap(find.byKey(const Key('add_button')));
      
      // pump() используется для вызова одного кадра анимации (SnackBar выезжает)
      await tester.pump(); 

      // Проверяем, что SnackBar с сообщением об ошибке появился на экране
      expect(find.text('Ошибка сохранения!'), findsOneWidget);
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets('4 & 5. Навигация: Переход на экран деталей при тапе', (WidgetTester tester) async {
      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle();

      // Сначала добавим элемент
      await tester.enterText(find.byKey(const Key('note_input')), 'Идея для тендеров');
      await tester.tap(find.byKey(const Key('add_button')));
      await tester.pumpAndSettle();

      // Нажимаем на созданный элемент в списке по его динамическому ключу
      await tester.tap(find.byKey(const Key('note_item_0')));
      
      // Ждем, пока завершится анимация перехода (Navigator.push) на новый экран
      await tester.pumpAndSettle();

      // Проверяем, что мы на новом экране (нашли заголовок AppBar экрана деталей)
      expect(find.text('Детали идеи'), findsOneWidget);
      
      // Проверяем, что сам текст идеи тоже передался на новый экран
      expect(find.text('Идея для тендеров'), findsOneWidget);
    });
  });
}