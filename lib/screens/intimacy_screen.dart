// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui_web' as ui; // ✅ correct import for web view registry
import 'package:flutter/material.dart';

class IntimacyScreen extends StatelessWidget {
  IntimacyScreen({super.key});

  final String intimacyUrl = 'https://vami0426.github.io/game/'; // 🔁 Replace with your real URL

  @override
  Widget build(BuildContext context) {
    const String viewID = 'iframe-intimacy';

    // Register iframe for web
    ui.platformViewRegistry.registerViewFactory(
      viewID,
      (int viewId) {
        final iframe = html.IFrameElement()
          ..src = intimacyUrl
          ..style.border = 'none'
          ..style.width = '100%'
          ..style.height = '100%'
          ..allowFullscreen = true;
        return iframe;
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("💞 Our Intimacy Space"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: const HtmlElementView(viewType: 'iframe-intimacy'),
    );
  }
}
