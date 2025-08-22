import 'package:flutter/material.dart';
import 'package:msvn/src/screens/stock_board/widget/filter_dropdown_widget.dart';
import 'package:msvn/src/screens/stock_board/widget/selector_dropdown_widget.dart';

class AppbarStockBoardWidget extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _AppbarStockBoardWidgetState();
  }
}

class _AppbarStockBoardWidgetState extends State<AppbarStockBoardWidget> {
  List<String> listIndexName = [
    // danh sách giỏ hàng
    "VN30",
    "VNINDEX",
    "HNXUpcomIndex",
    "HNXIndex",
    "HNX30"
  ];
  // danh sách các loại filter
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

  // tên giỏ hàng hiện tại, mặc định bằng 0
  String indexName = "VN30";
  @override
  Widget build(BuildContext context) {
    var heightPaddingTop = MediaQuery.of(context).padding.top + 3;
    var horizontalPadding = MediaQuery.of(context).size.width * 0.05;
    return Container(
        padding: EdgeInsets.only(
            top: heightPaddingTop,
            left: horizontalPadding,
            right: horizontalPadding),
        color: Colors.green,
        child: Row(
          children: [
            SelectorDropdownWidget(
              onChange: (index) {
                setState(() {
                  indexName = listIndexName[index];
                });
              },
              listFilter: listIndexName,
              title: indexName,
            ),
            Expanded(child: SizedBox()),
            FilterDropdownWidget(listFilter: listFillter, onChange: (index) {})
          ],
        ));
  }
}
