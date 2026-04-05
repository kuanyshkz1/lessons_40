import 'package:flutter_test/flutter_test.dart';
import 'package:lesson_40/data/adapters/note_adapter.dart';
import '../../fixtures/note_fixtures.dart';

void main() {
  group('NoteAdapter.fromJson', () {
    test('1. Успешный маппинг (Valid)', () {
      final result = NoteAdapter.fromJson(fixtureValidNote);
      expect(result.id, '1');
      expect(result.text, 'Идея для тендеров');
    });

    test('2. Пустой JSON (Empty)', () {
      final result = NoteAdapter.fromJson(fixtureEmptyNote);
      expect(result.id, 'error');
    });

    test('3. Входные данные null', () {
      final result = NoteAdapter.fromJson(null);
      expect(result.id, 'error');
    });

    test('4. Отсутствуют поля (Missing Fields)', () {
      final result = NoteAdapter.fromJson(fixtureMissingFields);
      expect(result.id, '2');
      expect(result.text, 'Без текста'); // дефолтное значение
    });

    test('5. Поврежденные данные (Corrupted)', () {
      final result = NoteAdapter.fromJson(fixtureCorruptedNote);
      expect(result.id, 'error');
    });
  });
}