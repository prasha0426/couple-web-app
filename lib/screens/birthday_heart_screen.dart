import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'birthday_card_screen.dart';

class BirthdayHeartScreen extends StatelessWidget {
  const BirthdayHeartScreen({super.key});

  Future<void> _launchYouTubeVideo(BuildContext context) async {
  const videoId = "TZW6D9jhgb4"; // 🔁 Replace with your own video ID
  final videoUrl = "https://www.youtube.com/embed/$videoId?autoplay=1&rel=0&modestbranding=1&controls=1";

  if (await canLaunchUrl(Uri.parse(videoUrl))) {
    await launchUrl(
      Uri.parse(videoUrl),
      mode: LaunchMode.externalApplication, // opens in new tab on web
    );

    Future.delayed(const Duration(seconds: 25), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const BirthdayCardScreen()),
      );
    });
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Could not open video")),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _launchYouTubeVideo(context),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.favorite, color: Colors.pink, size: 100),
            SizedBox(height: 20),
            Text("Happy Birthday Varsha 💖", style: TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }
}
