import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/pull_down_menu_item.dart';
import 'package:pull_down_button/pull_down_button.dart';

class PullDownStatus extends StatefulWidget {
  List<String> statusList; // + List<String> là danh sách chuỗi sẽ được chọn
  bool
      isBulkhead; //+ bool là có hiển thị đường gạch ngang giữa 2 chuỗi trong PullDown hay không
  // Function(int)
  //     selection; // Function sự kiện chạy mỗi khi chọn thay đổi giá trị select
  List<PullDownMenuEntry> listPullDownMenuItem;
  int indexSelect;
  String? text;
  PullDownStatus(
      {super.key,
      required this.statusList,
      this.isBulkhead = true,
      this.text,
      // required this.selection,
      required this.listPullDownMenuItem,
      required this.indexSelect});

  @override
  State<PullDownStatus> createState() => _PullDownStatusState();
}

class _PullDownStatusState extends State<PullDownStatus> {
  // int selectItem = 0;
  // List<PullDownMenuEntry> listPullDownMenuItem = [];
  // getPullDownMenuItem() {
  //   listPullDownMenuItem = [];
  //   for (int i = 0; i < widget.statusList.length; i++) {
  //     listPullDownMenuItem.add(
  //       SelectablePullDownMenuItem(
  //         selected: selectItem == i ? true : false,
  //         onTap: () {
  //           setState(() {
  //             selectItem = i;
  //             getPullDownMenuItem();
  //           });
  //           widget.selection(selectItem);
  //         },
  //         title: widget.statusList[i],
  //       ),
  //     );
  //     if (i != widget.statusList.length - 1 && widget.isBulkhead == true) {
  //       listPullDownMenuItem.add(PullDownMenuDivider());
  //     }
  //   }
  // }

  // int searchInitItem() {
  //   for (int i = 0; i < widget.statusList.length; i++) {
  //     if (widget.statusList[i] == widget.initSelect) {
  //       return i;
  //     }
  //   }
  //   return 0;
  // }

  @override
  void initState() {
    // TODO: implement initState

    // setState(() {
    //   selectItem = searchInitItem();
    // });
    // getPullDownMenuItem();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
                width: 0.25, color: Theme.of(context).primaryColorDark),
          ),
        ),
        child: PullDownButton(
          onCanceled: () {},
          itemBuilder: (context) => widget.listPullDownMenuItem,
          position: PullDownMenuPosition.automatic,
          buttonBuilder: (context, showMenu) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
            child: CupertinoButton(
              onPressed: () {
                FocusManager.instance.primaryFocus?.unfocus();
                showMenu();
              },
              padding: EdgeInsets.zero,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.indexSelect == -3
                        ? widget.text ?? LocaleKeys.Status.tr()
                        : widget.statusList[widget.indexSelect],
                    style: GlobalStyles2.boldStyle.copyWith(
                      color: Theme.of(context).primaryColorDark,
                      fontSize: textSize,
                    ),
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    size: 25,
                    color: Theme.of(context).primaryColorDark,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
