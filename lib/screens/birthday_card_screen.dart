import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'home_screen.dart';

class BirthdayCardScreen extends StatefulWidget {
  const BirthdayCardScreen({super.key});

  @override
  State<BirthdayCardScreen> createState() => _BirthdayCardScreenState();
}

class _BirthdayCardScreenState extends State<BirthdayCardScreen> {
  bool alreadyOpened = false;
  List<bool> openedCards = [false, false, false];
  int openCount = 0;

  @override
  void initState() {
    super.initState();
    _checkIfAlreadyOpened();
  }

  Future<void> _checkIfAlreadyOpened() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
    final opened = doc.data()?['birthdayCardsOpened'] ?? false;

    if (opened == true) {
      // Redirect to home if already opened
      if (context.mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
      }
    }
  }

  Future<void> _markAsOpened() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
      'birthdayCardsOpened': true,
    }, SetOptions(merge: true));
  }

  void _openCard(int index) {
    if (openedCards[index] || openCount >= 2) return;

    setState(() {
      openedCards[index] = true;
      openCount++;
    });

    if (openCount == 2) {
      _markAsOpened(); // Save to Firestore
    }
  }

  Widget _buildCard(int index, String message, String imageUrl) {
    return GestureDetector(
      onTap: () => _openCard(index),
      child: Card(
        elevation: 6,
        margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        child: Container(
          padding: const EdgeInsets.all(20),
          height: 220,
          child: Center(
            child: openedCards[index]
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(imageUrl, height: 100),
                      const SizedBox(height: 10),
                      Text(message, style: const TextStyle(fontSize: 18)),
                    ],
                  )
                : const Text("Tap to Open 🎁", style: TextStyle(fontSize: 20)),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🎁 Your Surprise")),
      body: Column(
        children: [
          _buildCard(0, "You are my reason to smile every day ❤️", "https://example.com/image1.png"),
          _buildCard(1, "Forever isn’t enough with you 💞", "https://example.com/image2.png"),
          _buildCard(2, "I’ll always choose you 🥹", "https://example.com/image3.png"),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
            },
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }
}
