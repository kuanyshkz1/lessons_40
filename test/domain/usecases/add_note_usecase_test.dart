import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:lesson_40/domain/entities/note_entity.dart';
import 'package:lesson_40/domain/repositories/notes_repository.dart';
import 'package:lesson_40/domain/usecases/add_note_usecase.dart';

class FakeNoteEntity extends Fake implements NoteEntity {}
class MockNotesRepository extends Mock implements INotesRepository {}

void main() {
  late AddNoteUseCase useCase;
  late MockNotesRepository mockRepository;

  setUpAll(() {
    registerFallbackValue(FakeNoteEntity());
  });

  setUp(() {
    mockRepository = MockNotesRepository();
    useCase = AddNoteUseCase(mockRepository);
  });

  final tNote = NoteEntity(id: '1', text: 'Новая идея');

  group('AddNoteUseCase', () {
    test('Успешное добавление заметки', () async {
      when(() => mockRepository.addNote(any())).thenAnswer((_) async => true);

      final result = await useCase(tNote);

      expect(result, true);
      verify(() => mockRepository.addNote(tNote)).called(1);
    });

    test('Обработка ошибки', () async {
      const tErrorMsg = 'Нет доступа к базе данных';
      when(() => mockRepository.addNote(any())).thenThrow(Exception(tErrorMsg));

      expect(() => useCase(tNote), throwsA(
        isA<Exception>().having((e) => e.toString(), 'message', contains(tErrorMsg))
      ));
    });
  });
}