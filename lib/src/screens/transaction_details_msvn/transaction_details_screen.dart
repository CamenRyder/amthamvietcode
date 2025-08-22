import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/transaction_details_msvn/model/transaction_detail_model.dart';
import 'package:msvn/src/screens/transaction_details_msvn/widget/transaction_detail_item.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/load_icon.dart';

class TransactionDetailScreen extends StatefulWidget {
  List<TransactionDetailModel> listModelTransactionDetail;
  bool isIpad;
  bool isLoading;
  TransactionDetailScreen(
      {super.key,
      required this.isLoading,
      required this.listModelTransactionDetail,
      required this.isIpad});

  @override
  State<TransactionDetailScreen> createState() =>
      _TransactionDetailScreenState();
}

class _TransactionDetailScreenState extends State<TransactionDetailScreen> {
  num getTotal() {
    num total = 0;
    for (var element in widget.listModelTransactionDetail) {
      total = element.value + total;
    }
    return total;
  }

  bool select = false;
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.black,
        appBar: AppBar(
          elevation: 0,
          shadowColor: Colors.transparent,
          automaticallyImplyLeading: false,
          leading: widget.isIpad
              ? SizedBox()
              : GestureDetector(
                  onTap: (() {
                    Navigator.pop(context);
                  }),
                  child: Icon(
                    Icons.arrow_back_ios,
                    size: appBarSize,
                    color: ColorConstants().blue1MBKE,
                  ),
                ),
          centerTitle: true,
          title: Text(
            LocaleKeys.transaction_details_sell.tr(),
            style: GlobalStyles2.boldStyle.copyWith(
                color: Theme.of(context).primaryColorDark,
                fontSize: appBarSize,
                fontWeight: FontWeight.w700),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.5),
            child: Container(
              margin: EdgeInsets.only(left: 15, right: 15),
              color: Theme.of(context).hintColor,
              height: 0.5,
            ),
          ),
        ),
        body: widget.isLoading
            ? Center(child: LoadIcon())
            : Padding(
                padding: const EdgeInsets.all(15),
                child: CustomScrollView(slivers: [
                  SliverList(
                    delegate: SliverChildListDelegate([
                      Text(LocaleKeys.total_value_of_sell_match.tr(),
                          style: GlobalStyles2.normalStyle.copyWith(
                              color: ColorConstants().grey6MBKE,
                              fontSize: appBarSize)),
                      SizedBox(
                        height: 15,
                      ),
                      Text(
                        getTotal().convertNumberUS(),
                        style: GlobalStyles2.normalStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 25),
                      ),
                      SizedBox(
                        height: 15,
                      )
                    ]),
                  ),
                  if (widget.listModelTransactionDetail.length == 0) ...[
                    SliverList(
                        delegate: SliverChildListDelegate([
                      Padding(
                        padding: EdgeInsets.only(top: 100),
                        child: Center(
                          child: Text(
                            LocaleKeys.No_data_to_display.tr(),
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                      )
                    ]))
                  ] else ...[
                    SliverList(
                        delegate:
                            //  widget.listModelTransactionDetail.length == 0
                            //     ? SliverChildListDelegate([
                            //         Padding(
                            //           padding: EdgeInsets.only(top: 100),
                            //           child: Center(
                            //             child: Text(
                            //               LocaleKeys.No_data_to_display.tr(),
                            //               style: TextStyle(fontSize: 15),
                            //             ),
                            //           ),
                            //         )
                            //       ])
                            //     :
                            SliverChildBuilderDelegate((context, index) {
                      return TransactionDetailItem(
                        isTopLine: false,
                        transactionDetailModel:
                            widget.listModelTransactionDetail[index],
                        onTap: () {
                          setState(() {
                            if (widget
                                    .listModelTransactionDetail[index].select ==
                                false) {
                              for (int i = 0;
                                  i < widget.listModelTransactionDetail.length;
                                  i++) {
                                widget.listModelTransactionDetail[i].select =
                                    false;
                              }
                            }

                            widget.listModelTransactionDetail[index].select =
                                !widget
                                    .listModelTransactionDetail[index].select;
                          });
                        },
                      );
                    }, childCount: widget.listModelTransactionDetail.length))
                  ]
                ]),
              ),
      ),
    );
  }
}
