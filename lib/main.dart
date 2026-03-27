import 'package:flutter/material.dart';
import 'package:audio_service/audio_service.dart';

import 'app.dart';
import 'services/radio_audio_handler.dart';

late final RadioAudioHandler radioHandler;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Put your SAME old working stream URL here (the one you had before)
  const streamUrl = 'https://onlineradio.fixlab.lk/live';

  final handler = await AudioService.init(
    builder: () => RadioAudioHandler(streamUrl: streamUrl),
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'lk.supreme.radio.playback',
      androidNotificationChannelName: 'Supreme Radio',
      androidNotificationOngoing: true,
    ),
  );

  radioHandler = handler as RadioAudioHandler;

  runApp(const SupremeRadioApp());
}
