import 'dart:async';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerMarketPlaceWidget extends StatefulWidget {
  const BannerMarketPlaceWidget({Key? key}) : super(key: key);

  @override
  State<BannerMarketPlaceWidget> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerMarketPlaceWidget> {
  final List<String> banners = [
    "https://printgo.vn/uploads/media/789654/tong-hop-mau-banner-30-4-va-1-5-cap-nhap-moi-nhat_1618296402.png",
    "https://media.nvs.vn/uploads/sg-1746411781.png",
    "https://www.bvsc.com.vn/media/4gxfnpq1/banner-web.jpg",
    "https://cdn1.finhay.com.vn/wp-content/uploads/2021/05/23151748/Banner-5.png"
  ];

  late PageController _controller;
  late Timer _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: _currentPage);

    // Auto scroll mỗi 2s
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_controller.hasClients) {
        _currentPage++;
        if (_currentPage >= banners.length) {
          _currentPage = 0;
        }
        _controller.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height / 8;
    return Column(
      children: [
        SizedBox(
          height: height,
          child: PageView.builder(
            controller: _controller,
            itemCount: banners.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(9),
                  child: Image.network(
                    banners[index],
                    fit: BoxFit.fill,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 7),
        SmoothPageIndicator(
          controller: _controller,
          count: banners.length,
          effect: WormEffect(
            dotHeight: 7,
            dotWidth: 7,
            activeDotColor: Colors.white70,
            dotColor: Colors.grey,
          ),
        ),
      ],
    );
  }
}
