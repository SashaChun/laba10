import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  final String text;
  final double size;

  const SecondScreen({
    super.key,
    required this.text,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Preview Screen"),
      ),
      body: Center(
        child: Text(
          text,
          style: TextStyle(fontSize: size),
          textAlign: TextAlign.center,
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context, "ok"),
              child: const Text("Ok"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, "cancel"),
              child: const Text("Cancel"),
            ),
          ],
        ),
      ),
    );
  }
}
