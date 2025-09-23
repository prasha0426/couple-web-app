import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoveAndDateIdeasScreen extends StatefulWidget {
  const LoveAndDateIdeasScreen({super.key});

  @override
  State<LoveAndDateIdeasScreen> createState() => _LoveAndDateIdeasScreenState();
}

class _LoveAndDateIdeasScreenState extends State<LoveAndDateIdeasScreen> {
  final TextEditingController _topicController = TextEditingController();
  String? _generatedResult;
  bool _isLoading = false;

  Future<void> _generateLoveNoteOrDateIdea(String type) async {
    setState(() {
      _isLoading = true;
      _generatedResult = null;
    });

    final prompt = type == 'love'
        ? 'Write a heartfelt love note for: ${_topicController.text}'
        : 'Give me a creative date idea for: ${_topicController.text}';

    const apiKey = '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'; // Replace with your real key
    final response = await http.post(
      Uri.parse('https://api.openai.com/v1/chat/completions'),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': 'gpt-3.5-turbo',
        'messages': [
          {'role': 'user', 'content': prompt}
        ],
        'max_tokens': 150,
      }),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final content = decoded['choices'][0]['message']['content'];
      setState(() {
        _generatedResult = content.trim();
      });
    } else {
      setState(() {
        _generatedResult = 'Error: ${response.body}';
      });
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("💌 Love & Date Ideas")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Enter a topic for a love note or date idea:",
                style: TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            TextField(
              controller: _topicController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'e.g. rainy day, anniversary, pani puri date',
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _generateLoveNoteOrDateIdea('love'),
                    child: const Text("Generate Love Note"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _generateLoveNoteOrDateIdea('date'),
                    child: const Text("Date Idea"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            if (_isLoading) const CircularProgressIndicator(),
            if (_generatedResult != null)
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.pink[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _generatedResult!,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
