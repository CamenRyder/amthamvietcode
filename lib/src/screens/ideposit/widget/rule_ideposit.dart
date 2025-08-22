import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/globals.dart';

class RuleIDeposit extends StatefulWidget {
  const RuleIDeposit({Key? key}) : super(key: key);

  @override
  _RuleIDepositState createState() => _RuleIDepositState();
}

class _RuleIDepositState extends State<RuleIDeposit> {
  TapDownDetails? _doubleTapDetails;
  bool isVN = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text("pdf"),
      ),
      body: Text("pdf")
    );
  }
}
