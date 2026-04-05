import 'package:flutter/material.dart';

// Фейковый класс для экрана деталей
class NoteDetailScreen extends StatelessWidget {
  final String note;
  const NoteDetailScreen({super.key, required this.note});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Детали идеи')),
    body: Center(child: Text(note)),
  );
}

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final List<String> _notes = [];
  bool _isLoading = true;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  // Симуляция загрузки данных с сервера
  Future<void> _loadInitialData() async {
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) setState(() => _isLoading = false);
  }

  // Симуляция добавления с проверкой на ошибку
  void _addNote() {
    final text = _controller.text;
    if (text == 'ошибка') { // Специальное слово для вызова ошибки в тестах
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(key: Key('error_snackbar'), content: Text('Ошибка сохранения!')),
      );
      return;
    }
    
    if (text.isNotEmpty) {
      setState(() {
        _notes.add(text);
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мои Идеи')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('note_input'), // КЛЮЧ 1: Поле ввода
                    controller: _controller,
                    decoration: const InputDecoration(hintText: 'Введите идею...'),
                  ),
                ),
                IconButton(
                  key: const Key('add_button'), // КЛЮЧ 2: Кнопка добавления
                  icon: const Icon(Icons.add),
                  onPressed: _addNote,
                )
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(
                    key: Key('loading_indicator'), // КЛЮЧ 3: Загрузка
                    child: CircularProgressIndicator())
                : _notes.isEmpty
                    ? const Center(
                        key: Key('empty_state'), // КЛЮЧ 4: Пустое состояние
                        child: Text('Пока нет идей'))
                    : ListView.builder(
                        key: const Key('notes_list'), // КЛЮЧ 5: Список
                        itemCount: _notes.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            key: Key('note_item_$index'), // КЛЮЧ 6: Конкретный элемент
                            title: Text(_notes[index]),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => NoteDetailScreen(note: _notes[index]),
                                ),
                              );
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}