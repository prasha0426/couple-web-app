import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AddAboutPartnerScreen extends StatefulWidget {
  const AddAboutPartnerScreen({super.key});

  @override
  State<AddAboutPartnerScreen> createState() => _AddAboutPartnerScreenState();
}

class _AddAboutPartnerScreenState extends State<AddAboutPartnerScreen> {
  final TextEditingController _noteController = TextEditingController();
  bool _isSaving = false;
  String? _savedMessage;

  Future<void> _saveNoteToFirestore() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      setState(() {
        _savedMessage = "User not signed in!";
      });
      return;
    }

    setState(() {
      _isSaving = true;
      _savedMessage = null;
    });

    try {
      await FirebaseFirestore.instance.collection('user_notes').doc(user.uid).set({
        'notes': _noteController.text,
      });

      setState(() {
        _savedMessage = "✅ Notes saved successfully!";
      });
    } catch (e) {
      setState(() {
        _savedMessage = "❌ Failed to save notes: $e";
      });
    } finally {
      setState(() => _isSaving = false);
    }
  }

  Future<void> _loadNoteIfExists() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance.collection('user_notes').doc(user.uid).get();
    final existingNote = doc.data()?['notes'];
    if (existingNote != null) {
      _noteController.text = existingNote;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadNoteIfExists();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📝 About My Partner')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Write everything about your partner you want the app to remember:",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _noteController,
              maxLines: 10,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'She loves late night walks, pani puri, dreams of Paris...',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isSaving ? null : _saveNoteToFirestore,
              child: _isSaving ? const CircularProgressIndicator() : const Text("Save Notes"),
            ),
            if (_savedMessage != null) ...[
              const SizedBox(height: 10),
              Text(_savedMessage!, style: const TextStyle(color: Colors.green)),
            ]
          ],
        ),
      ),
    );
  }
}
