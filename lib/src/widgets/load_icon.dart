import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:msvn/src/utils/app_state_notifier.dart';
import 'package:shared/globals.dart';

class LoadIcon extends StatefulWidget {
  const LoadIcon({
    super.key,
  });

  @override
  State<LoadIcon> createState() => _LoadIconState();
}

class _LoadIconState extends State<LoadIcon> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Center(
        child: SpinKitThreeBounce(
      color: Colors.white,
      size: 30,
      controller: AnimationController(
          vsync: this, duration: const Duration(milliseconds: 1000)),
    ));
  }
}
