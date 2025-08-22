import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/filter_screen/model/indicatior_model.dart';
import 'package:msvn/src/screens/filter_screen/widget/bottomSheets.dart';

class ListButtonFilter extends StatefulWidget {
  List<IndicatiorModel> list;
  Function(List<IndicatiorModel>, List<IndicatiorModel>)? onTapList;
  Function(RangeValues?, RangeValues?, RangeValues?)? onTapRangeValues;
  Function(
    bool,
    bool,
    bool,
    bool,
    bool,
    bool,
  )? onTapBool;
  ListButtonFilter(
      {super.key,
      required this.list,
      this.onTapList,
      this.onTapRangeValues,
      this.onTapBool});

  @override
  State<ListButtonFilter> createState() => _ListButtonFilterState();
}

class _ListButtonFilterState extends State<ListButtonFilter> {
  List<IndicatiorModel> listFilFloor = [];
  List<IndicatiorModel> listFilBranch = [];
  RangeValues? rangeValuesPrice = null;
  RangeValues? rangeValuesDividend = null;
  RangeValues? rangeValuesTrainRaito = null;
  bool RSI7 = false;
  bool BCLT = false;
  bool RSI14 = false;
  bool MACD = false;
  bool MA5 = false;
  bool KDJ = false;
  @override
  Widget build(BuildContext context) {
    if (widget.list.length == 2) {
      return GridView.builder(
        addAutomaticKeepAlives: false,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: (2 / 1),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              if (widget.list[index].select == true) {
                if (widget.list[index].text == LocaleKeys.floor.tr()) {
                  setState(() {
                    listFilFloor = [];
                  });
                  for (int i = 0; i < listFloor.length; i++) {
                    listFloor[i].select = false;
                  }
                } else if (widget.list[index].text == LocaleKeys.branch.tr()) {
                  setState(() {
                    listFilBranch = [];
                  });
                  for (int i = 0; i < listBranch.length; i++) {
                    setState(() {
                      listBranch[i].select = false;
                    });
                  }
                }
                setState(() {
                  widget.list[index].select = false;
                });
                widget.onTapList!(listFilFloor, listFilBranch);
              } else {
                showModalBottomSheet<void>(
                  context: context,
                  isDismissible: false,
                  builder: (context) {
                    return BottomSheetContent(
                      onTap: ((list, rangeValues) {
                        if (widget.onTapList != null) {
                          if (widget.list[index].text ==
                              LocaleKeys.floor.tr()) {
                            if (list!.length > 0) {
                              setState(() {
                                widget.list[index].select = true;
                                listFilFloor = list;
                              });
                            } else {
                              setState(() {
                                widget.list[index].select = false;
                                listFilFloor = list;
                              });
                            }
                          } else if (widget.list[index].text ==
                              LocaleKeys.branch.tr()) {
                            if (list!.length > 0) {
                              setState(() {
                                widget.list[index].select = true;
                                listFilBranch = list;
                              });
                            } else {
                              setState(() {
                                widget.list[index].select = false;
                                listFilBranch = list;
                              });
                            }
                          }
                          widget.onTapList!(listFilFloor, listFilBranch);
                          widget.list[index].select =
                              !widget.list[index].select;
                        }
                        widget.list[index].select = !widget.list[index].select;

                        Navigator.pop(context);
                      }),
                      title: widget.list[index].text,
                      list: widget.list[index].text == LocaleKeys.floor.tr()
                          ? listFloor
                          : widget.list[index].text == LocaleKeys.branch.tr()
                              ? listBranch
                              : [],
                      index: widget.list.length == 3 ? 1 : 0,
                    );
                  },
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: ColorConstants().buttonColor,
                border: widget.list[index].select
                    ? Border.all(
                        color: ColorConstants().yellow1MBKE,
                      )
                    : null,
                shape: BoxShape.rectangle,
              ),
              child: Center(
                child: widget.list[index].text == LocaleKeys.floor.tr()
                    ? Text(
                        widget.list[index].text +
                            (listFilFloor.length != 0
                                ? " (" + listFilFloor.length.toString() + ")"
                                : ""),
                        style: GlobalStyles.normalStyle.copyWith(
                            fontSize: 14,
                            color: widget.list[index].select
                                ? ColorConstants().yellow1MBKE
                                : ColorConstants().white1MBKE),
                      )
                    : Text(
                        widget.list[index].text +
                            (listFilBranch.length != 0
                                ? " (" + listFilBranch.length.toString() + ")"
                                : ""),
                        style: GlobalStyles.normalStyle.copyWith(
                            fontSize: 14,
                            color: widget.list[index].select
                                ? ColorConstants().yellow1MBKE
                                : ColorConstants().white1MBKE),
                      ),
              ),
            ),
          );
        },
        itemCount: widget.list.length,
      );
    }
    if (widget.list.length == 3) {
      return GridView.builder(
        addAutomaticKeepAlives: false,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: (2 / 1),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              if (widget.list.length == 3) {
                if (widget.list[index].select == true) {
                  if (widget.list[index].text == LocaleKeys.price.tr()) {
                    setState(() {
                      rangeValuesPrice = null;
                    });
                    widget.onTapRangeValues!(rangeValuesPrice,
                        rangeValuesTrainRaito, rangeValuesDividend);
                  } else if (widget.list[index].text ==
                      "% " + LocaleKeys.statments.tr()) {
                    setState(() {
                      rangeValuesTrainRaito = null;
                    });
                    widget.onTapRangeValues!(rangeValuesPrice,
                        rangeValuesTrainRaito, rangeValuesDividend);
                  } else {
                    setState(() {
                      rangeValuesDividend = null;
                    });
                  }
                  widget.onTapRangeValues!(rangeValuesPrice,
                      rangeValuesTrainRaito, rangeValuesDividend);
                  setState(() {
                    widget.list[index].select = false;
                  });
                } else {
                  showModalBottomSheet<void>(
                    context: context,
                    isDismissible: false,
                    builder: (context) {
                      return BottomSheetContent(
                        onTap: ((list, rangeValues) {
                          if (widget.list[index].text ==
                              LocaleKeys.price.tr()) {
                            setState(() {
                              rangeValuesPrice = rangeValues;
                            });
                          } else if (widget.list[index].text ==
                              "% " + LocaleKeys.statments.tr()) {
                            setState(() {
                              rangeValuesTrainRaito = rangeValues;
                            });
                          } else {
                            setState(() {
                              rangeValuesDividend = rangeValues;
                            });
                          }
                          widget.onTapRangeValues!(rangeValuesPrice,
                              rangeValuesTrainRaito, rangeValuesDividend);
                          widget.list[index].select =
                              !widget.list[index].select;
                          Navigator.pop(context);
                        }),
                        title: widget.list[index].text,
                        list: widget.list[index].text == LocaleKeys.floor.tr()
                            ? listFloor
                            : widget.list[index].text == LocaleKeys.branch.tr()
                                ? listBranch
                                : [],
                        index: widget.list.length == 3 ? 1 : 0,
                      );
                    },
                  );
                }
              } else {
                setState(() {
                  widget.list[index].select = !widget.list[index].select;
                });
              }
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: ColorConstants().buttonColor,
                border: widget.list[index].select
                    ? Border.all(
                        color: ColorConstants().yellow1MBKE,
                      )
                    : null,
                shape: BoxShape.rectangle,
              ),
              child: Center(
                child: widget.list[index].text == LocaleKeys.floor.tr()
                    ? Text(
                        widget.list[index].text +
                            (listFilFloor.length != 0
                                ? " (" + listFilFloor.length.toString() + ")"
                                : ""),
                        style: GlobalStyles.normalStyle.copyWith(
                            fontSize: 14,
                            color: widget.list[index].select
                                ? ColorConstants().yellow1MBKE
                                : ColorConstants().white1MBKE),
                      )
                    : Text(
                        widget.list[index].text +
                            (listFilBranch.length != 0
                                ? " (" + listFilBranch.length.toString() + ")"
                                : ""),
                        style: GlobalStyles.normalStyle.copyWith(
                            fontSize: 14,
                            color: widget.list[index].select
                                ? ColorConstants().yellow1MBKE
                                : ColorConstants().white1MBKE),
                      ),
              ),
            ),
          );
        },
        itemCount: widget.list.length,
      );
    }
    return GridView.builder(
      addAutomaticKeepAlives: false,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: (2 / 1),
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            switch (index) {
              case 0:
                setState(() {
                  RSI7 = !RSI7;
                });
                break;
              case 1:
                setState(() {
                  BCLT = !BCLT;
                });
                break;
              case 2:
                setState(() {
                  RSI14 = !RSI14;
                });
                break;
              case 3:
                setState(() {
                  MACD = !MACD;
                });
                break;
              case 4:
                setState(() {
                  MA5 = !MA5;
                });
                break;
              case 5:
                setState(() {
                  KDJ = !KDJ;
                });
                break;

              default:
            }
            widget.onTapBool!(RSI7, BCLT, RSI14, MACD, MA5, KDJ);
            setState(() {
              widget.list[index].select = !widget.list[index].select;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: ColorConstants().buttonColor,
              border: widget.list[index].select
                  ? Border.all(
                      color: ColorConstants().yellow1MBKE,
                    )
                  : null,
              shape: BoxShape.rectangle,
            ),
            child: Center(
              child: Text(
                widget.list[index].text,
                textAlign: TextAlign.center,
                style: GlobalStyles.normalStyle.copyWith(
                    fontSize: 14,
                    color: widget.list[index].select
                        ? ColorConstants().yellow1MBKE
                        : ColorConstants().white1MBKE),
              ),
            ),
          ),
        );
      },
      itemCount: widget.list.length,
    );

    // return ListView.builder(
    //   scrollDirection: Axis.horizontal,
    //   itemBuilder: (context, index) {
    //     return Container(
    //       margin: index == 0 ? null : EdgeInsets.only(left: 5),
    //       width: (GetSize().getWidth(context) - 55) / 3,
    //       height: 50,
    //       decoration: BoxDecoration(
    //         borderRadius: BorderRadius.circular(5),
    //         color: ColorConstants().buttonColor,
    //         shape: BoxShape.rectangle,
    //       ),
    //     );
    //   },
    //   itemCount: widget.list.length,
    // );
  }
}
