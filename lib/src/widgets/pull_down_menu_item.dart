import 'package:flutter/material.dart';
import 'package:pull_down_button/pull_down_button.dart';

class BuildPullDownMenuItem extends PullDownMenuEntry {
  Function onTap;
  bool selected;
  String title;
  bool showBorder;
  BuildPullDownMenuItem({
    required this.onTap,
    required this.selected,
    required this.title,
    this.showBorder = false,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: showBorder
              ? BorderSide(
                  width: 0.5,
                  color: Theme.of(context).hintColor,
                )
              : BorderSide.none,
        ),
      ),
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: PullDownMenuItem.selectable(
          onTap: () {
            onTap();
          },
          selected: selected,
          title: title,
        ),
      ),
    );
  }

  @override
  // TODO: implement height
  double get height => throw UnimplementedError();

  @override
  // TODO: implement isDestructive
  bool get isDestructive => throw UnimplementedError();

  @override
  // TODO: implement represents
  bool get represents => throw UnimplementedError();
  
  @override
  Element createElement() {
    // TODO: implement createElement
    throw UnimplementedError();
  }
}
