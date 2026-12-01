import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await preloadNotes();
  runApp(const XylophoneApp());
}

final List<AudioPlayer> notePlayers = [];

Future<void> preloadNotes() async {
  for (var i = 1; i <= kKeyColors.length; i++) {
    final player = AudioPlayer();
    await player.setPlayerMode(PlayerMode.lowLatency);
    await player.setReleaseMode(ReleaseMode.stop);
    await player.setSource(AssetSource('note$i.wav'));
    notePlayers.add(player);
  }
}

const List<Color> kKeyColors = [
  Colors.red,
  Colors.orange,
  Colors.yellow,
  Colors.green,
  Colors.teal,
  Colors.blue,
  Colors.purple,
];

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  Future<void> playSound(int soundNumber) async {
    final player = notePlayers[soundNumber - 1];
    await player.stop();
    await player.resume();
  }

  Widget buildKey({
    required Color color,
    required int soundNumber,
    required int index,
  }) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 12.0 + index * 10,
          vertical: 5,
        ),
        child: TextButton(
          key: ValueKey('key-$soundNumber'),
          onPressed: () => playSound(soundNumber),
          style: TextButton.styleFrom(
            backgroundColor: color,
            overlayColor: Colors.white,
            elevation: 6,
            shadowColor: Colors.black,
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0.35),
                  Colors.white.withValues(alpha: 0.0),
                  Colors.black.withValues(alpha: 0.25),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
            child: const SizedBox.expand(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [_KeyPin(), _KeyPin()],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Xylophone',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF2B1B12),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1E120C),
          foregroundColor: Colors.white,
          title: const Text('Xylophone'),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < kKeyColors.length; i++)
                  buildKey(color: kKeyColors[i], soundNumber: i + 1, index: i),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _KeyPin extends StatelessWidget {
  const _KeyPin();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.4, -0.4),
          colors: [Color(0xFFF5F5F5), Color(0xFF8A8A8A)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
    );
  }
}
