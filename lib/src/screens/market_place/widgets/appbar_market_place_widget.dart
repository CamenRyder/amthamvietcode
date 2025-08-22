import 'package:flutter/material.dart';
import 'package:hidable/hidable.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class AppbarMarketPlaceWidget extends StatelessWidget {
  const AppbarMarketPlaceWidget({super.key, required this.scrollController});
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Hidable(
        controller: scrollController,
        enableOpacityAnimation: true,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          color: Colors.black87,
          child: Row(
            children: [
              Text(
                "Khám phá",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              Spacer(),
              IconButton(
                  onPressed: () {},
                  icon: Icon(
                    LucideIcons.search,
                    size: 20,
                  ))
            ],
          ),
        ));
  }
}
