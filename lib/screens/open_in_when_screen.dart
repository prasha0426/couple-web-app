import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class OpenInWhenScreen extends StatelessWidget {
  const OpenInWhenScreen({super.key});

  final List<Map<String, String>> _videoNotes = const [
    {
  "title": "Prasha : The Symbol of Love ❤✨",
  "url": "https://youtu.be/5uD0og4OozY"
},
{
  "title": "Happy Birthday to You (2025) 🎂🎉",
  "url": "https://youtube.com/shorts/UUQOeDpz9NY?feature=share"
},
{
  "title": "Our Future 🌈💑",
  "url": "https://youtube.com/shorts/AqJ9wOLufLM?feature=share"
},
{
  "title": "Prasha : The Love Story 💖📖",
  "url": "https://youtu.be/eAKUM8TLN6s"
},
{
  "title": "Missing Late Night Talks 🌙🫂",
  "url": "https://youtube.com/shorts/-FVhj8Ce36o?feature=share"
},
{
  "title": "Our Anniversary 🎉❤",
  "url": "https://youtube.com/shorts/SAJ8KRwAb0c?feature=share"
},
{
  "title": "Open When You Need Motivation 💪🌟",
  "url": "https://youtube.com/shorts/9aofHKlzn_g?feature=share"
},
{
  "title": "Open When You Need A Smile 😊💌",
  "url": "https://youtube.com/shorts/zhjMjzuhVn8?feature=share"
},
{
  "title": "Open When You Want to Cry 😢💧",
  "url": "https://youtube.com/shorts/lqxWLAHgb5Y?feature=share"
},
{
  "title": "Open When You are Feeling Lonely 🥺💔",
  "url": "https://youtube.com/shorts/R5UO_jPinFY?feature=share"
},
{
  "title": "Open When You are Overthinking 🤯💭",
  "url": "https://youtube.com/shorts/32mFAAhF-Cw?feature=share"
},
{
  "title": "Open When You are Angry at Me 😡💔",
  "url": "https://youtube.com/shorts/kVAu8LUymYs?feature=share"
},
{
  "title": "Open When You are Feeling Down 😔🌧",
  "url": "https://youtube.com/shorts/KVSlXFDk3qY?feature=share"
},
{
  "title": "Open When You Miss Me 🥹💌",
  "url": "https://youtube.com/shorts/JXLm54ayFlA?feature=share"
}
    // Add more items below (up to 30)
  ];

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🎥 Open In When")),
      body: ListView.builder(
        itemCount: _videoNotes.length,
        itemBuilder: (context, index) {
          final note = _videoNotes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(note["title"] ?? "Open"),
              trailing: const Icon(Icons.play_circle_fill, color: Colors.pink),
              onTap: () => _openUrl(note["url"]!),
            ),
          );
        },
      ),
    );
  }
}
