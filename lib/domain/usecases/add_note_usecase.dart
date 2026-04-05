import '../entities/note_entity.dart';
import '../repositories/notes_repository.dart';

class AddNoteUseCase {
  final INotesRepository repository;

  AddNoteUseCase(this.repository);

  Future<bool> call(NoteEntity note) async {
    return await repository.addNote(note);
  }
}