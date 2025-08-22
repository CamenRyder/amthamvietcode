import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/filter_screen/model/indicatior_model.dart';
import 'package:msvn/src/screens/filter_screen/widget/textFile.dart';

class BottomSheetContent extends StatefulWidget {
  String title;
  List<IndicatiorModel> list;
  int index;
  Function(List<IndicatiorModel>?, RangeValues?) onTap;
  BottomSheetContent(
      {super.key,
      required this.title,
      required this.list,
      required this.index,
      required this.onTap});

  @override
  State<BottomSheetContent> createState() => _BottomSheetContentState();
}

class _BottomSheetContentState extends State<BottomSheetContent> {
  RangeValues _currentRangeValues = const RangeValues(0, 885);
  late TextEditingController statrController;
  late TextEditingController endController;
  @override
  void initState() {
    // TODO: implement initState
    statrController = TextEditingController(
        text: _currentRangeValues.start.convertDoubleNumber());
    endController = TextEditingController(
        text: _currentRangeValues.end.convertDoubleNumber());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    switch (widget.index) {
      case 0:
        return SizedBox(
          height: widget.list.length == 4 ? 350 : 650,
          child: Column(
            children: [
              SizedBox(
                height: 70,
                child: Row(
                  children: [
                    Expanded(
                      child: Center(
                        child: Text(
                          widget.title,
                          style: GlobalStyles.normalStyle.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "X",
                        style: GlobalStyles.normalStyle.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 18),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 0.5,
                color: ColorConstants().grey2MBKE,
              ),
              const Divider(thickness: 1),
              SizedBox(
                height: widget.list.length == 4 ? 220 : 310,
                child: ListView.builder(
                  itemCount: widget.list.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Checkbox(
                        activeColor: ColorConstants().yellow3MBKE,
                        checkColor: ColorConstants().black1MBKE,
                        value: widget.list[index].select,
                        onChanged: ((value) {
                          if (index == 0) {
                            for (int i = 0; i < widget.list.length; i++) {
                              setState(() {
                                widget.list[i].select = value!;
                              });
                            }
                          } else {
                            setState(() {
                              widget.list[index].select =
                                  !widget.list[index].select;
                            });
                          }
                        }),
                      ),
                      title: Text(
                        widget.list[index].text,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 14),
                      ),
                    );
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 15, right: 15),
                height: 40,
                child: Padding(
                  padding: const EdgeInsets.only(right: 10.0),
                  child: InkWell(
                    onTap: () {
                      List<IndicatiorModel> list = [];
                      for (int i = 0; i < widget.list.length; i++) {
                        if (widget.list[i].select == true) {
                          list.add(widget.list[i]);
                        }
                      }
                      widget.onTap(list,null);
                    },
                    child: Container(
                        decoration: BoxDecoration(
                          color: ColorConstants.yellow2MBKED,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: AutoSizeText(
                            "Áp dụng",
                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().black1MBKE,
                                fontSize: 16),
                          ),
                        )),
                  ),
                ),
              )
            ],
          ),
        );
      case 1:
        return SizedBox(
          height: 300,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: Center(
                        child: Text(
                          widget.title,
                          style: GlobalStyles.normalStyle.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "X",
                          style: GlobalStyles.normalStyle.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                              fontSize: 18),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: 10),
                height: 0.5,
                width: double.infinity,
                color: ColorConstants().grey2MBKE,
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Row(
                  children: [
                    Expanded(
                        child: TextFileFilter(controller: statrController)),
                    SizedBox(
                      width: 30,
                    ),
                    Expanded(child: TextFileFilter(controller: endController)),
                  ],
                ),
              ),
              RangeSlider(
                values: _currentRangeValues,
                min: 0,
                inactiveColor: Colors.white,
                activeColor: ColorConstants().yellow1MBKE,
                max: 885,
                labels: RangeLabels(
                  _currentRangeValues.start.round().toString(),
                  _currentRangeValues.end.round().toString(),
                ),
                onChanged: (RangeValues values) {
                  setState(() {
                    statrController.text = values.start.convertDoubleNumber();
                    endController.text = values.end.convertDoubleNumber();
                    _currentRangeValues = values;
                  });
                },
              ),
              InkWell(
                onTap: () {
                  widget.onTap(null, _currentRangeValues);
                },
                child: Container(
                    margin: EdgeInsets.only(left: 15, right: 15),
                    height: 40,
                    decoration: BoxDecoration(
                      color: ColorConstants.yellow2MBKED,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: AutoSizeText(
                        "Áp dụng",
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().black1MBKE, fontSize: 18),
                      ),
                    )),
              )
            ],
          ),
        );
      default:
        return SizedBox(
          height: widget.list.length == 4
              ? GetSize().getHeight(context) / 2.5
              : GetSize().getHeight(context) / 1.5,
          child: Column(
            children: [
              SizedBox(
                height: 70,
                child: Center(
                  child: Text(
                    widget.title,
                    style: GlobalStyles.normalStyle.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                        fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const Divider(thickness: 1),
              Expanded(
                child: ListView.builder(
                  itemCount: widget.list.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Checkbox(
                        activeColor: ColorConstants().yellow3MBKE,
                        checkColor: ColorConstants().black1MBKE,
                        value: true,
                        onChanged: ((value) {}),
                      ),
                      title: Text(
                        widget.list[index].text,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 14),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
    }
  }
}
