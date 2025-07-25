import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart'; // Add this package in pubspec.yaml

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onFinish;
  const OnboardingScreen({required this.onFinish, super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _pageIndex = 0;

  final List<Map<String, String>> _pages = [
    {
      'title': 'Welcome!',
      'desc': 'Discover the app’s features.',
      'image': 'assets/images/banner1.jpeg' // Replace with your lottie/asset path
    },
    {
      'title': 'Track & Buy',
      'desc': 'Add items to cart and place orders easily.',
      'image': 'assets/images/banner1.jpeg'
    },
    {
      'title': 'Let’s Begin',
      'desc': 'Start your journey now!',
      'image': 'assets/images/banner1.jpeg'
    },
  ];

  void _skip() => widget.onFinish();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (index) => setState(() => _pageIndex = index),
            itemBuilder: (_, index) {
              final item = _pages[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60),
                child: Column(
                  children: [
                    if (item['image']!.endsWith('.json'))
                      Expanded(child: Lottie.asset(item['image']!))
                    else
                      Expanded(child: Image.asset(item['image']!)),
                    Text(item['title']!, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),
                    Text(item['desc']!, textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
                  ],
                ),
              );
            },
          ),

          // Skip Button
          Positioned(
            top: 40,
            right: 20,
            child: _pageIndex != _pages.length - 1
                ? TextButton(onPressed: _skip, child: Text("Skip", style: TextStyle(color: Colors.blue)))
                : SizedBox(),
          ),

          // Page Indicator
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                return AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 6),
                  width: _pageIndex == index ? 16 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _pageIndex == index ? Colors.blue : Colors.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
          ),

          // Next / Get Started Button
          Positioned(
            bottom: 40,
            right: 30,
            child: ElevatedButton(
              onPressed: () {
                if (_pageIndex == _pages.length - 1) {
                  widget.onFinish();
                } else {
                  _controller.nextPage(
                      duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
                }
              },
              child: Text(_pageIndex == _pages.length - 1 ? "Get Started" : "Next"),
            ),
          ),
        ],
      ),
    );
  }
}
