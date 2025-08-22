import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class CashStatementScreen extends StatefulWidget {
  const CashStatementScreen({super.key});

  @override
  State<CashStatementScreen> createState() => _CashStatementScreenState();
}

class _CashStatementScreenState extends State<CashStatementScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: AutoSizeText("Opening balance"),
        ),
        body: Column(
          children: [
            Row(
              children: [
                RichText(
                  text: TextSpan(
                    text: 'Từ ngày ',
                    style: GlobalStyles.normalStyle,
                    children: <TextSpan>[
                      TextSpan(
                          text: '24/05/2021',
                          style: GlobalStyles.boldStyle
                              .copyWith(color: Colors.yellow)),
                    ],
                  ),
                ),
                RichText(
                  text: TextSpan(
                    text: 'Đến ngày ',
                    style: GlobalStyles.normalStyle,
                    children: <TextSpan>[
                      TextSpan(
                          text: '31/05/2021',
                          style: GlobalStyles.boldStyle
                              .copyWith(color: Colors.yellow)),
                    ],
                  ),
                ),
              ],
            )
          ],
        ));
  }
}
