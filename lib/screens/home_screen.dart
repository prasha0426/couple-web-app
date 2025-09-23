import 'dart:html' as html; // ⚠️ Only works on Flutter Web!

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'savings_screen.dart';
import 'dreams_screen.dart';
import 'games_screen.dart';
import 'intimacy_screen.dart';
import 'love_date_generator_screen.dart';
import 'ask_from_me_screen.dart';
import 'open_in_when_screen.dart';
import 'add_about_partner_screen.dart';
import 'login_screen.dart';
import 'birthday_heart_screen.dart';

// Reusable center-aligned bullet widget
class FeatureBullet extends StatelessWidget {
  final String text;
  const FeatureBullet(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center, // center the row
        children: [
          const Text(
            "• ",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center, // center the text
            ),
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center, // center all children
            children: const [
              Text(
                "Welcome to Couple Dream App ❤️",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "Start by adding your travel savings or shared dreams.",
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),

              // Fully centered bullet points
              FeatureBullet("Savings: Here you can track your expenses."),
              FeatureBullet("Dreams: Here you can remind your upcoming Tasks."),
              FeatureBullet("Games: 10 Games that you can play with your Long distance Partner."),
              FeatureBullet("Intimacy: This is the section which makes the things between us spicy."),
              FeatureBullet("Love Notes: Here you can generate cute Love Letters and Date Ideas."),
              FeatureBullet("Ask Me: Here you can ask whatever you have saved in Notes."),
              FeatureBullet("OpenInWhen: Specially for you."),
              FeatureBullet("Notes: Here you can save your notes."),
            ],
          ),
        ),
      ),
    ),
    SavingsScreen(),
    DreamsScreen(),
    GamesScreen(),
    IntimacyScreen(),
    LoveAndDateIdeasScreen(),
    AskFromMeScreen(userId: FirebaseAuth.instance.currentUser?.uid ?? ''),
    OpenInWhenScreen(),
    AddAboutPartnerScreen(),
  ];

  final List<String> _titles = [
    "🏠 Home",
    "💰 Savings",
    "🌈 Dreams",
    "🎮 Games",
    "💋 Intimacy Access",
    "💌 Love & Date Ideas",
    "🧠 Ask from Me",
    "🎬 Open In When",
    "📝 About Partner",
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  void _openPopupWindow(String type) {
    String url = '';
    if (type == 'chat') {
      url = 'chat.html'; // This should be inside your /web folder
    } else if (type == 'video') {
      url = 'video.html'; // Also in /web folder
    }

    html.window.open(url, '${type}Popup',
        'width=500,height=700,resizable=yes,scrollbars=yes');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline),
            tooltip: "Open Chat",
            onPressed: () => _openPopupWindow('chat'),
          ),
          IconButton(
            icon: const Icon(Icons.video_call),
            tooltip: "Open Video Call",
            onPressed: () => _openPopupWindow('video'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: _logout,
          )
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.savings), label: 'Savings'),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Dreams'),
          BottomNavigationBarItem(icon: Icon(Icons.videogame_asset), label: 'Games'),
          BottomNavigationBarItem(icon: Icon(Icons.link), label: 'Intimacy'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Love Notes'),
          BottomNavigationBarItem(icon: Icon(Icons.question_answer), label: 'Ask Me'),
          BottomNavigationBarItem(icon: Icon(Icons.video_library), label: 'OpenInWhen'),
          BottomNavigationBarItem(icon: Icon(Icons.note_alt), label: 'Notes'),
        ],
      ),
      
    );
  }
}
