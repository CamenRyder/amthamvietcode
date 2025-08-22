import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

class BackGroundDialogFilter extends StatefulWidget {
  Widget content; // + content: Widget ở giữa màng hình.
  Function()
      onTapReset; // + onTapReset: sự kiện khi bấm nút reset trên đầu bộ lọc.
  Function()?
      onTapCancel; // + onTapCancel: sự kiện khi bấm nút Cancel ở phía dưới (không bắt buộc).
  Function()
      onTapConfirm; // + onTapConfirm: sự kiện khi bấm nút Confirm ở phía dưới.

  BackGroundDialogFilter(
      {super.key,
      required this.content,
      required this.onTapReset,
      this.onTapCancel,
      required this.onTapConfirm});

  @override
  State<BackGroundDialogFilter> createState() => _BackGroundDialogFilterState();
}

class _BackGroundDialogFilterState extends State<BackGroundDialogFilter> {
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Stack(
        children: [
          ClipRRect(
            child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                )),
          ),
          Dialog(
            insetPadding: EdgeInsets.only(
              left: 18,
              right: 18,
              // bottom: 188,
            ),
            backgroundColor:
                Theme.of(context).dialogBackgroundColor.withOpacity(0.5),
            child: GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 10),
                  child: Container(
                    padding: EdgeInsets.all(20),
                    constraints: BoxConstraints(
                      minWidth: 400,
                      maxWidth: 1500,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  widget.onTapReset();
                                },
                                child: Text(
                                  LocaleKeys.Reset.tr(),
                                  style: GlobalStyles2.boldStyle.copyWith(
                                    fontSize: titleSize,
                                    color: ColorConstants().mainColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          widget.content,
                          //Row button submit
                          Padding(
                            padding: const EdgeInsets.only(top: 30, bottom: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (widget.onTapCancel != null) {
                                        widget.onTapCancel!();
                                      }

                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 50,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Theme.of(context).shadowColor,
                                      ),
                                      child: Text(
                                        LocaleKeys.Cancel.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: textSize - 1,
                                          color: Theme.of(context)
                                              .primaryColorDark,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  flex: 1,
                                  child: GestureDetector(
                                    onTap: () {
                                      widget.onTapConfirm();
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      height: 50,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: ColorConstants().mainColor,
                                      ),
                                      child: Text(
                                        LocaleKeys.Search.tr(),
                                        style: GlobalStyles2.boldStyle.copyWith(
                                          fontSize: textSize - 1,
                                          color: ColorConstants().black1MBKE,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
