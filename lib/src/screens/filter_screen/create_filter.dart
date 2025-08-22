import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/filter_screen/KQ_filtter_csreen.dart';
import 'package:msvn/src/screens/filter_screen/filter_screen.dart';
import 'package:msvn/src/screens/filter_screen/model/filter_model.dart';
import 'package:msvn/src/screens/filter_screen/model/indicatior_model.dart';
import 'package:msvn/src/screens/filter_screen/widget/listbutton.dart';
import 'package:msvn/src/screens/filter_screen/widget/setName.dart';
import 'package:msvn/src/screens/market/widgets/datagird/datagird_demo.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';

class CreateFilterScreen extends StatefulWidget {
  Function() onTap;
  CreateFilterScreen({super.key, required this.onTap});

  @override
  State<CreateFilterScreen> createState() => _CreateFilterScreenState();
}

class _CreateFilterScreenState extends State<CreateFilterScreen> {
  List<String> listStringFloor = [];
  List<String> listStringBranch = [];
  RangeValues? rangeValuesPrice = null;
  RangeValues? rangeValuesDividend = null;
  RangeValues? rangeValuesTrainRaito = null;
  bool RSI7 = false;
  bool BCLT = false;
  bool RSI14 = false;
  bool MACD = false;
  bool MA5 = false;
  bool KDJ = false;
  List<String> tachList(List<IndicatiorModel> listDemo) {
    List<String> list = [];
    for (int i = 0; i < listDemo.length; i++) {
      list.add(listDemo[i].text);
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ColorConstants().buttonColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            size: 20,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          LocaleKeys.Filter.tr(),
          style: GlobalStyles.boldStyle
              .copyWith(color: ColorConstants().white1MBKE),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Center(
              child: InkWell(
                onTap: () {
                  if (checkListALL()) {
                    showDialog<void>(
                        context: context,
                        useSafeArea: false,
                        // barrierDismissible: false, // user must tap button!
                        builder: (BuildContext context) {
                          return SetNameFilter(
                            ontap: (name) {
                              List<FilterModel> ssss = listFilterModels;

                              ssss.add(FilterModel(
                                  name: name,
                                  listFloor: listStringFloor,
                                  listBranch: listStringBranch,
                                  price: rangeValuesPrice,
                                  transactionRatio: rangeValuesTrainRaito,
                                  capitalization: rangeValuesTrainRaito,
                                  PE: rangeValuesTrainRaito,
                                  changeRatio: rangeValuesTrainRaito,
                                  volumn: rangeValuesTrainRaito,
                                  dividend: rangeValuesTrainRaito,
                                  ROE: rangeValuesTrainRaito,
                                  dividendRatio: rangeValuesTrainRaito,
                                  ROA: rangeValuesTrainRaito,
                                  EPS: rangeValuesTrainRaito,
                                  PB: rangeValuesTrainRaito,
                                  RSI7: RSI7,
                                  three_white_soldiers: false,
                                  RSI14: RSI14,
                                  MACD: MACD,
                                  M5M10: MA5,
                                  KDJ: KDJ));

                              setState(() {
                                listFilterModels = ssss;
                              });
                              setDefautListAL();
                              Navigator.of(context).pushAndRemoveUntil(
                                  MaterialPageRoute(
                                      builder: (context) => FilterScreen()),
                                  (route) => false);
                            },
                          );
                        });
                  } else {
                    showErrorDialog(
                        context, "Hãy chọn 1 mục vào bộ lọc để lưu lại", () {
                      Navigator.pop(context);
                    });
                  }
                },
                child: Text(
                  LocaleKeys.save.tr(),
                  style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().yellow1MBKE,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(20, 25.0, 20, 10),
        margin: EdgeInsets.only(bottom: 15),
        child: InkWell(
          borderRadius: BorderRadius.circular(5),
          onTap: () {
            FilterModel? _filterModel = null;
            if (checkListALL()) {
              _filterModel = (FilterModel(
                  name: "",
                  listFloor: listStringFloor,
                  listBranch: listStringBranch,
                  price: rangeValuesPrice,
                  transactionRatio: rangeValuesTrainRaito,
                  capitalization: rangeValuesTrainRaito,
                  PE: rangeValuesTrainRaito,
                  changeRatio: rangeValuesTrainRaito,
                  volumn: rangeValuesTrainRaito,
                  dividend: rangeValuesTrainRaito,
                  ROE: rangeValuesTrainRaito,
                  dividendRatio: rangeValuesTrainRaito,
                  ROA: rangeValuesTrainRaito,
                  EPS: rangeValuesTrainRaito,
                  PB: rangeValuesTrainRaito,
                  RSI7: RSI7,
                  three_white_soldiers: false,
                  RSI14: RSI14,
                  MACD: MACD,
                  M5M10: MA5,
                  KDJ: KDJ));
              Navigator.of(context).push(
                MaterialPageRoute(
                    builder: (context) => KQFilterScreen(
                          filterModel: _filterModel!,
                          name: null,
                        )),
              );
            } else {
              showErrorDialog(context, "Hãy chọn 1 mục vào bộ lọc để lưu lại",
                  () {
                Navigator.pop(context);
              });
            }
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (context) => const FilterScreen()),
            // );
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
                // Icon(Icons.filter_alt,
                //     size: 20, color: ColorConstants().grey1MBKE),
                Text(
                  LocaleKeys.view_results.tr(),
                  style: GlobalStyles.normalStyle.copyWith(
                      fontSize: 15, color: ColorConstants().yellow2MBKE),
                )
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocaleKeys.market.tr().toUpperCase(),
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().white1MBKE, fontSize: 16),
            ),
            SizedBox(
              height: 81,
              child: Padding(
                padding: EdgeInsets.fromLTRB(0, 10, 10, 0),
                child: ListButtonFilter(
                  list: listFilterQuotes,
                  onTapList: (FilFloor, FilBranch) {
                    print("Lưu lại FilFloor:" + FilFloor.length.toString());
                    print("Lưu lại FilBranch:" + FilBranch.length.toString());
                    setState(() {
                      listStringFloor = tachList(FilFloor);
                      listStringBranch = tachList(FilBranch);
                    });
                  },
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              "QUOTES INDICATIOR",
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().white1MBKE, fontSize: 16),
            ),
            SizedBox(
              height: 81,
              child: Padding(
                padding: EdgeInsets.fromLTRB(0, 10, 10, 0),
                child: ListButtonFilter(
                  list: listFilterMarket,
                  onTapRangeValues:
                      (valuesPrice, valuesTrainRaito, valuesDividend) {
                    setState(() {
                      rangeValuesPrice = valuesPrice;
                      rangeValuesTrainRaito = valuesTrainRaito;
                      rangeValuesDividend = valuesDividend;
                    });
                  },
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              "FINANCIAL INDICATOR",
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().white1MBKE, fontSize: 16),
            ),
            SizedBox(
              height: 221,
              child: Padding(
                padding: EdgeInsets.fromLTRB(0, 10, 10, 0),
                child: ListButtonFilter(
                  list: listIndicatior,
                  onTapBool: (p0, p1, p2, p3, p4, p5) {
                    setState(() {
                      RSI7 = p0;
                      BCLT = p1;
                      RSI14 = p2;
                      MACD = p3;
                      MA5 = p4;
                      KDJ = p5;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
