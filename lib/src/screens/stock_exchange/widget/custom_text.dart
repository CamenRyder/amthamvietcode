import 'package:flutter/material.dart';
import 'package:msvn/src/enums/text_stock_exchange_type.dart';
import 'package:msvn/main.dart';

class CustomTextStockExchange extends StatelessWidget {
  TextStockExchangeType? textStockExchangeType;
  String text;
  String? stockName;
  bool isChangeColor;
  String? text2;
  TextStyle? style;
  CustomTextStockExchange(
      {super.key,
      this.textStockExchangeType = TextStockExchangeType.NORMAL,
      required this.text,
      this.isChangeColor = false,
      this.stockName,
      this.text2,
      this.style});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: text,
        style: style ??
            GlobalStyles.boldStyle.copyWith(
                color: isChangeColor
                    ? Colors.white.withOpacity(0.5)
                    : textStockExchangeType == TextStockExchangeType.NORMAL
                        ? ColorConstants.grey6MBKED
                        : textStockExchangeType == TextStockExchangeType.UP
                            ? ColorConstants().green1MBKE
                            : textStockExchangeType ==
                                    TextStockExchangeType.DOWN
                                ? ColorConstants.red1MBKED
                                : textStockExchangeType ==
                                        TextStockExchangeType.PLAIN
                                    ? ColorConstants.yellow2MBKED
                                    : textStockExchangeType ==
                                            TextStockExchangeType.MAX
                                        ? ColorConstants().ceilingColor
                                        : textStockExchangeType ==
                                                TextStockExchangeType.MIN
                                            ? ColorConstants().floorColor
                                            : ColorConstants.white1MBKED,
                fontSize: 14),
        children: stockName != null
            ? <TextSpan>[
                TextSpan(
                    text: ' ' + stockName!,
                    style: GlobalStyles.boldStyle.copyWith(
                        fontSize: 14, color: ColorConstants().yellow2MBKE)),
                if (text2 != null) ...[
                  TextSpan(
                    text: ' ' + text2!,
                    style: style ??
                        GlobalStyles.boldStyle.copyWith(
                            color: textStockExchangeType ==
                                    TextStockExchangeType.NORMAL
                                ? ColorConstants.grey6MBKED
                                : textStockExchangeType ==
                                        TextStockExchangeType.UP
                                    ? ColorConstants.greenMBKED
                                    : textStockExchangeType ==
                                            TextStockExchangeType.DOWN
                                        ? ColorConstants.red1MBKED
                                        : textStockExchangeType ==
                                                TextStockExchangeType.PLAIN
                                            ? ColorConstants.yellow2MBKED
                                            : ColorConstants.white1MBKED,
                            fontSize: 14),
                  ),
                ]
              ]
            : [],
      ),
    );
  }
}

class CustomColumnText extends StatelessWidget {
  String title1;
  String title2;
  String? title3;
  String value1;
  bool valueChange1;
  bool valueChange2;
  bool valueChange3;
  TextStockExchangeType typevalue1;
  Function()? onTap1;
  String value2;
  TextStockExchangeType typevalue2;
  Function()? onTap2;
  String? value3;
  TextStockExchangeType? typevalue3;
  Function()? onTap3;
  CustomColumnText({
    super.key,
    required this.title1,
    required this.title2,
    this.title3,
    required this.value1,
    required this.typevalue1,
    this.onTap1,
    required this.value2,
    required this.typevalue2,
    this.onTap2,
    this.value3,
    this.typevalue3,
    this.onTap3,
    this.valueChange1 = false,
    this.valueChange2 = false,
    this.valueChange3 = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            onTap: onTap1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomTextStockExchange(
                  text: title1,
                ),
                CustomTextStockExchange(
                  text: value1,
                  textStockExchangeType: typevalue1,
                  isChangeColor: valueChange1,
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onTap2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomTextStockExchange(text: title2),
                CustomTextStockExchange(
                  text: value2,
                  textStockExchangeType: typevalue2,
                  isChangeColor: valueChange2,
                ),
              ],
            ),
          ),
          if (title3 != null) ...[
            InkWell(
              onTap: onTap3,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTextStockExchange(text: title3!),
                  CustomTextStockExchange(
                    text: value3!,
                    textStockExchangeType: typevalue3!,
                    isChangeColor: valueChange3,
                  ),
                ],
              ),
            ),
          ]
        ],
      ),
    );
  }
}

// class CustomColumnText extends StatelessWidget {
//   String title1;
//   String title2;
//   String title3;
//   String value1;
//   TextStockExchangeType typevalue1;
//   String value2;
//   TextStockExchangeType typevalue2;
//   String value3;
//   TextStockExchangeType typevalue3;

//   CustomColumnText(
//       {super.key,
//       required this.title1,
//       required this.title2,
//       required this.title3,
//       required this.value1,
//       required this.typevalue1,
//       required this.value2,
//       required this.typevalue2,
//       required this.value3,
//       required this.typevalue3});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               CustomTextStockExchange(
//                 text: title1,
//               ),
//               CustomTextStockExchange(text: title1),
//             ],
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               CustomTextStockExchange(text: "Hight"),
//               CustomTextStockExchange(text: "41.95"),
//             ],
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               CustomTextStockExchange(text: "Low"),
//               CustomTextStockExchange(
//                 text: "40.05",
//                 textStockExchangeType: TextStockExchangeType.DOWN,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
