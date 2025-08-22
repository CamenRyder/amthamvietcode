import 'dart:io';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:shared/globals.dart';

class GuideAdvance extends StatefulWidget {
  const GuideAdvance({Key? key}) : super(key: key);

  @override
  _GuideAdvanceState createState() => _GuideAdvanceState();
}

class _GuideAdvanceState extends State<GuideAdvance> {
  TapDownDetails? _doubleTapDetails;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: GestureDetector(
            onTap: (() => Navigator.pop(
                  context,
                )),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Row(
                    children: [
                      Icon(
                        Icons.arrow_back_ios,
                        size: 20,
                        color: ColorConstants().mainColor,
                      ),
                      Text(
                        LocaleKeys.instructions_for_advance_payment.tr(),
                        style: GlobalStyles2.normalStyle.copyWith(
                          color: ColorConstants().mainColor,
                          fontSize: appBarSize,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        body: Text("Test")
      ),
    );
  }

  /// Just testing internal rendering logic
}
