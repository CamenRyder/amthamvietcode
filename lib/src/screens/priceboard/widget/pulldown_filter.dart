import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';

class PullDownFilter extends StatefulWidget {
  void Function(int) onChange;
  PullDownFilter({super.key, required this.onChange});

  @override
  State<PullDownFilter> createState() => _PullDownFilterState();
}

class _PullDownFilterState extends State<PullDownFilter> {
  List<String> listFillter = [
    "Mặc định",
    "Theo KL giao dịch nhiều nhất",
    "Theo GT giao dịch lớn nhất",
    "Theo giá tăng nhiều nhất",
    "Theo (%) giá tăng nhiều nhất",
    "* Theo giá giảm nhiều nhất",
    "Theo (%) giá giảm nhiều nhất",
    "Giao dịch không đổi",
    "Top nước ngoài mua",
    "Tốp nước ngoài mua"
  ];
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return PullDownButton(
      onCanceled: () {},
      itemBuilder: (context) => [
        for (int i = 0; i < listFillter.length; i++)
          BuildPullDownMenuItem(
            showBorder: i < listFillter.length - 1 ? true : false,
            selected: index == i ? true : false,
            onTap: () async {
              setState(() {
                index = i;
              });
              widget.onChange(i);
            },
            title: listFillter[i],
          ),
      ],
      position: PullDownMenuPosition.automatic,
      buttonBuilder: (context, showMenu) => CupertinoButton(
        onPressed: () {
          showMenu();
        },
        padding: EdgeInsets.zero,
        child: Container(
            child: Icon(
          Icons.tune_rounded,
          color: ColorConstants().white1MBKE,
        )),
      ),
    );
  }
}
