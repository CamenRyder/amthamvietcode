import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/setting/widget/dialog_confirm.dart';

class CustomDialogRangting {
  static void ratingDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return Center(
            child: Container(
              height: 450,
              width: GetSize().getWidth(context) - 50,
              margin: EdgeInsets.fromLTRB(25.0, 0, 25.0, 0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Container(
                  margin: EdgeInsets.only(bottom: 25), child: RatingCustom()),
            ),
          );
        });
  }
}

class RatingCustom extends StatefulWidget {
  const RatingCustom({super.key});

  @override
  State<RatingCustom> createState() => _RatingCustomState();
}

class _RatingCustomState extends State<RatingCustom> {
  double _rating = 2.0;
  double _initialRating = 2.0;
  bool _isVertical = false;
  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(10),
      color: ColorConstants().white1MBKE,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("X",
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().black1MBKE, fontSize: 20)),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                  "Hãy cho chúng tôi biết mức độ hài lòng với các dịch vụ",
                  minFontSize: 14,
                  maxFontSize: 18,
                  overflow: TextOverflow.clip,
                  style: GlobalStyles.boldStyle.copyWith(
                    color: Colors.black,
                  ),
                ),
                SizedBox(
                  height: 8,
                ),
                AutoSizeText(
                  "Dịch vụ margin",
                  minFontSize: 14,
                  maxFontSize: 18,
                  overflow: TextOverflow.clip,
                  style: GlobalStyles.boldStyle.copyWith(color: Colors.black),
                ),
                SizedBox(
                  height: 3,
                ),
                RatingBar(
                  initialRating: _initialRating,
                  direction: _isVertical ? Axis.vertical : Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  ratingWidget: RatingWidget(
                    full: Icon(
                      Icons.star,
                      color: Colors.yellow,
                    ),
                    half: Icon(
                      Icons.star_half,
                      color: Colors.yellow,
                    ),
                    empty: Icon(
                      Icons.star_outline,
                      color: Colors.yellow,
                    ),
                  ),
                  itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                  onRatingUpdate: (rating) {
                    setState(() {
                      _rating = rating;
                    });
                  },
                  updateOnDrag: true,
                ),
                SizedBox(
                  height: 8,
                ),
                AutoSizeText(
                  "Dịch vụ mô giới",
                  minFontSize: 14,
                  maxFontSize: 18,
                  overflow: TextOverflow.clip,
                  style: GlobalStyles.boldStyle.copyWith(color: Colors.black),
                ),
                SizedBox(
                  height: 3,
                ),
                RatingBar(
                  initialRating: _initialRating,
                  direction: _isVertical ? Axis.vertical : Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  ratingWidget: RatingWidget(
                    full: Icon(
                      Icons.star,
                      color: Colors.yellow,
                    ),
                    half: Icon(
                      Icons.star_half,
                      color: Colors.yellow,
                    ),
                    empty: Icon(
                      Icons.star_outline,
                      color: Colors.yellow,
                    ),
                  ),
                  itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                  onRatingUpdate: (rating) {
                    setState(() {
                      _rating = rating;
                    });
                  },
                  updateOnDrag: true,
                ),
                SizedBox(
                  height: 8,
                ),
                AutoSizeText(
                  "Dịch vụ tổng đài",
                  minFontSize: 14,
                  maxFontSize: 18,
                  overflow: TextOverflow.clip,
                  style: GlobalStyles.boldStyle.copyWith(color: Colors.black),
                ),
                SizedBox(
                  height: 3,
                ),
                RatingBar(
                  initialRating: _initialRating,
                  direction: _isVertical ? Axis.vertical : Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  ratingWidget: RatingWidget(
                    full: Icon(
                      Icons.star,
                      color: Colors.yellow,
                    ),
                    half: Icon(
                      Icons.star_half,
                      color: Colors.yellow,
                    ),
                    empty: Icon(
                      Icons.star_outline,
                      color: Colors.yellow,
                    ),
                  ),
                  itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                  onRatingUpdate: (rating) {
                    setState(() {
                      _rating = rating;
                    });
                  },
                  updateOnDrag: true,
                ),
                Spacer(),
                InkWell(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return DilogConfirm();
                        });
                  },
                  child: Container(
                    margin: EdgeInsets.fromLTRB(35, 15, 35, 15),
                    color: Colors.amber,
                    height: 50,
                    child: Center(
                        child: Text(
                      "Gửi phản hồi",
                      style:
                          GlobalStyles.boldStyle.copyWith(color: Colors.black),
                    )),
                  ),
                ),
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
