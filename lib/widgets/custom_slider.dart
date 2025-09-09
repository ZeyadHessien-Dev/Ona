
import 'dart:async';

import 'package:flutter/material.dart';

class CustomSlider extends StatefulWidget {

  @override
  State<CustomSlider> createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  final PageController _controller = PageController();
  int _currentIndex = 0;
  Timer? _timer; // عشان نمسك التايمر ونوقفه لما نحتاج

  final List<String> images = [
    "assets/images/1.jpg",
    "assets/images/2.jpg",
    "assets/images/3.jpg",
    "assets/images/4.jpg",
    "assets/images/5.jpg",
    "assets/images/6.jpg",
    "assets/images/7.jpg",
    "assets/images/8.jpg",
  ];

  final List<String> titles = [
    "Supplying any required sporting role",
    "players scouting, Evaluation & players Acquisition",
    "Training programs DeveLopment",
    "Medical Treating programms for players",
    "International Camps management",
    "(Technical /physical) players Development ",
    "Accommodation management (End to end travel planning)",
    "Providing transportation",
  ];

  @override
  void initState() {
    super.initState();

    // تايمر يقلب كل 3 ثواني
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentIndex < images.length - 1) {
        _controller.nextPage(
          duration: const Duration(milliseconds: 500),
          curve: Curves.ease,
        );
      } else {
        // لو وصلنا لآخر صورة نرجع لأول صورة
        _controller.jumpToPage(0);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // نوقف التايمر لما الويدجت يتقفل
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // PageView
        PageView.builder(
          controller: _controller,
          itemCount: images.length,
          onPageChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(images[index]),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                color: Colors.black.withOpacity(0.4), // Dark overlay
                child: Center(
                  child: Text(
                    titles[index],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        // Dots Indicator
        Positioned(
          bottom: 16,
          left: 16,
          child: Row(
            children: List.generate(images.length, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentIndex == index ? Colors.orange : Colors.white,
                  shape: BoxShape.circle,
                ),
              );
            }),
          ),
        ),

        // Arrows
        Positioned(
          bottom: 8,
          right: 16,
          child: Row(
            children: [
              _ArrowButton(
                icon: Icons.arrow_back_ios,
                onTap: () {
                  if (_currentIndex > 0) {
                    _controller.previousPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  }
                },
              ),
              const SizedBox(width: 40),
              _ArrowButton(
                icon: Icons.arrow_forward_ios,
                onTap: () {
                  if (_currentIndex < images.length - 1) {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.ease,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ArrowButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7.5, vertical: 10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.withOpacity(0.5),
        ),
        child: Icon(icon, color: Colors.white, size: 15),
      ),
    );
  }
}
