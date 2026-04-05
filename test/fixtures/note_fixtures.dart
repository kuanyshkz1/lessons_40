// 1. Нормальные данные
final Map<String, dynamic> fixtureValidNote = {
  'id': 1,
  'text': 'Идея для тендеров'
};

// 2. Отсутствуют поля
final Map<String, dynamic> fixtureMissingFields = {
  'id': 2
  // нет текста
};

// 3. Поврежденные типы данных
final Map<String, dynamic> fixtureCorruptedNote = {
  'id': 'три', // должно быть числом
  'text': false // должно быть строкой
};

// 4. Пустой JSON
final Map<String, dynamic> fixtureEmptyNote = {};