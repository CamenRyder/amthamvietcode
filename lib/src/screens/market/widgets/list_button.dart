import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class ListOptionButton extends StatefulWidget {
  List<String> listTitle;
  Function(int) onTap;
  ListOptionButton({super.key, required this.listTitle, required this.onTap});

  @override
  State<ListOptionButton> createState() => _ListOptionButtonState();
}

class _ListOptionButtonState extends State<ListOptionButton> {
  int indexSelect = 0;
  @override
  Widget build(BuildContext context) {
    if (widget.listTitle.length == 3) {
      return Container(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
            child: InkWell(
              onTap: () {
                setState(() {
                  widget.onTap(0);
                  indexSelect = 0;
                });
              },
              child: Container(
                constraints: BoxConstraints(
                  minWidth: GetSize().getWidth(context) / 6,
                ),
                padding: EdgeInsets.fromLTRB(5, 10, 5, 10),
                margin: 0 == 0
                    ? null
                    : EdgeInsets.only(
                        left: (GetSize().getWidth(context) / 6) / 5),
                child: Center(
                  child: AutoSizeText(
                    widget.listTitle[0],
                    maxFontSize: 16,
                    minFontSize: 12,
                    style: GlobalStyles.normalStyle.copyWith(
                        color: indexSelect == 0
                            ? ColorConstants().yellow2MBKE
                            : Colors.white),
                  ),
                ),
                decoration: BoxDecoration(
                  color:
                      indexSelect == 0 ? Color(0xFF191500) : Color(0xFF232A35),
                  border: indexSelect == 0
                      ? Border.all(
                          color: ColorConstants().yellow2MBKE, width: 1)
                      : null,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () {
                setState(() {
                  widget.onTap(1);
                  indexSelect = 1;
                });
              },
              child: Container(
                constraints: BoxConstraints(
                  minWidth: GetSize().getWidth(context) / 6,
                ),
                padding: EdgeInsets.fromLTRB(5, 10, 5, 10),
                margin: EdgeInsets.only(
                    left: (GetSize().getWidth(context) / 6) / 5),
                child: Center(
                  child: AutoSizeText(
                    widget.listTitle[1],
                    maxFontSize: 16,
                    minFontSize: 12,
                    style: GlobalStyles.normalStyle.copyWith(
                        color: indexSelect == 1
                            ? ColorConstants().yellow2MBKE
                            : Colors.white),
                  ),
                ),
                decoration: BoxDecoration(
                  color:
                      indexSelect == 1 ? Color(0xFF191500) : Color(0xFF232A35),
                  border: indexSelect == 1
                      ? Border.all(
                          color: ColorConstants().yellow2MBKE, width: 1)
                      : null,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () {
                setState(() {
                  widget.onTap(2);
                  indexSelect = 2;
                });
              },
              child: Container(
                constraints: BoxConstraints(
                  minWidth: GetSize().getWidth(context) / 6,
                ),
                padding: EdgeInsets.fromLTRB(5, 10, 5, 10),
                margin: EdgeInsets.only(
                  left: (GetSize().getWidth(context) / 6) / 5,
                ),
                child: Center(
                  child: AutoSizeText(
                    widget.listTitle[2],
                    maxFontSize: 16,
                    minFontSize: 12,
                    style: GlobalStyles.normalStyle.copyWith(
                        color: indexSelect == 2
                            ? ColorConstants().yellow2MBKE
                            : Colors.white),
                  ),
                ),
                decoration: BoxDecoration(
                  color:
                      indexSelect == 2 ? Color(0xFF191500) : Color(0xFF232A35),
                  border: indexSelect == 2
                      ? Border.all(
                          color: ColorConstants().yellow2MBKE, width: 1)
                      : null,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ]),
      );
    } else if (widget.listTitle.length == 6) {
      return Container(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.start, children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      widget.onTap(0);
                      indexSelect = 0;
                    });
                  },
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: GetSize().getWidth(context) / 6,
                    ),
                    padding: EdgeInsets.fromLTRB(5, 10, 5, 10),
                    // margin: EdgeInsets.only(
                    //     left: (GetSize().getWidth(context) / 6) / 5),
                    child: Center(
                      child: AutoSizeText(
                        widget.listTitle[0],
                        maxFontSize: 16,
                        minFontSize: 12,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: indexSelect == 0
                                ? ColorConstants().yellow2MBKE
                                : Colors.white),
                      ),
                    ),
                    decoration: BoxDecoration(
                      color: indexSelect == 0
                          ? Color(0xFF191500)
                          : Color(0xFF232A35),
                      border: indexSelect == 0
                          ? Border.all(
                              color: ColorConstants().yellow2MBKE, width: 1)
                          : null,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      widget.onTap(1);
                      indexSelect = 1;
                    });
                  },
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: GetSize().getWidth(context) / 6,
                    ),
                    padding: EdgeInsets.fromLTRB(5, 10, 5, 10),
                    margin: EdgeInsets.only(
                        left: (GetSize().getWidth(context) / 6) / 5),
                    child: Center(
                      child: AutoSizeText(
                        widget.listTitle[1],
                        maxFontSize: 16,
                        minFontSize: 12,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: indexSelect == 1
                                ? ColorConstants().yellow2MBKE
                                : Colors.white),
                      ),
                    ),
                    decoration: BoxDecoration(
                      color: indexSelect == 1
                          ? Color(0xFF191500)
                          : Color(0xFF232A35),
                      border: indexSelect == 1
                          ? Border.all(
                              color: ColorConstants().yellow2MBKE, width: 1)
                          : null,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      widget.onTap(2);
                      indexSelect = 2;
                    });
                  },
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: GetSize().getWidth(context) / 6,
                    ),
                    padding: EdgeInsets.fromLTRB(5, 10, 5, 10),
                    margin: EdgeInsets.only(
                        left: (GetSize().getWidth(context) / 6) / 5),
                    child: Center(
                      child: AutoSizeText(
                        widget.listTitle[2],
                        maxFontSize: 16,
                        minFontSize: 12,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: indexSelect == 2
                                ? ColorConstants().yellow2MBKE
                                : Colors.white),
                      ),
                    ),
                    decoration: BoxDecoration(
                      color: indexSelect == 2
                          ? Color(0xFF191500)
                          : Color(0xFF232A35),
                      border: indexSelect == 2
                          ? Border.all(
                              color: ColorConstants().yellow2MBKE, width: 1)
                          : null,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
            ]),
            SizedBox(
              height: ((GetSize().getWidth(context) / 6) / 5),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.start, children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      widget.onTap(3);
                      indexSelect = 3;
                    });
                  },
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: GetSize().getWidth(context) / 6,
                    ),
                    padding: EdgeInsets.fromLTRB(5, 10, 5, 10),
                    // margin: EdgeInsets.only(
                    //     left: (GetSize().getWidth(context) / 6) / 5),
                    child: Center(
                      child: AutoSizeText(
                        widget.listTitle[3],
                        maxFontSize: 16,
                        minFontSize: 12,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: indexSelect == 3
                                ? ColorConstants().yellow2MBKE
                                : Colors.white),
                      ),
                    ),
                    decoration: BoxDecoration(
                      color: indexSelect == 3
                          ? Color(0xFF191500)
                          : Color(0xFF232A35),
                      border: indexSelect == 3
                          ? Border.all(
                              color: ColorConstants().yellow2MBKE, width: 1)
                          : null,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      widget.onTap(4);
                      indexSelect = 4;
                    });
                  },
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: GetSize().getWidth(context) / 6,
                    ),
                    padding: EdgeInsets.fromLTRB(5, 10, 5, 10),
                    margin: EdgeInsets.only(
                        left: (GetSize().getWidth(context) / 6) / 5),
                    child: Center(
                      child: AutoSizeText(
                        widget.listTitle[4],
                        maxFontSize: 16,
                        minFontSize: 12,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: indexSelect == 4
                                ? ColorConstants().yellow2MBKE
                                : Colors.white),
                      ),
                    ),
                    decoration: BoxDecoration(
                      color: indexSelect == 4
                          ? Color(0xFF191500)
                          : Color(0xFF232A35),
                      border: indexSelect == 4
                          ? Border.all(
                              color: ColorConstants().yellow2MBKE, width: 1)
                          : null,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      widget.onTap(5);
                      indexSelect = 5;
                    });
                  },
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: GetSize().getWidth(context) / 6,
                    ),
                    padding: EdgeInsets.fromLTRB(5, 10, 5, 10),
                    margin: EdgeInsets.only(
                        left: (GetSize().getWidth(context) / 6) / 5),
                    child: Center(
                      child: AutoSizeText(
                        widget.listTitle[5],
                        maxFontSize: 16,
                        minFontSize: 12,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: indexSelect == 5
                                ? ColorConstants().yellow2MBKE
                                : Colors.white),
                      ),
                    ),
                    decoration: BoxDecoration(
                      color: indexSelect == 5
                          ? Color(0xFF191500)
                          : Color(0xFF232A35),
                      border: indexSelect == 5
                          ? Border.all(
                              color: ColorConstants().yellow2MBKE, width: 1)
                          : null,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
            ]),
          ],
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Container(
          constraints: BoxConstraints(
            minHeight: 30,
            maxHeight: 40,
          ),
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (contex, index) {
              return InkWell(
                onTap: () {
                  setState(() {
                    widget.onTap(index);
                    indexSelect = index;
                  });
                },
                child: Container(
                  constraints: BoxConstraints(
                    minWidth: GetSize().getWidth(context) / 6,
                  ),
                  padding: indexSelect == index
                      ? EdgeInsets.fromLTRB(5, 5, 5, 5)
                      : EdgeInsets.fromLTRB(5, 10, 5, 10),
                  margin: index == 0 ? null : EdgeInsets.only(left: 10),
                  child: Center(
                    child: AutoSizeText(
                      widget.listTitle[index],
                      maxFontSize: 16,
                      minFontSize: 12,
                      style: GlobalStyles.normalStyle.copyWith(
                          color: indexSelect == index
                              ? ColorConstants().yellow2MBKE
                              : Colors.white),
                    ),
                  ),
                  decoration: BoxDecoration(
                    color: indexSelect == index
                        ? Color(0xFF191500)
                        : Color(0xFF232A35),
                    border: indexSelect == index
                        ? Border.all(
                            color: ColorConstants().yellow2MBKE, width: 1)
                        : null,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              );
            },
            itemCount: widget.listTitle.length,
          ),
        ),
      );
    }
  }
}
