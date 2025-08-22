import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/model/sample_view.dart';
import 'package:msvn/src/screens/market/widgets/list_button.dart';
import 'package:msvn/src/screens/share_detail/widget/chart/column_line_zero_chart.dart';
import 'package:msvn/src/screens/share_detail/widget/chart/double_column_chart.dart';
import 'package:msvn/src/screens/share_detail/widget/chart/line_column_chart.dart';
import 'package:pull_down_button/pull_down_button.dart';

class FinalcialTab extends StatefulWidget {
  ScrollController scrollController;
  FinalcialTab({super.key, required this.scrollController});

  @override
  State<FinalcialTab> createState() => _FinalcialTabState();
}

class _FinalcialTabState extends State<FinalcialTab> {
  getLineColumnChartData1() {
    charLineColumnChartData1 = [];
    if (selectTop == 0) {
      for (int i = 0; i < 5; i++) {
        charLineColumnChartData1.add(
          ChartSampleData(
              x: (i + 2018).toString(),
              yIndex: Random().nextInt(50) + 50,
              yValue: Random().nextInt(100) + 50),
        );
      }
    } else {
      charLineColumnChartData1.add(
        ChartSampleData(
            x: "Q4/2021",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
      charLineColumnChartData1.add(
        ChartSampleData(
            x: "Q1/2022",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
      charLineColumnChartData1.add(
        ChartSampleData(
            x: "Q2/2022",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
      charLineColumnChartData1.add(
        ChartSampleData(
            x: "Q3/2022",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
      charLineColumnChartData1.add(
        ChartSampleData(
            x: "Q4/2022",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
    }

    setState(() {
      charLineColumnChartData1;
    });
  }

  getLineColumnChartData2() {
    charLineColumnChartData2 = [];
    if (selectTop == 0) {
      for (int i = 0; i < 5; i++) {
        charLineColumnChartData2.add(
          ChartSampleData(
              x: (i + 2018).toString(),
              yIndex: Random().nextInt(50) + 50,
              yValue: Random().nextInt(100) + 50),
        );
      }
    } else {
      charLineColumnChartData2.add(
        ChartSampleData(
            x: "Q4/2021",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
      charLineColumnChartData2.add(
        ChartSampleData(
            x: "Q1/2022",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
      charLineColumnChartData2.add(
        ChartSampleData(
            x: "Q2/2022",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
      charLineColumnChartData2.add(
        ChartSampleData(
            x: "Q3/2022",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
      charLineColumnChartData2.add(
        ChartSampleData(
            x: "Q4/2022",
            yIndex: Random().nextInt(50) + 50,
            yValue: Random().nextInt(100) + 50),
      );
    }

    setState(() {
      charLineColumnChartData2;
    });
  }

  getChartDoubleColumnData() {
    chartDoubleColumnData = [];
    if (selectTop == 0) {
      for (int i = 0; i < 6; i++) {
        chartDoubleColumnData.add(ChartSampleData(
            xValue: (i + 2018).toString(),
            yValue: Random().nextInt(200) + 150,
            yIndex: Random().nextInt(200) + 150));
      }
    } else {
      chartDoubleColumnData.add(ChartSampleData(
          xValue: "Q4/2021",
          yValue: Random().nextInt(200) + 150,
          yIndex: Random().nextInt(200) + 150));
      chartDoubleColumnData.add(ChartSampleData(
          xValue: "Q1/2022",
          yValue: Random().nextInt(200) + 150,
          yIndex: Random().nextInt(200) + 150));
      chartDoubleColumnData.add(ChartSampleData(
          xValue: "Q2/2022",
          yValue: Random().nextInt(200) + 150,
          yIndex: Random().nextInt(200) + 150));
      chartDoubleColumnData.add(ChartSampleData(
          xValue: "Q3/2022",
          yValue: Random().nextInt(200) + 150,
          yIndex: Random().nextInt(200) + 150));
      chartDoubleColumnData.add(ChartSampleData(
          xValue: "Q4/2022",
          yValue: Random().nextInt(200) + 150,
          yIndex: Random().nextInt(200) + 150));
    }

    setState(() {
      chartDoubleColumnData;
    });
  }

  getcolumnZeroDataChart() {
    columnZeroDataChart = [];
    if (selectTop == 0) {
      for (int i = 0; i < 5; i++) {
        columnZeroDataChart.add(ChartSampleData(
          x: (i + 2018).toString(),
          yIndex: double.parse(
              (Random().nextDouble() * 5 - Random().nextDouble() * 5)
                  .toStringAsFixed(2)),
          yValue: double.parse((Random().nextDouble() * 40).toStringAsFixed(2)),
        ));
      }
    } else {
      columnZeroDataChart.add(ChartSampleData(
        x: "Q4/2021",
        yIndex: double.parse(
            (Random().nextDouble() * 5 - Random().nextDouble() * 5)
                .toStringAsFixed(2)),
        yValue: double.parse((Random().nextDouble() * 40).toStringAsFixed(2)),
      ));
      columnZeroDataChart.add(ChartSampleData(
        x: "Q1/2022",
        yIndex: double.parse(
            (Random().nextDouble() * 5 - Random().nextDouble() * 5)
                .toStringAsFixed(2)),
        yValue: double.parse((Random().nextDouble() * 40).toStringAsFixed(2)),
      ));
      columnZeroDataChart.add(ChartSampleData(
        x: "Q2/2022",
        yIndex: double.parse(
            (Random().nextDouble() * 5 - Random().nextDouble() * 5)
                .toStringAsFixed(2)),
        yValue: double.parse((Random().nextDouble() * 40).toStringAsFixed(2)),
      ));
      columnZeroDataChart.add(ChartSampleData(
        x: "Q3/2022",
        yIndex: double.parse(
            (Random().nextDouble() * 5 - Random().nextDouble() * 5)
                .toStringAsFixed(2)),
        yValue: double.parse((Random().nextDouble() * 40).toStringAsFixed(2)),
      ));
      columnZeroDataChart.add(ChartSampleData(
        x: "Q4/2022",
        yIndex: double.parse(
            (Random().nextDouble() * 5 - Random().nextDouble() * 5)
                .toStringAsFixed(2)),
        yValue: double.parse((Random().nextDouble() * 40).toStringAsFixed(2)),
      ));
    }

    setState(() {
      columnZeroDataChart;
    });
  }

  List<ChartSampleData> charLineColumnChartData1 = [];
  List<ChartSampleData> charLineColumnChartData2 = [];
  List<ChartSampleData> chartDoubleColumnData = [];
  List<ChartSampleData> columnZeroDataChart = [];
  int selectTop = 0;
  @override
  void initState() {
    getLineColumnChartData1();
    getLineColumnChartData2();
    getChartDoubleColumnData();
    getcolumnZeroDataChart();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: Text(
                  LocaleKeys.view_data_by.tr(),
                  style: GlobalStyles.normalStyle.copyWith(
                      fontSize: normalSize, color: ColorConstants().grey6MBKE),
                ),
              ),
              Expanded(
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: ColorConstants().grey8MBKE,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: PullDownButton(
                    itemBuilder: (context) => [
                      // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
                      // const PullDownMenuDivider(),
                      PullDownMenuItem.selectable(
                        title: LocaleKeys.year.tr(),
                        selected: selectTop == 0 ? true : false,
                        onTap: () async {
                          selectTop = 0;
                          getLineColumnChartData1();
                          getLineColumnChartData2();
                          getChartDoubleColumnData();
                          getcolumnZeroDataChart();
                          // setState(() {
                          //   listModel = getTopModelDataGrid(
                          //       listTopIncreasesmodel, true);
                          // });
                        },
                      ),
                      PullDownMenuItem.selectable(
                        title: LocaleKeys.quarter.tr(),
                        selected: selectTop == 1 ? true : false,
                        onTap: () async {
                          selectTop = 1;
                          getLineColumnChartData1();
                          getLineColumnChartData2();
                          getChartDoubleColumnData();
                          getcolumnZeroDataChart();
                          // setState(() {
                          //   listModel = getTopModelDataGrid(
                          //       listTopIncreasesmodel, false);
                          // });
                        },
                      ),
                    ],
                    position: PullDownMenuPosition.automatic,
                    buttonBuilder: (context, showMenu) => CupertinoButton(
                        onPressed: showMenu,
                        padding: EdgeInsets.zero,
                        child: Text(
                          selectTop == 0
                              ? LocaleKeys.year.tr()
                              : LocaleKeys.quarter.tr(),
                          style: GlobalStyles.normalStyle.copyWith(
                            color: Colors.white,
                            fontSize: normalSize,
                          ),
                        )),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Row(
            children: [
              AutoSizeText(
                LocaleKeys.main_indicator.tr(),
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: bigSize),
              ),
              SizedBox(
                width: 10,
              ),
              Tooltip(
                message:
                    "Là chỉ báo đo bằng giá trị lệnh mua chủ động - giá trị lệnh bán chủ động của tất cả các mã cổ phiếu trong VN30, để từ đó xác định được dòng tiền đang mua chủ động hay bán chủ động.",
                textStyle: GlobalStyles.normalStyle
                    .copyWith(color: ColorConstants().white1MBKE),
                margin: EdgeInsets.only(
                    left: 20, right: GetSize().getWidth(context) / 4),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      color: Color.fromARGB(83, 150, 149, 149),
                      offset: Offset(2, 2),
                    )
                  ],
                  borderRadius: BorderRadius.circular(10),
                  color: ColorConstants().black6MBKE,
                ),
                // key: tooltipkey,
                triggerMode: TooltipTriggerMode.manual,
                showDuration: const Duration(seconds: 1),
                child: InkWell(
                  onTap: () {
                    // tooltipkey.currentState?.ensureTooltipVisible();
                  },
                  child: Icon(
                    Icons.error_outline,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        ListOptionButton(
          onTap: (number) {
            getLineColumnChartData1();
            // if (selectTop == 0) {
            //   setState(() {

            //   });
            // } else {
            //   setState(() {
            //     listModel =
            //         getTopModelDataGrid(listTopIncreasesmodel, false);
            //   });
            // }
          },
          listTitle: [
            LocaleKeys.toDay.tr(),
            LocaleKeys.aWeek.tr(),
            LocaleKeys.aMonth.tr()
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: LineColumnChart(
            chartData: charLineColumnChartData1,
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Row(
            children: [
              AutoSizeText(
                LocaleKeys.sales_report.tr(),
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: bigSize),
              ),
              SizedBox(
                width: 10,
              ),
              Tooltip(
                message:
                    "Là chỉ báo đo bằng giá trị lệnh mua chủ động - giá trị lệnh bán chủ động của tất cả các mã cổ phiếu trong VN30, để từ đó xác định được dòng tiền đang mua chủ động hay bán chủ động.",
                textStyle: GlobalStyles.normalStyle
                    .copyWith(color: ColorConstants().white1MBKE),
                margin: EdgeInsets.only(
                    left: 20, right: GetSize().getWidth(context) / 4),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      color: Color.fromARGB(83, 150, 149, 149),
                      offset: Offset(2, 2),
                    )
                  ],
                  borderRadius: BorderRadius.circular(10),
                  color: ColorConstants().black6MBKE,
                ),
                // key: tooltipkey,
                triggerMode: TooltipTriggerMode.manual,
                showDuration: const Duration(seconds: 1),
                child: InkWell(
                  onTap: () {
                    // tooltipkey.currentState?.ensureTooltipVisible();
                  },
                  child: Icon(
                    Icons.error_outline,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        ListOptionButton(
          onTap: (number) {
            getLineColumnChartData2();
            // if (selectTop == 0) {
            //   setState(() {

            //   });
            // } else {
            //   setState(() {
            //     listModel =
            //         getTopModelDataGrid(listTopIncreasesmodel, false);
            //   });
            // }
          },
          listTitle: [
            LocaleKeys.profit.tr(),
            LocaleKeys.total_revenue.tr(),
            LocaleKeys.business_profit.tr()
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: LineColumnChart(
            chartData: charLineColumnChartData2,
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AutoSizeText(
                LocaleKeys.accounting_balance_sheet.tr(),
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: bigSize),
              ),
              SizedBox(
                width: 10,
              ),
              DoubleColumnChart(
                chartData: chartDoubleColumnData,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Row(
            children: [
              AutoSizeText(
                LocaleKeys.cash_flow.tr(),
                style: GlobalStyles.boldStyle.copyWith(
                    color: ColorConstants().white1MBKE, fontSize: bigSize),
              ),
              SizedBox(
                width: 10,
              ),
              Tooltip(
                message:
                    "Là chỉ báo đo bằng giá trị lệnh mua chủ động - giá trị lệnh bán chủ động của tất cả các mã cổ phiếu trong VN30, để từ đó xác định được dòng tiền đang mua chủ động hay bán chủ động.",
                textStyle: GlobalStyles.normalStyle
                    .copyWith(color: ColorConstants().white1MBKE),
                margin: EdgeInsets.only(
                    left: 20, right: GetSize().getWidth(context) / 4),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4,
                      color: Color.fromARGB(83, 150, 149, 149),
                      offset: Offset(2, 2),
                    )
                  ],
                  borderRadius: BorderRadius.circular(10),
                  color: ColorConstants().black6MBKE,
                ),
                // key: tooltipkey,
                triggerMode: TooltipTriggerMode.manual,
                showDuration: const Duration(seconds: 1),
                child: InkWell(
                  onTap: () {
                    // tooltipkey.currentState?.ensureTooltipVisible();
                  },
                  child: Icon(
                    Icons.error_outline,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        ListOptionButton(
          onTap: (number) {
            getcolumnZeroDataChart();
            // if (selectTop == 0) {
            //   setState(() {

            //   });
            // } else {
            //   setState(() {
            //     listModel =
            //         getTopModelDataGrid(listTopIncreasesmodel, false);
            //   });
            // }
          },
          listTitle: [
            LocaleKeys.business.tr(),
            LocaleKeys.invest.tr(),
            LocaleKeys.finance.tr()
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20),
          child: ColumnLineZeroChart(
            chartSampleData: columnZeroDataChart,
          ),
        ),
        SizedBox(
          height: 100,
        ),
      ],
    );
  }
}
