import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';

class AskFromMeScreen extends StatefulWidget {
  final String userId;
  const AskFromMeScreen({super.key, required this.userId});

  @override
  State<AskFromMeScreen> createState() => _AskFromMeScreenState();
}

class _AskFromMeScreenState extends State<AskFromMeScreen> {
  final TextEditingController _questionController = TextEditingController();
  String _response = '';
  bool _isLoading = false;

  Future<String> fetchNotesFromFirebase(String userId) async {
    final doc = await FirebaseFirestore.instance.collection('user_notes').doc(userId).get();
    return doc.data()?['notes'] ?? '';
  }

  Future<String> getResponseFromOpenAI(String question, String notes) async {
    const apiKey = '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'; // 🔐 Replace this
    final prompt = '''
You are answering questions based on the following notes:
"$notes"

User's question: $question

Respond kindly, helpfully, and in a personalized way.
''';

    final response = await http.post(
      Uri.parse('https://api.openai.com/v1/chat/completions'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      body: jsonEncode({
        "model": "gpt-3.5-turbo",
        "messages": [
          {"role": "system", "content": "You are a helpful assistant based on relationship notes."},
          {"role": "user", "content": prompt}
        ],
        "temperature": 0.8
      }),
    );

    final data = jsonDecode(response.body);
    return data['choices'][0]['message']['content'];
  }

  Future<void> ask() async {
    setState(() => _isLoading = true);
    final notes = await fetchNotesFromFirebase(widget.userId);
    final aiResponse = await getResponseFromOpenAI(_questionController.text, notes);
    setState(() {
      _response = aiResponse;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🧠 Ask From Me")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _questionController,
              decoration: const InputDecoration(labelText: "Ask something..."),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: ask, child: const Text("Get Answer")),
            const SizedBox(height: 20),
            _isLoading
                ? const CircularProgressIndicator()
                : Expanded(child: SingleChildScrollView(child: Text(_response))),
          ],
        ),
      ),
    );
  }
}
