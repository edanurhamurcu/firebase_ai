import 'package:flutter/material.dart';
import 'package:flutter_ai/google_ai.dart';
import 'package:flutter_ai/vertex_ai_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Seçimi'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Bu uygulama basit düzeyde AI tabanlı metin özetleme ve içerik oluşturma özellikleri sunmaktadır."),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const GoogleAI()),
                );
              },
              child: const Text('GoogleAI'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const VertexAIPage()),
                );
              },
              child: const Text('VertxAI'),
            ),
          ],
        ),
      ),
    );
  }
}
