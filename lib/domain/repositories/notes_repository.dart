import '../entities/note_entity.dart';

abstract class INotesRepository {
  Future<bool> addNote(NoteEntity note);
}