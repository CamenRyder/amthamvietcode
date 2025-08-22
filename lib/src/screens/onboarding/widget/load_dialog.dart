import 'dart:async';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class LoadDialog extends StatefulWidget {
  bool Error;
  LoadDialog({super.key, required this.Error});

  @override
  State<LoadDialog> createState() => _LoadDialogState();
}

class _LoadDialogState extends State<LoadDialog> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 150,
            width: double.infinity,
            child: Center(
              child: CircularProgressIndicator(
                color: ColorConstants().yellow2MBKE,
              ),
            ),
          ),
          if (widget.Error == true) ...[
            InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                height: 35,
                width: (GetSize().getWidth(context) - 90) * 5 / 8,
                // ignore: sort_child_properties_last
                child: Center(
                  child: AutoSizeText(
                    LocaleKeys.cancel.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14,
                      color: ColorConstants().grey2MBKE,
                    ),
                  ),
                ),
                decoration: BoxDecoration(
                  color: ColorConstants().yellow2MBKE,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ]
        ],
      ),
    );
  }
}
