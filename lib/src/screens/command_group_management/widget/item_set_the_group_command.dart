import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/command_group_management/command_group_management_provider.dart';
import 'package:msvn/src/widgets/constants.dart';

class ItemSetTheGroupCommand extends StatefulWidget {
  int index;
  ItemSetTheGroupCommand({super.key, required this.index});

  @override
  State<ItemSetTheGroupCommand> createState() => _ItemSetTheGroupCommandState();
}

class _ItemSetTheGroupCommandState extends State<ItemSetTheGroupCommand> {
  bool isShowError = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          isShowError = !isShowError;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: widget.index == 0
                ? BorderSide(
                    width: 0.5,
                    color: ColorConstants().mainColor,
                  )
                : BorderSide.none,
            bottom: BorderSide(
              width: 0.5,
              color: ColorConstants().mainColor,
            ),
          ),
        ),
        child: Column(
          children: [
            SizedBox(
              height: isShowError ? 15 : 25,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                isShowError
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "ACB ",
                                style: GlobalStyles2.normalStyle.copyWith(
                                    fontSize: textSize,
                                    fontWeight: FontWeight.w500,
                                    color: ColorConstants().white1MBKE),
                              ),
                              Text(
                                listStatusAdvance[getStringSide("")]
                                    .toUpperCase(),
                                style: GlobalStyles2.normalStyle.copyWith(
                                    fontSize: textSize,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.green),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            "Giá đặt không hợp lệ",
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Colors.red),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Text(
                            "ACB ",
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: textSize,
                                fontWeight: FontWeight.w500,
                                color: ColorConstants().white1MBKE),
                          ),
                          Text(
                            listStatusAdvance[getStringSide("")].toUpperCase(),
                            style: GlobalStyles2.normalStyle.copyWith(
                                fontSize: textSize,
                                fontWeight: FontWeight.w500,
                                color: Colors.green),
                          ),
                        ],
                      ),
                Spacer(),
                Text(
                  LocaleKeys.Order.tr() + ":",
                  style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize, color: ColorConstants().grey6MBKE),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  265555.convertNumberUS() + "x" + 13.5.convertDoubleNumberUS(),
                  style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize, color: ColorConstants().white1MBKE),
                ),
              ],
            ),
            // SizedBox(
            //   height: 10,
            // ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     //ngày tạo lệnh
            //     Text(
            //       convertDateDateTime(DateTime.now()),
            //       style: GlobalStyles2.normalStyle.copyWith(
            //           fontSize: textSize, color: ColorConstants().grey6MBKE),
            //     ),
            //     // giá trị
            //     Row(
            //       children: [
            //         Text(
            //           LocaleKeys.Order.tr() + ":",
            //           style: GlobalStyles2.normalStyle.copyWith(
            //               fontSize: textSize, color: ColorConstants().grey6MBKE),
            //         ),
            //         SizedBox(
            //           width: 10,
            //         ),
            //         Text(
            //           265555.convertNumberUS() +
            //               "x" +
            //               13.5.convertDoubleNumberUS(),
            //           style: GlobalStyles2.normalStyle.copyWith(
            //               fontSize: textSize, color: ColorConstants().white1MBKE),
            //         ),
            //       ],
            //     ),
            //   ],
            // ),
            SizedBox(
              height: isShowError ? 15 : 25,
            ),
          ],
        ),
      ),
    );
  }
}
