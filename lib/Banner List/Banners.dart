import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AutoCarousel extends StatefulWidget {
  @override
  _AutoCarouselState createState() => _AutoCarouselState();
}

class _AutoCarouselState extends State<AutoCarousel> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  List<String> bannerUrls = [];
  late Timer _timer;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchBannerImages();
  }

  Future<void> fetchBannerImages() async {
    try {
      final snapshot = await FirebaseFirestore.instance.collection('banners').get();
      final urls = snapshot.docs.map((doc) => doc['imageUrl'] as String).toList();

      if (urls.isNotEmpty) {
        setState(() {
          bannerUrls = urls;
          isLoading = false;
        });

        _timer = Timer.periodic(Duration(seconds: 3), (Timer timer) {
          if (_currentPage < bannerUrls.length - 1) {
            _currentPage++;
          } else {
            _currentPage = 0;
          }
          _controller.animateToPage(
            _currentPage,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        });
      }
    } catch (e) {
      print("❌ Error loading banners: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    if (_timer.isActive) _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(child: CircularProgressIndicator())
        : bannerUrls.isEmpty
        ? Center(child: Text("No banners found"))
        : SizedBox(
      height: 200,
      child: PageView.builder(
        controller: _controller,
        itemCount: bannerUrls.length,
        itemBuilder: (context, index) {
          return Image.network(
            bannerUrls[index],
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Center(child: CircularProgressIndicator());
            },
          );
        },
      ),
    );
  }
}
