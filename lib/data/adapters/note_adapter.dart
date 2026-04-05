import '../../domain/entities/note_entity.dart';

class NoteAdapter {
  static NoteEntity fromJson(Map<String, dynamic>? json) {
    if (json == null || json.isEmpty) return NoteEntity(id: 'error', text: 'Ошибка');

    try {
      // Строго проверяем типы через 'as type?'. 
      // Если сервер пришлет false вместо текста или 'три' вместо числа — код выдаст ошибку типов и уйдет в catch!
      final id = json['id'] as int?;
      final text = json['text'] as String?;

      return NoteEntity(
        id: id?.toString() ?? 'error',
        text: text ?? 'Без текста',
      );
    } catch (e) {
      // Сюда мы попадем, если данные повреждены (неверные типы)
      return NoteEntity(id: 'error', text: 'Данные повреждены');
    }
  }
}