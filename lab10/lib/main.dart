import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TheaterActorsApp(),
  ));
}

// Модель даних для актора
class Actor {
  final String name;
  final String description;
  final String imageUrl;

  const Actor({
    required this.name,
    required this.description,
    required this.imageUrl,
  });
}

class TheaterActorsApp extends StatefulWidget {
  const TheaterActorsApp({super.key});

  @override
  State<TheaterActorsApp> createState() => _TheaterActorsAppState();
}

class _TheaterActorsAppState extends State<TheaterActorsApp> {
  // Змінна для збереження індексу вибраного елемента
  // -1 означає, що нічого не вибрано [cite: 1649]
  int _selectedIndex = -1;

  // Список акторів (не менше 6 елементів) 
  final List<Actor> _actors = [
    const Actor(
      name: "Богдан Ступка",
      description: "Легенда українського театру і кіно.",
      imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/d/d3/Bohdan_Stupka.jpg/250px-Bohdan_Stupka.jpg",
    ),
    const Actor(
      name: "Ада Роговцева",
      description: "Видатна актриса театру та кіно, Герой України.",
      imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/Ada_Rogovtseva_OIFF_2018_2.jpg/250px-Ada_Rogovtseva_OIFF_2018_2.jpg",
    ),
    const Actor(
      name: "Ольга Сумська",
      description: "Народна артистка України, відома роллю Роксолани.",
      imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/5/5f/Olga_Sumska_01.jpg/250px-Olga_Sumska_01.jpg",
    ),
    const Actor(
      name: "Анатолій Хостікоєв",
      description: "Провідний актор театру імені Івана Франка.",
      imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/6/69/Anatoliy_Khostikoyev.jpg/250px-Anatoliy_Khostikoyev.jpg",
    ),
    const Actor(
      name: "Наталія Сумська",
      description: "Народна артистка України, телеведуча.",
      imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/8/87/Natalya_Sumska.jpg/250px-Natalya_Sumska.jpg",
    ),
    const Actor(
      name: "Богдан Бенюк",
      description: "Народний артист України, майстер комедійного жанру.",
      imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/7/77/Bohdan_Beniuk.jpg/250px-Bohdan_Beniuk.jpg",
    ),
    const Actor(
      name: "Станіслав Боклан",
      description: "Актор театру і кіно, Народний артист України.",
      imageUrl: "https://upload.wikimedia.org/wikipedia/commons/thumb/2/29/Stanislav_Boklan.jpg/250px-Stanislav_Boklan.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Варіант 4: Актори театру"),
        backgroundColor: Colors.red[900], // Театральний колір
      ),
      // Використовуємо ListView.builder для побудови списку [cite: 1472]
      body: Column(
        children: [
          // Інформаційна панель зверху
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[200],
            width: double.infinity,
            child: Text(
              _selectedIndex == -1
                  ? "Оберіть актора зі списку"
                  : "Вибрано: ${_actors[_selectedIndex].name}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          // Список
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(10),
              itemCount: _actors.length, // Кількість елементів
              // Розділювач між елементами 
              separatorBuilder: (context, index) => const Divider(thickness: 1),
              // Побудова елемента списку
              itemBuilder: (context, index) {
                final actor = _actors[index];
                final isSelected = index == _selectedIndex;

                // Використовуємо ListTile, як рекомендовано 
                return Container(
                  decoration: BoxDecoration(
                    // Зміна кольору при виборі [cite: 1664]
                    color: isSelected ? Colors.red[100] : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: isSelected ? Border.all(color: Colors.red, width: 2) : null,
                  ),
                  child: ListTile(
                    // Відстеження натискання [cite: 1872]
                    onTap: () {
                      setState(() {
                        _selectedIndex = index; // Оновлення стану [cite: 1661]
                      });
                    },
                    // Зображення зліва (leading) [cite: 1916]
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(actor.imageUrl),
                      onBackgroundImageError: (_, __) => const Icon(Icons.person),
                    ),
                    // Основний текст (title) 
                    title: Text(
                      actor.name,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    // Додатковий текст (subtitle) 
                    subtitle: Text(
                      actor.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Іконка справа (trailing), якщо вибрано [cite: 1884]
                    trailing: isSelected 
                        ? const Icon(Icons.check_circle, color: Colors.green) 
                        : const Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}