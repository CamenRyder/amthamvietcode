import 'package:animated_size_and_fade/animated_size_and_fade.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/command_group_management/command_group_management_provider.dart';
import 'package:msvn/src/screens/order_confirmation/widget/checkbox_custom.dart';
import 'package:msvn/src/widgets/constants.dart';

class ItemSetCommandTab extends StatefulWidget {
  int index;
  bool editing;
  ItemSetCommandTab({super.key, required this.index, required this.editing});

  @override
  State<ItemSetCommandTab> createState() => _ItemSetCommandTabState();
}

class _ItemSetCommandTabState extends State<ItemSetCommandTab> {
  bool select = false;
  @override
  Widget build(BuildContext context) {
    if (widget.editing) {
      return CheckboxCustom(
        value: false,
        onCheck: (value) {
          // widget.onCheck(value);
        },
        childTitle: InkWell(
          onTap: () {
            setState(() {
              select = !select;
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
                  height: 15,
                ),
                Row(
                  children: [
                    Text(
                      "ACB ",
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: appBarSize,
                          color: ColorConstants().white1MBKE),
                    ),
                    Text(
                      listStatusAdvance[getStringSide("")].toUpperCase(),
                      style: GlobalStyles2.normalStyle
                          .copyWith(fontSize: appBarSize, color: Colors.green),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //ngày tạo lệnh
                    Text(
                      convertDateDateTime(DateTime.now()),
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().grey6MBKE),
                    ),
                    // giá trị
                    Row(
                      children: [
                        Text(
                          LocaleKeys.Order.tr() + ":",
                          style: GlobalStyles2.normalStyle.copyWith(
                              fontSize: textSize,
                              color: ColorConstants().grey6MBKE),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          265555.convertNumberUS() +
                              "x" +
                              13.5.convertDoubleNumberUS(),
                          style: GlobalStyles2.normalStyle.copyWith(
                              fontSize: textSize,
                              color: ColorConstants().white1MBKE),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                AnimatedSizeAndFade(
                  fadeDuration: const Duration(milliseconds: 300),
                  sizeDuration: const Duration(milliseconds: 300),
                  child: select ? _detailOrder() : SizedBox(),
                )
              ],
            ),
          ),
        ),
      );
    }
    return InkWell(
      onTap: () {
        setState(() {
          select = !select;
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
              height: 15,
            ),
            Row(
              children: [
                Text(
                  "ACB ",
                  style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: appBarSize, color: ColorConstants().white1MBKE),
                ),
                Text(
                  listStatusAdvance[getStringSide("")].toUpperCase(),
                  style: GlobalStyles2.normalStyle
                      .copyWith(fontSize: appBarSize, color: Colors.green),
                ),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //ngày tạo lệnh
                Text(
                  convertDateDateTime(DateTime.now()),
                  style: GlobalStyles2.normalStyle.copyWith(
                      fontSize: textSize, color: ColorConstants().grey6MBKE),
                ),
                // giá trị
                Row(
                  children: [
                    Text(
                      LocaleKeys.Order.tr() + ":",
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().grey6MBKE),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      265555.convertNumberUS() +
                          "x" +
                          13.5.convertDoubleNumberUS(),
                      style: GlobalStyles2.normalStyle.copyWith(
                          fontSize: textSize,
                          color: ColorConstants().white1MBKE),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            AnimatedSizeAndFade(
              fadeDuration: const Duration(milliseconds: 300),
              sizeDuration: const Duration(milliseconds: 300),
              child: select
                  ? _detailOrder()
                  : Container(
                      key: Key("value2"),
                    ),
            )
          ],
        ),
      ),
    );
  }

  Widget _detailOrder() {
    return Container(
      key: Key("value1"),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //ngày tạo lệnh
              Text(
                "Loại lệnh",
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize, color: ColorConstants().grey6MBKE),
              ),
              // giá trị
              Text(
                "LO",
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize, color: ColorConstants().white1MBKE),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //ngày tạo lệnh
              Text(
                "Giá trị",
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize, color: ColorConstants().grey6MBKE),
              ),
              // giá trị
              Text(
                126000000.convertNumberUS(),
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize, color: ColorConstants().white1MBKE),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //ngày tạo lệnh
              Text(
                "SHL gốc",
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize, color: ColorConstants().grey6MBKE),
              ),
              // giá trị
              Text(
                "20862",
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize, color: ColorConstants().white1MBKE),
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //ngày tạo lệnh
              Text(
                "Thời gian đẩy lệnh",
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize, color: ColorConstants().grey6MBKE),
              ),
              // giá trị
              Text(
                "22/06/2021 16:14:17",
                style: GlobalStyles2.normalStyle.copyWith(
                    fontSize: textSize, color: ColorConstants().white1MBKE),
              ),
            ],
          ),
          SizedBox(
            height: 15,
          ),
        ],
      ),
    );
  }
}
