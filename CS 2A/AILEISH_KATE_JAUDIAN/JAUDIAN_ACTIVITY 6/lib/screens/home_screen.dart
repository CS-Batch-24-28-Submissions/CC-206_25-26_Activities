import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AudioPlayer player = AudioPlayer();

  Future<void> playSound() async {
    await player.play(
      AssetSource('asset/audio/pet_sound.mp3'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [

            const Text(
              "My Pet",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Container(
              height: 250,
              width: 250,
              decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(15),
                image: const DecorationImage(
                  image: AssetImage(
                    'assets/images/pet.jpg',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: playSound,
              icon: const Icon(Icons.volume_up),
              label: const Text(
                "Play Pet Sound",
              ),
            ),
          ],
        ),
      ),
    );
  }
}