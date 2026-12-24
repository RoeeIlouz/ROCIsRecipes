import 'dart:async';

import 'package:flutter/services.dart';

/// Text shared to the app from another app (Instagram, TikTok, a browser) through the Android share
/// sheet. MainActivity holds what arrived and hands it over on this channel.
class ShareInbox {
  ShareInbox({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel('rocis_recipes/share');

  final MethodChannel _channel;
  final _texts = StreamController<String>.broadcast();

  /// Every share, including the one that opened the app (after [start]).
  Stream<String> get texts => _texts.stream;

  /// Starts listening. Call once the app can show a screen for a share.
  Future<void> start() async {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'shared') _add(call.arguments);
    });
    try {
      _add(await _channel.invokeMethod<String>('takeShared'));
    } on MissingPluginException {
      // Not on Android (tests, other platforms): nothing is ever shared.
    } on PlatformException {
      // Nothing to hand over.
    }
  }

  void _add(Object? text) {
    if (text is String && text.trim().isNotEmpty) _texts.add(text.trim());
  }
}
