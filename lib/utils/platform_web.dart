import 'dart:ui' as ui;

/// Registers a web view using platformViewRegistry.
void registerPlatformView(String viewType, ui.PlatformViewFactory factory) {
  // ignore: undefined_prefixed_name
  ui.platformViewRegistry.registerViewFactory(viewType, factory);
}
