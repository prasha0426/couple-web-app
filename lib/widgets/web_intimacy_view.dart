// This file only works for Flutter Web using iframe

// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class WebIntimacyView extends StatelessWidget {
  final String url;
  const WebIntimacyView({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    // ignore: undefined_prefixed_name
    ui.platformViewRegistry.registerViewFactory(
      'iframe-intimacy-view',
      (int viewId) {
        final iframe = html.IFrameElement()
          ..src = url
          ..style.border = 'none'
          ..style.width = '100%'
          ..style.height = '100%';
        return iframe;
      },
    );

    return const HtmlElementView(viewType: 'iframe-intimacy-view');
  }
}
