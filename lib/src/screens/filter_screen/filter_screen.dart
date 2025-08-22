import 'dart:math';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/filter_screen/KQ_filtter_csreen.dart';
import 'package:msvn/src/screens/filter_screen/create_filter.dart';
import 'package:msvn/src/screens/filter_screen/model/data_filter_model.dart';
import 'package:msvn/src/screens/filter_screen/model/filter_model.dart';
import 'package:msvn/src/screens/navigator_screen.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  List<DataFilterModel> dataFilterModels = dataFilterModel;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return await Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
                builder: (context) => NavigatorScreen(
                      selectIndex: 0,
                    )),
            (route) => false);
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: ColorConstants().buttonColor,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              size: 20,
            ),
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                      builder: (context) => NavigatorScreen(
                            selectIndex: 0,
                          )),
                  (route) => false);
            },
          ),
          title: Text(
            LocaleKeys.Filter.tr(),
            style: GlobalStyles.boldStyle
                .copyWith(color: ColorConstants().white1MBKE),
          ),
          centerTitle: true,
          actions: [
            // Padding(
            //   padding: const EdgeInsets.only(right: 10),
            //   child: InkWell(
            //     onTap: () {
            //       int index = Random().nextInt(5);
            //       setState(() {
            //         switch (index) {
            //           case 0:
            //             dataFilterModels = dataFilterModel1;
            //             break;
            //           case 1:
            //             dataFilterModels = dataFilterModel2;
            //             break;
            //           case 2:
            //             dataFilterModels = dataFilterModel3;
            //             break;
            //           case 3:
            //             dataFilterModels = dataFilterModel4;
            //             break;
            //           case 4:
            //             dataFilterModels = dataFilterModel5;
            //             break;
            //           case 5:
            //             dataFilterModels = dataFilterModel6;
            //             break;
            //           default:
            //             dataFilterModels = dataFilterModel;
            //         }
            //       });
            //     },
            //     child: Icon(
            //       Icons.refresh,
            //       size: 20,
            //       color: Colors.white,
            //     ),
            //   ),
            // )
          ],
        ),
        bottomSheet: Padding(
          padding: const EdgeInsets.fromLTRB(20, 25.0, 20, 30),
          child: InkWell(
            borderRadius: BorderRadius.circular(5),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CreateFilterScreen(
                          onTap: () {
                            int index = Random().nextInt(5);
                            setState(() {
                              switch (index) {
                                case 0:
                                  dataFilterModels = dataFilterModel1;
                                  break;
                                case 1:
                                  dataFilterModels = dataFilterModel2;
                                  break;
                                case 2:
                                  dataFilterModels = dataFilterModel3;
                                  break;
                                case 3:
                                  dataFilterModels = dataFilterModel4;
                                  break;
                                case 4:
                                  dataFilterModels = dataFilterModel5;
                                  break;
                                case 5:
                                  dataFilterModels = dataFilterModel6;
                                  break;
                                default:
                                  dataFilterModels = dataFilterModel;
                              }
                            });
                            Navigator.pop(context);
                          },
                        )),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: ColorConstants().buttonColor,
              ),
              width: double.infinity,
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.filter_alt,
                      size: 20, color: ColorConstants().grey1MBKE),
                  Text(
                    LocaleKeys.create_a_new_filter.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        fontSize: 15, color: ColorConstants().yellow2MBKE),
                  )
                ],
              ),
            ),
          ),
        ),
        body: ListView.builder(
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.fromLTRB(20, 10, 20, 10),
              decoration: BoxDecoration(
                color: ColorConstants().buttonColor,
                borderRadius: BorderRadius.circular(5),
              ),
              child: InkWell(
                onTap: () {
                  Navigator.of(context).push (
                      MaterialPageRoute(
                          builder: (context) => KQFilterScreen(
                              filterModel: null,
                              name: listFilterModels[index].name)),
                       );
                },
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Text(listFilterModels[index].name,
                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().yellow2MBKE,
                                fontSize: 16)),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 10, right: 10),
                        color: ColorConstants.grey1MBKED,
                        height: 1,
                        width: double.infinity,
                      ),
                      //Sàn
                      if (listFilterModels[index].listFloor.length != 0) ...[
                        Padding(
                          padding: const EdgeInsets.fromLTRB(10.0, 5, 10, 0),
                          child: Text(
                            LocaleKeys.floor.tr() +
                                ": " +
                                mergeString(listFilterModels[index].listFloor),
                            style: GlobalStyles.normalStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: 14),
                          ),
                        ),
                      ],
                      //Ngành
                      if (listFilterModels[index].listBranch.length != 0) ...[
                        Padding(
                          padding: const EdgeInsets.fromLTRB(10.0, 5, 10, 0),
                          child: Text(
                            LocaleKeys.branch.tr() +
                                ": " +
                                mergeString(listFilterModels[index].listBranch),
                            style: GlobalStyles.normalStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: 14),
                          ),
                        ),
                      ],
                      //Giá
                      textRangeValues(
                          listFilterModels[index].price, LocaleKeys.price.tr()),
                      //Vốn hoá
                      textRangeValues(listFilterModels[index].transactionRatio,
                          LocaleKeys.transaction_rate.tr()),
                      textRangeValues(listFilterModels[index].capitalization,
                          LocaleKeys.capitalization.tr()),
                      // textRangeValues(listFilterModels[index].PE, "P/E"),
                      // textRangeValues(
                      //     listFilterModels[index].dividendRatio, "% Thay đổi"),
                      // textRangeValues(
                      //     listFilterModels[index].volumn, LocaleKeys.volume.tr()),
                      // textRangeValues(listFilterModels[index].dividend, "Cổ tức"),
                      // textRangeValues(listFilterModels[index].ROE, "ROE"),
                      // textRangeValues(
                      //     listFilterModels[index].dividendRatio, "Tỷ lệ cổ tức"),
                      // textRangeValues(listFilterModels[index].ROA, "ROA"),
                      // textRangeValues(listFilterModels[index].EPS, "EPS"),
                      // textRangeValues(listFilterModels[index].PB, "P/B"),
                      textBool(listFilterModels[index].MACD,
                          LocaleKeys.MACD_cross.tr()),
                      textBool(listFilterModels[index].KDJ,
                          LocaleKeys.KDJ_oversold.tr()),
                      textBool(listFilterModels[index].RSI14,
                          LocaleKeys.RSI14_oversold.tr()),
                      textBool(listFilterModels[index].RSI7,
                          LocaleKeys.RSI7_oversold.tr()),
                      textBool(listFilterModels[index].M5M10,
                          LocaleKeys.ma5_line_crosses_ma10_line.tr()),
                      textBool(listFilterModels[index].RSI14,
                          LocaleKeys.three_white_soldiers.tr()),
                      SizedBox(
                        height: 15,
                      )
                    ]),
              ),
            );
          },
          itemCount: listFilterModels.length,
        ),
      ),
    );
  }

  String chaneText(RangeValues? a) {
    try {
      String change = a!.start.convertDoubleNumberZero() +
          " ~ " +
          a.end.convertDoubleNumberZero();
      return change;
    } catch (e) {
      return "";
    }
  }

  String mergeString(List<String> list) {
    try {
      String floor = "";
      for (int i = 0; i < list.length; i++) {
        if (list[i] != "All") {
          if (floor == "") {
            floor = list[i];
          } else {
            floor = floor + ", " + list[i];
          }
        }
      }
      return floor;
    } catch (e) {
      return "";
    }
  }

  Widget textRangeValues(RangeValues? rangeValues, String text) {
    if (rangeValues != null) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(10.0, 10, 5, 0),
        child: Text(
          text + ": " + chaneText(rangeValues),
          style: GlobalStyles.normalStyle
              .copyWith(color: ColorConstants().white1MBKE, fontSize: 14),
        ),
      );
    } else {
      return SizedBox();
    }
  }

  Widget textBool(bool? boolValues, String text) {
    if (boolValues != false) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(10.0, 5, 5, 0),
        child: Text(
          text + ":  " + LocaleKeys.dung.tr(),
          style: GlobalStyles.normalStyle
              .copyWith(color: ColorConstants().white1MBKE, fontSize: 14),
        ),
      );
    } else {
      return SizedBox();
    }
  }
}
