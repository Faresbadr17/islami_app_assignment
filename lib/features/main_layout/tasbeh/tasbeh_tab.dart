import 'package:flutter/material.dart';
import 'package:islami_app_online_sat/core/resources/colors_manager.dart';

class TasbehTab extends StatefulWidget {
  const TasbehTab({super.key});

  @override
  State<TasbehTab> createState() => _TasbehTabState();
}

class _TasbehTabState extends State<TasbehTab>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  int count = 0;
  int currentDhikrIndex = 0;

  final List<String> adhkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
    "لا إله إلا الله",
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() {
    setState(() {
      count++;

      if (count > 33) {
        count = 1;
        currentDhikrIndex = (currentDhikrIndex + 1) % adhkar.length;
      }
    });


    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/Background_tasbeh.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 30),
          Image.asset("assets/images/islami_logo.png"),
          const SizedBox(height: 24),
          Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: ColorsManager.white,
            ),
          ),
          const SizedBox(height: 100),


          GestureDetector(
            onTap: _onTap,
            child: Stack(
              alignment: Alignment.center,
              children: [

                RotationTransition(
                  turns: Tween(begin: 0.0, end: 1.0).animate(_controller),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Image.asset(
                        "assets/images/SebhaBody.png",
                        width: 380,
                        height: 460,
                      ),
                      Positioned(
                        top: -30,
                        child: Image.asset(
                          "assets/images/Sebhahead.png",
                          width: 100,
                          height: 86,
                        ),
                      ),
                    ],
                  ),
                ),


                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      adhkar[currentDhikrIndex],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "$count",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
