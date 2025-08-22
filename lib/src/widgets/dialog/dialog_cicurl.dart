import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

Future<void> dialogCircular(
  BuildContext context,
) async {
  return showDialog<void>(
    context: context, useSafeArea: true,
    barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      // Timer(const Duration(milliseconds: 5000), () {
      //   Navigator.pop(context);
      // });
      return Center(
        child: CircularProgressIndicator(
          color: ColorConstants().yellow2MBKE,
        ),
      );
    },
  );
}

class NotificationDialog extends StatefulWidget {
  Function()? ontap;
  Widget? content;
  String title;
  NotificationDialog(
      {super.key, required this.ontap, required this.title, this.content});

  @override
  State<NotificationDialog> createState() => _NotificationDialogState();
}

class _NotificationDialogState extends State<NotificationDialog> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants().black2MBKE,
      body: Center(
        child: CircularProgressIndicator(
          color: ColorConstants().yellow2MBKE,
        ),
      ),
    );
  }
}
