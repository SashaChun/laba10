import 'package:flutter/material.dart';
import 'second_screen.dart';

void main() {
  runApp(const MyApp());
}






class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final textController = TextEditingController();
  double fontSize = 20;

  // Єдиний варіант діалогу з роботом
  void showMessage(String text) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Image.network(
          "https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090",
          height: 80,
        ),
        content: Text(text),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  Future<void> openPreview() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SecondScreen(
          text: textController.text,
          size: fontSize,
        ),
      ),
    );

    if (result == "ok") {
      showMessage("Cool!");
    } else if (result == "cancel") {
      showMessage("Let's try something else");
    } else {
      showMessage("Don't know what to say");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("First Screen")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: textController,
              decoration: const InputDecoration(labelText: "Enter text"),
            ),

            const SizedBox(height: 20),
            Text("Font size: ${fontSize.toInt()}"),

            Slider(
              value: fontSize,
              min: 12,
              max: 50,
              onChanged: (value) => setState(() => fontSize = value),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: openPreview,
              child: const Text("Preview"),
            ),
          ],
        ),
      ),
    );
  }
}
