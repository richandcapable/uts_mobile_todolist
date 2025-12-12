import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> todos = [
    {
      "title": "Belajar Flutter UTS",
      "deadline": "20 Desember 2025",
      "status": "Belum selesai",
      "desc":
          "Menyelesaikan tampilan Login, List, dan Detail sesuai wireframe."
    },
    {
      "title": "Beli Kebutuhan Harian",
      "deadline": "21 Desember 2025",
      "status": "Selesai",
      "desc": "Membeli sabun mandi, sabun cuci, sembako."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("List Tugas")),

      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(todos[index]["title"]),
            subtitle: Text(
              "${todos[index]["deadline"]} • ${todos[index]["status"]}",
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () async {
              final result = await Navigator.pushNamed(
                context,
                '/detail',
                arguments: {
                  "todo": todos[index],
                  "index": index,
                },
              );

              if (result == null) return;

              // Hapus tugas
              if (result is Map && result["delete"] == true) {
                setState(() {
                  todos.removeAt(result["index"]);
                });
                return;
              }

              // Update tugas
              if (result is Map<String, dynamic>) {
                setState(() {
                  todos[index] = result;
                });
              }
            },
          );
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            todos.add({
              "title": "Tugas Baru",
              "deadline": "Belum ditentukan",
              "status": "Belum selesai",
              "desc": "",
            });
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
