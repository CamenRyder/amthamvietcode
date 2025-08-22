import 'package:flutter/material.dart'; 
import 'package:msvn/main.dart';
class SwithcChart extends StatefulWidget {
  Function(int)? onTap;
  SwithcChart({super.key, required this.onTap});

  @override
  State<SwithcChart> createState() => _SwithcChartState();
}

class _SwithcChartState extends State<SwithcChart> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: SizedBox(
        height: 30,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  index = 0;
                });
                widget.onTap!(index);
              },
              child: Container(
                width: 50,
                child: Center(
                  child: SvgPicture.asset(
                    "assets/images/svg/line-chart-svgrepo-com.svg",
                    color: Colors.white,
                    height: 16,
                  ),
                ),
                decoration: BoxDecoration(
                  color: index == 0
                      ? Color.fromRGBO(255, 208, 0, 0.333)
                      : Color.fromRGBO(43, 46, 55, 0.51),
                  borderRadius: index == 0
                      ? BorderRadius.circular(4)
                      : BorderRadius.only(
                          topLeft: Radius.circular(4),
                          bottomLeft: Radius.circular(4)),
                ),
              ),
            ),
            if (index != 1 && index != 0) ...[
              Container(
                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                  width: 1,
                  color: ColorConstants.grey6MBKED),
            ],
            InkWell(
              onTap: () {
                setState(() {
                  index = 1;
                });
                widget.onTap!(index);
              },
              child: Container(
                width: 50,
                child: Center(
                    child: SvgPicture.asset(
                  "assets/images/svg/candlestick-svgrepo-com.svg",
                  color: Colors.white,
                  height: 16,
                )),
                decoration: BoxDecoration(
                  color: index == 1
                      ? Color.fromRGBO(255, 208, 0, 0.333)
                      : Color.fromRGBO(43, 46, 55, 0.51),
                  borderRadius: index == 1 ? BorderRadius.circular(4) : null,
                ),
              ),
            ),
            if (index != 1 && index != 2) ...[
              Container(
                  margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
                  width: 1,
                  color: ColorConstants.grey6MBKED),
            ],
            InkWell(
              onTap: () {
                setState(() {
                  index = 2;
                });
                widget.onTap!(index);
              },
              child: Container(
                width: 50,
                child: Center(
                  child: SvgPicture.asset(
                    "assets/images/svg/line-chart-svgrepo-com.svg",
                    color: Colors.white,
                    height: 16,
                  ),
                ),
                decoration: BoxDecoration(
                  color: index == 2
                      ? Color.fromRGBO(255, 208, 0, 0.333)
                      : Color.fromRGBO(43, 46, 55, 0.51),
                  borderRadius: index == 2
                      ? BorderRadius.circular(4)
                      : BorderRadius.only(
                          topLeft: Radius.circular(4),
                          bottomLeft: Radius.circular(4)),
                ),
              ),
            ),

            // if (index != 2 && index != 3) ...[
            //   Container(
            //       margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
            //       width: 1,
            //       color: ColorConstants.grey6MBKED),
            // ],

            // InkWell(
            //   onTap: () {
            //     setState(() {
            //       index = 3;
            //     });
            //     widget.onTap!(index);
            //   },
            //   child: Container(
            //     width: 50,
            //     child: Center(
            //         child: Text(
            //       "6M",
            //       style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
            //     )),
            //     decoration: BoxDecoration(
            //       color: index == 3
            //           ? Color.fromRGBO(255, 208, 0, 0.333)
            //           : Color.fromRGBO(43, 46, 55, 0.51),
            //       borderRadius: index == 3 ? BorderRadius.circular(4) : null,
            //     ),
            //   ),
            // ),
            // if (index != 3 && index != 4) ...[
            //   Container(
            //       margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
            //       width: 1,
            //       color: ColorConstants.grey6MBKED),
            // ],
            // InkWell(
            //   onTap: () {
            //     setState(() {
            //       index = 4;
            //     });
            //     widget.onTap!(index);
            //   },
            //   child: Container(
            //     width: 50,
            //     child: Center(
            //         child: Text(
            //       "1Y",
            //       style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
            //     )),
            //     decoration: BoxDecoration(
            //       color: index == 4
            //           ? Color.fromRGBO(255, 208, 0, 0.333)
            //           : Color.fromRGBO(43, 46, 55, 0.51),
            //       borderRadius: index == 4 ? BorderRadius.circular(4) : null,
            //     ),
            //   ),
            // ),
            // if (index != 4 && index != 5) ...[
            //   Container(
            //       margin: EdgeInsets.fromLTRB(0, 5, 0, 5),
            //       width: 1,
            //       color: ColorConstants.grey6MBKED),
            // ],
            // InkWell(
            //   onTap: () {
            //     setState(() {
            //       index = 5;
            //     });
            //     widget.onTap!(index);
            //   },
            //   child: Container(
            //     width: 50,
            //     child: Center(
            //         child: Text(
            //       "3Y",
            //       style: GlobalStyles.boldStyle.copyWith(color: Colors.white),
            //     )),
            //     decoration: BoxDecoration(
            //       color: index == 5
            //           ? Color.fromRGBO(255, 208, 0, 0.333)
            //           : Color.fromRGBO(43, 46, 55, 0.51),
            //       borderRadius: index == 4
            //           ? BorderRadius.circular(4)
            //           : BorderRadius.only(
            //               topRight: Radius.circular(4),
            //               bottomRight: Radius.circular(4)),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
