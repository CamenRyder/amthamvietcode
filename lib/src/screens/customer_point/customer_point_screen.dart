import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/change_account.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/dialog_calendart.dart';

import 'model/datagird_model.dart';
import 'widget/datagird.dart';
import 'widget/datagird_detail.dart';

class CustomerPointScreen extends StatefulWidget {
  String accountNo;
  DateTime toDate;
  DateTime fromDate;
  DataGirdModel? dataGirdModel;
  CustomerPointScreen(
      {super.key,
      required this.accountNo,
      required this.toDate,
      this.dataGirdModel,
      required this.fromDate});

  @override
  State<CustomerPointScreen> createState() => _CustomerPointScreenState();
}

class _CustomerPointScreenState extends State<CustomerPointScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.only(left: 4, right: 3),
          child: GestureDetector(
            onTap: (() {
              Navigator.pop(context);
            }),
            child: Icon(
              Icons.arrow_back_ios,
              size: appBarSize,
              color: ColorConstants().mainColor,
            ),
          ),
        ),
        title: Text(
          "Điểm người dùng",
          style: GlobalStyles2.boldStyle.copyWith(
              color: Theme.of(context).primaryColorDark,
              fontSize: appBarSize,
              fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        actions: [
          ChangeAccout(
            spaceBetween: false,
            onChange: (index) {
              widget.accountNo = subAccoutList[index].accountNo!;
              // indexSelect = index;
              // setState(() {
              //   indexSelect;
              // });
            },
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 20, right: 20),
        child: Column(
          children: [
            Container(
                height: 105,
                child: Center(
                    child: DataGrid(
                  dataGirdModel: widget.dataGirdModel,
                ))),
            SizedBox(
              height: 20,
            ),
            Text(
              "Điểm người dùng",
              style: GlobalStyles2.boldStyle.copyWith(
                  color: Theme.of(context).primaryColorDark,
                  fontSize: appBarSize,
                  fontWeight: FontWeight.w700),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 0.25,
                          color: ColorConstants().grey16MBKE,
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          LocaleKeys.From_date.tr(),
                          style: GlobalStyles.normalStyle.copyWith(
                            color: ColorConstants().grey15MBKE,
                            fontSize: textSize,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            showDialogCalendar(context, (value) {
                              setState(() {
                                widget.toDate = value;
                              });
                            }, () {}, widget.toDate);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                convertDateDateTime(widget.toDate),
                                style: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants().mainColor,
                                  fontSize: textSize,
                                ),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Icon(
                                Icons.calendar_month,
                                color: ColorConstants().mainColor,
                                size: titleSize,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 40,
                ),

                // lọc đến ngày

                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 0.25,
                          color: ColorConstants().grey16MBKE,
                        ),
                      ),
                    ),
                    height: 45,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          LocaleKeys.To_date.tr(),
                          style: GlobalStyles.normalStyle.copyWith(
                            color: ColorConstants().grey15MBKE,
                            fontSize: textSize,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            showDialogCalendar(context, (value) {
                              setState(() {
                                widget.toDate = value;
                              });
                            }, () {}, widget.toDate);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                convertDateDateTime(widget.toDate),
                                style: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants().mainColor,
                                  fontSize: textSize,
                                ),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Icon(
                                Icons.calendar_month,
                                color: ColorConstants().mainColor,
                                size: titleSize,
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Expanded(child: DataGirdDetail())
          ],
        ),
      ),
    );
  }
}
