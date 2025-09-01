import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class VertexAIPage extends StatefulWidget {
  const VertexAIPage({super.key});

  @override
  State<VertexAIPage> createState() => _VertexAIPageState();
}

class _VertexAIPageState extends State<VertexAIPage> {
  final TextEditingController _controller = TextEditingController();
  String? _response;
  bool _loading = false;

  Future<void> _sendToVertexAI() async {
    final inputText = _controller.text.trim();
    if (inputText.isEmpty) return;
    setState(() {
      _loading = true;
      _response = null;
    });
    try {
      final vertex = FirebaseAI.vertexAI(auth: FirebaseAuth.instance);
      final model = vertex.generativeModel(model: 'vertex-text-gen');
      final response = await model.generateContent([Content.text(inputText)]);
      await Future.delayed(const Duration(seconds: 2));
      setState(() {
        _response = 'Vertex AI cevabı: ${response.text}';
      });
    } catch (e) {
      setState(() {
        _response = 'Hata: $e';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vertex AI Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              minLines: 1,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'Metni girin',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loading ? null : _sendToVertexAI,
              child: _loading
                  ? const Text('Yanıtlanıyor...')
                  : const Text('Vertex AI ile Gönder'),
            ),
            const SizedBox(height: 24),
            if (_response != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(_response!),
              ),
          ],
        ),
      ),
    );
  }
}
