import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';

// ignore: must_be_immutable
class SelectorDropdownWidget extends StatefulWidget {
  List<String> listFilter;
  void Function(int) onChange;
  TextStyle? style;
  String title;
  SelectorDropdownWidget(
      {required this.listFilter,
      required this.title,
      required this.onChange,
      this.style});
  @override
  State<SelectorDropdownWidget> createState() => _SelectorDropdownWidgetState();
}

class _SelectorDropdownWidgetState extends State<SelectorDropdownWidget> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return PullDownButton(
      itemBuilder: (context) => [
        for (int i = 0; i < widget.listFilter.length; i++)
          BuildPullDownMenuItem(
            showBorder: i < widget.listFilter.length - 1 ? true : false,
            selected: index == i ? true : false,
            onTap: () async {
              widget.onChange(i);
              setState(() {
                index = i;
              });
            },
            title: widget.listFilter[i],
          ),
      ],
      position: PullDownMenuPosition.automatic,
      buttonBuilder: (context, showMenu) => CupertinoButton(
        onPressed: () {
          showMenu();
        },
        padding: EdgeInsets.zero,
        child: Row(
          children: [
            Text(
              widget.title,
              style: widget.style ??
                  GlobalStyles.normalStyle
                      .copyWith(fontSize: 20, color: Colors.white),
            ),
            Icon(
              Icons.keyboard_arrow_down,
              color: Colors.white,
              size: 20,
            )
          ],
        ),
      ),
    );
  }
}
