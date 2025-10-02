import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  double angle = 0;
  int count = 0;
  int phraseIndex = 0;

  final List<String> phrases = [
    "سُبْحَانَ اللَّهِ",
    "الْحَمْدُ لِلَّهِ",
    "اللَّهُ أَكْبَرُ",
    "أَسْتَغْفِرُ اللَّهَ",
  ];

  void _rotateSebha() {
    setState(() {
      angle += 30 * math.pi / 180;
      count++;
      if (count == 33) {
        count = 0;
        phraseIndex = (phraseIndex + 1) % phrases.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImagesAssets.sebhaBackground),
          fit: BoxFit.fill,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(ImagesAssets.islamiLogo),
            Text(
              "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
              style: TextStyle(
                color: ColorsManager.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(ImagesAssets.sebhaUp),
                    GestureDetector(
                      onTap: _rotateSebha,
                      child: Transform.rotate(
                        angle: angle,
                        child: Image.asset(ImagesAssets.sebhaBody),
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      phrases[phraseIndex],
                      style: TextStyle(
                        color: ColorsManager.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16,),
                    Text(
                      count.toString(),
                      style: TextStyle(
                        color: ColorsManager.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    )
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
