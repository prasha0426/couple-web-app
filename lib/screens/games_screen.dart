import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class GamesScreen extends StatelessWidget {
  final List<Map<String, String>> games = [
    {'title': 'Tic Tac Toe', 'url': 'https://papergames.io/en/tic-tac-toe'},
    {'title': 'BINGO', 'url': 'https://www.freeboardgames.org/en/play/bingo'},
    {'title': 'Escape Rooms', 'url': 'https://online-escape-room.com/#escape-rooms'},
    {'title': 'Draw To Guess Game', 'url': 'https://www.drawasaurus.org/'},
    {'title': 'Snake & Ladder', 'url': 'https://www.gameflare.com/online-game/snake-and-ladders-multiplayer/'},
    {'title': 'LUDO', 'url': 'https://www.gamezop.com/en/game/ludo-with-friends/SkhljT2fdgb'},
    {'title': 'Truth And Dare', 'url': 'https://www.truthordareai.com/	'},
    {'title': 'Spin The Bottle', 'url': 'https://www.spinthebottleai.com/'},
    {'title': 'UNO online', 'url': 'https://pizz.uno/'},
    {'title': 'Chess Online', 'url': 'https://www.chess.com/friends'},
  ];

  GamesScreen({super.key});

  void _launchInSameTab(String url) {
    // This is the cleanest way to open in same tab without iframe
    // Works on Flutter Web only
    final uri = Uri.parse(url);
    launchUrl(uri, webOnlyWindowName: "_self");
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: games.length,
      padding: const EdgeInsets.all(12),
      itemBuilder: (context, index) {
        final game = games[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            title: Text(game['title']!, style: const TextStyle(fontSize: 18)),
            trailing: const Icon(Icons.play_circle_fill, color: Colors.pink),
            onTap: () => _launchInSameTab(game['url']!),
          ),
        );
      },
    );
  }
}
