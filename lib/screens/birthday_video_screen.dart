import 'package:flutter/material.dart';
import '../widgets/youtube_embed_web.dart';
import 'birthday_card_screen.dart';

class BirthdayVideoScreen extends StatelessWidget {
  const BirthdayVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "🎉 Happy Birthday Surprise!",
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
            const SizedBox(height: 20),

            const SizedBox(
              height: 315,
              width: 560,
              child: YoutubeEmbedWeb(videoId: "HhjHYkPQ8F0"), // ← Replace with your own video ID
            ),

            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const BirthdayCardScreen()),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("Skip & Continue"),
            ),
          ],
        ),
      ),
    );
  }
}
