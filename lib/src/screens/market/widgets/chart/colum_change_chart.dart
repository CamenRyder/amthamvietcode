import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/market/model/advances_model.dart';
import 'package:msvn/src/screens/market/widgets/chart/column_chart.dart';
import 'package:msvn/src/screens/market/widgets/datagird/datagird_demo.dart';
import 'package:msvn/src/screens/market/widgets/list_button.dart';
import 'package:msvn/src/widgets/data_grid_row/data_grid_row_stock.dart';
import 'package:pull_down_button/pull_down_button.dart';

List<String> listBranch = [
  "Công nghệ thông tin",
  "Dầu khí",
  "Thiết bị và Dịch vụ Y tế",
  "Dược phẩm",
  "Bán lẻ",
  "Tài nguyên Cơ bản",
  "Truyền thông"
];

List<String> listOrganization = [
  "Công nghệ thông tin",
  "Dầu khí",
  "Thiết bị và Dịch vụ Y tế",
  "Dược phẩm",
  "Bán lẻ",
  "Tài nguyên Cơ bản",
  "Truyền thông"
];
List<String> listSympo = [
  "Công nghệ thông tin",
  "Dầu khí",
  "Thiết bị và Dịch vụ Y tế",
  "Dược phẩm",
  "Bán lẻ",
  "Tài nguyên Cơ bản",
  "Truyền thông"
];

class ColumnChangeChart extends StatefulWidget {
  ColumnChangeChart({
    super.key,
  });

  @override
  State<ColumnChangeChart> createState() => _ColumnChangeChartState();
}

class _ColumnChangeChartState extends State<ColumnChangeChart> {
  List<AdvancesModel> listAdvancesModels = listAdvancesModel;
  int selectTop = 0;
  int selectColum = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListOptionButton(
          onTap: (number) {
            setState(() {
              selectColum = number;
            });
            print(selectColum);
          },
          listTitle: [
            LocaleKeys.overview.tr(),
            LocaleKeys.recommendations.tr(),
            LocaleKeys.idustry.tr(),
            "ETF",
            // "CW"
          ],
        ),
        SizedBox(
          height: 20,
        ),
        if (selectColum == 0) ...[
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Row(
              children: [
                AutoSizeText(
                  LocaleKeys.Advances_Declines.tr(),
                  maxFontSize: 24,
                  minFontSize: 20,
                  style: GlobalStyles.boldStyle
                      .copyWith(color: ColorConstants().white1MBKE),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Row(
              children: [
                AutoSizeText(
                    "${LocaleKeys.total.tr()}: " +
                        sumVolum(listAdvancesModels).convertNumber(),
                    maxFontSize: 14,
                    minFontSize: 12,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().grey1MBKE)),
                InkWell(
                  onTap: () {
                    int listAdvances = Random().nextInt(4);
                    setState(() {
                      switch (listAdvances) {
                        case 0:
                          listAdvancesModels = listAdvancesModel1;
                          break;
                        case 1:
                          listAdvancesModels = listAdvancesModel2;
                          break;
                        case 2:
                          listAdvancesModels = listAdvancesModel3;
                          break;
                        case 3:
                          listAdvancesModels = listAdvancesModel4;
                          break;
                        case 4:
                          listAdvancesModels = listAdvancesModel5;
                          break;
                        default:
                          listAdvancesModels = listAdvancesModel;
                      }
                    });
                  },
                  child: Icon(
                    Icons.refresh,
                    color: Colors.white,
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(5, 0, 5, 0),
            child: Container(
                constraints: BoxConstraints(
                  minHeight: GetSize().getHeight(context) / 6,
                  maxHeight: GetSize().getHeight(context) / 4,
                ),
                child: ColumnAxisCrossingBaseValue(
                  listAdvances: listAdvancesModels,
                )),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 10, left: 20, right: 20),
            // width: GetSize().getWidth(context) / 2 - 40,
            height: 5,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 5,
                    width: (GetSize().getWidth(context) - 40) / 3,
                    color: Colors.red,
                  ),
                  Container(
                    height: 5,
                    width: (GetSize().getWidth(context) - 40) / 3,
                    color: Colors.yellow,
                  ),
                  Container(
                    height: 5,
                    width: (GetSize().getWidth(context) - 40) / 3,
                    color: Colors.green,
                  ),
                ]),
          ),
          Container(
            margin: EdgeInsets.only(bottom: 10, left: 20, right: 20),
            // width: GetSize().getWidth(context) / 2 - 40,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AutoSizeText(
                    '${LocaleKeys.decrase.tr()}: ' +
                        reduce(listAdvancesModels).convertNumber(),
                    maxFontSize: 14,
                    minFontSize: 12,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().red1MBKE),
                  ),
                  AutoSizeText(
                    '${LocaleKeys.incrase.tr()}: ' +
                        increase(listAdvancesModels).convertNumber(),
                    maxFontSize: 14,
                    minFontSize: 12,
                    style: GlobalStyles.boldStyle
                        .copyWith(color: ColorConstants().green1MBKE),
                  )
                ]),
          ),
        ] else if (selectColum == 1) ...[
          DataGridDemo()
        ] else if (selectColum == 2) ...[
          Container(
            margin: EdgeInsets.only(left: 20, right: 20),
            height: 40,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                color: ColorConstants().grey6MBKE,
              ),
            ),
            child: PullDownButton(
              itemBuilder: (context) => [
                // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
                // const PullDownMenuDivider(),
                PullDownMenuItem.selectable(
                  title: listBranch[0],
                  selected: selectTop == 0 ? true : false,
                  onTap: () async {
                    selectTop = 0;
                    setState(() {
                      // listModel =
                      //     getTopModelDataGrid(listTopIncreasesmodel, true);
                    });
                  },
                ),
                PullDownMenuItem.selectable(
                  title: listBranch[1],
                  selected: selectTop == 1 ? true : false,
                  onTap: () async {
                    selectTop = 1;
                    setState(() {
                      // listModel =
                      //     getTopModelDataGrid(listTopIncreasesmodel, false);
                    });
                  },
                ),
                PullDownMenuItem.selectable(
                  title: listBranch[2],
                  selected: selectTop == 2 ? true : false,
                  onTap: () async {
                    selectTop = 2;
                    setState(() {
                      // listModel =
                      //     getTopModelDataGrid(listTopIncreasesmodel, false);
                    });
                  },
                ),
                PullDownMenuItem.selectable(
                  title: listBranch[3],
                  selected: selectTop == 3 ? true : false,
                  onTap: () async {
                    selectTop = 3;
                    setState(() {
                      // listModel =
                      //     getTopModelDataGrid(listTopIncreasesmodel, false);
                    });
                  },
                ),
                PullDownMenuItem.selectable(
                  title: listBranch[4],
                  selected: selectTop == 4 ? true : false,
                  onTap: () async {
                    selectTop = 4;
                    setState(() {
                      // listModel =
                      //     getTopModelDataGrid(listTopIncreasesmodel, false);
                    });
                  },
                ),
                PullDownMenuItem.selectable(
                  title: listBranch[5],
                  selected: selectTop == 5 ? true : false,
                  onTap: () async {
                    selectTop = 5;
                    setState(() {
                      // listModel =
                      //     getTopModelDataGrid(listTopIncreasesmodel, false);
                    });
                  },
                ),
                PullDownMenuItem.selectable(
                  title: listBranch[6],
                  selected: selectTop == 6 ? true : false,
                  onTap: () async {
                    selectTop = 6;
                    setState(() {
                      // listModel =
                      //     getTopModelDataGrid(listTopIncreasesmodel, false);
                    });
                  },
                ),
              ],
              position: PullDownMenuPosition.automatic,
              buttonBuilder: (context, showMenu) => CupertinoButton(
                  onPressed: showMenu,
                  padding: EdgeInsets.zero,
                  child: Text(
                    listBranch[selectTop],
                    style:
                        GlobalStyles.normalStyle.copyWith(color: Colors.white),
                  )),
            ),
          ),
          DataGridDemo()
        ] else if (selectColum == 3) ...[
          DataGridDemo()
        ]
        // else if (selectColum == 4) ...[
        //   Row(
        //     children: [
        //       Expanded(
        //         child: Container(
        //           margin: EdgeInsets.only(left: 20, right: 20),
        //           height: 40,
        //           width: double.infinity,
        //           decoration: BoxDecoration(
        //             borderRadius: BorderRadius.circular(5),
        //             border: Border.all(
        //               color: ColorConstants().grey6MBKE,
        //             ),
        //           ),
        //           child: PullDownButton(
        //             widthConfiguration:
        //                 PullDownMenuWidthConfiguration(double.infinity),
        //             itemBuilder: (context) => [
        //               // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
        //               // const PullDownMenuDivider(),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[0],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 0 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 0;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, true);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[1],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 1 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 1;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[2],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 2 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 2;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[3],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 3 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 3;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[4],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 4 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 4;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[5],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 5 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 5;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[6],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 6 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 6;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //             ],
        //             position: PullDownMenuPosition.under,
        //             buttonBuilder: (context, showMenu) => CupertinoButton(
        //                 onPressed: showMenu,
        //                 padding: EdgeInsets.zero,
        //                 child: Text(
        //                   listBranch[selectTop],
        //                   style: GlobalStyles.normalStyle
        //                       .copyWith(color: Colors.white),
        //                 )),
        //           ),
        //         ),
        //       ),
        //       Expanded(
        //         child: Container(
        //           margin: EdgeInsets.only(left: 20, right: 20),
        //           height: 40,
        //           width: double.infinity,
        //           decoration: BoxDecoration(
        //             borderRadius: BorderRadius.circular(5),
        //             border: Border.all(
        //               color: ColorConstants().grey6MBKE,
        //             ),
        //           ),
        //           child: PullDownButton(
        //             // widthConfiguration:
        //             //     PullDownMenuWidthConfiguration(double.infinity),
        //             itemBuilder: (context) => [
        //               // PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
        //               // const PullDownMenuDivider(),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[0],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 0 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 0;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, true);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[1],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 1 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 1;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[2],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 2 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 2;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[3],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 3 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 3;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[4],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 4 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 4;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[5],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 5 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 5;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //               SelectablePullDownMenuItem(
        //                 title: listBranch[6],
        //                 textStyle:
        //                     GlobalStyles.normalStyle.copyWith(fontSize: 16),
        //                 selected: selectTop == 6 ? true : false,
        //                 onTap: () async {
        //                   selectTop = 6;
        //                   setState(() {
        //                     // listModel =
        //                     //     getTopModelDataGrid(listTopIncreasesmodel, false);
        //                   });
        //                 },
        //               ),
        //             ],
        //             position: PullDownMenuPosition.under,
        //             buttonBuilder: (context, showMenu) => CupertinoButton(
        //                 onPressed: showMenu,
        //                 padding: EdgeInsets.zero,
        //                 child: Text(
        //                   listBranch[selectTop],
        //                   style: GlobalStyles.normalStyle
        //                       .copyWith(color: Colors.white),
        //                 )),
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        //   DataGridDemo()
        // ]
      ],
    );
  }

  num sumVolum(List<AdvancesModel> list) {
    num sum = 0;
    for (int i = 0; i < list.length; i++) {
      sum = sum + list[i].volum;
    }
    return sum;
  }

  num increase(List<AdvancesModel> list) {
    return list[6].volum +
        list[7].volum +
        list[8].volum +
        list[9].volum +
        list[10].volum;
  }

  num reduce(List<AdvancesModel> list) {
    return list[0].volum +
        list[1].volum +
        list[2].volum +
        list[3].volum +
        list[4].volum;
  }
}
