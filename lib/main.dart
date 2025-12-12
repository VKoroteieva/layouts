import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PracticalSixScreen(),
    ),
  );
}

class PracticalSixScreen extends StatelessWidget {
  const PracticalSixScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Практична 6: Layouts ✅')),
      body: Column(
        children: [
          // --- ЗАВДАННЯ: Stack, Image, Container ---
          Container(
            height: 200,
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            // ClipRRect робить красиві закруглені кути
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // 1. Картинка (використав надійне джерело picsum)
                  Positioned.fill(
                    child: Image.network(
                      'https://picsum.photos/seed/picsum/600/300',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey,
                          child: const Center(
                            child: Text("Картинка не завантажилась"),
                          ),
                        );
                      },
                    ),
                  ),
                  // 2. Напівпрозорий блок тексту
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    color: Colors.black54,
                    child: const Text(
                      'Завдання Layout',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --- ЗАВДАННЯ: ListView (Список) ---
          const Padding(
            padding: EdgeInsets.only(left: 16.0, bottom: 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Прокрутіть список нижче 👇",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Expanded - займає все місце, що залишилось
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 15, // Зробив 15 елементів, щоб точно був скрол
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  elevation: 4, // Тінь для краси
                  child: ListTile(
                    // Іконка зліва
                    leading: const CircleAvatar(
                      backgroundColor: Colors.blueAccent,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    // Текст
                    title: Text('Елемент списку №$index'),
                    subtitle: const Text('Це опис елементу (Row + Column)'),
                    // Кнопка справа
                    trailing: IconButton(
                      icon: const Icon(Icons.arrow_forward_ios, size: 16),
                      onPressed: () {
                        // Показуємо повідомлення знизу при кліку
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Ви натиснули на елемент №$index!'),
                          ),
                        );
                      },
                    ),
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
