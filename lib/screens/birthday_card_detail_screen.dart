import 'package:flutter/material.dart';

class BirthdayCardDetailScreen extends StatelessWidget {
  final String cardId;
  const BirthdayCardDetailScreen({super.key, required this.cardId});

  @override
  Widget build(BuildContext context) {
    String message = '';
    String? imageUrl;

    switch (cardId) {
      case 'card1':
        message = 'Date night surprise 💖';
        imageUrl = 'https://images.unsplash.com/photo-1518609878373-06d740f60d8b';
        break;
      case 'card2':
        message = 'You\'re getting a license gift 🚘';
        imageUrl = 'https://images.unsplash.com/photo-1605727216801-c56f15fd0b4d';
        break;
      case 'card3':
        message = 'Trip anywhere you want 🌍';
        imageUrl = 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e';
        break;
      default:
        message = 'Something went wrong 😅';
    }

    return Scaffold(
      appBar: AppBar(title: const Text('🎁 Your Surprise')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (imageUrl != null)
                Image.network(imageUrl, height: 200, fit: BoxFit.cover),
              const SizedBox(height: 20),
              Text(message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
