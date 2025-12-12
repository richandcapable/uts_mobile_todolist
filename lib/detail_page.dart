import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late TextEditingController titleC;
  late TextEditingController descC;

  late Map<String, dynamic> todo;
  late int index;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    todo = Map<String, dynamic>.from(args["todo"]);
    index = args["index"];

    titleC = TextEditingController(text: todo["title"]);
    descC = TextEditingController(text: todo["desc"]);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Ketika back, KEMBALIKAN todo asli tanpa perubahan
        Navigator.pop(context, null);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(title: Text(todo["title"])),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Judul:", style: TextStyle(fontSize: 18)),
              TextField(
                controller: titleC,
                onChanged: (val) => todo["title"] = val,
              ),

              const SizedBox(height: 20),

              const Text("Deskripsi:", style: TextStyle(fontSize: 18)),
              TextField(
                controller: descC,
                maxLines: 3,
                onChanged: (val) => todo["desc"] = val,
              ),

              const SizedBox(height: 20),

              Text(
                "Status: ${todo["status"]}",
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    todo["status"] =
                        (todo["status"] == "Selesai") ? "Belum selesai" : "Selesai";
                  });
                },
                child: const Text("Ubah Status"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, todo);
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text("Simpan Perubahan"),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, {"delete": true, "index": index});
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text("Hapus Tugas"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
