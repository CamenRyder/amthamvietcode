import 'dart:io';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/globals.dart';

class GuideIDeposit extends StatefulWidget {
  const GuideIDeposit({Key? key}) : super(key: key);

  @override
  _GuideIDepositState createState() => _GuideIDepositState();
}

class _GuideIDepositState extends State<GuideIDeposit> {
  TapDownDetails? _doubleTapDetails;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: GestureDetector(
          onTap: (() => Navigator.pop(
                context,
              )),
          child: Text("Test"),
        ),
      ),
      body: Text("Test")
    );
  }
}
