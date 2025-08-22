import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/stock_transfer/widget/data_gird_transfer.dart';
import 'package:msvn/src/widgets/change_account.dart';

class TransferTab extends StatefulWidget {
  const TransferTab({super.key});

  @override
  State<TransferTab> createState() => _TransferTabState();
}

class _TransferTabState extends State<TransferTab> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate([
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "From account",
                  style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants.grey1MBKED,
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                ),
                Text(
                  "23122",
                  style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants.grey1MBKED,
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "To acccount",
                  style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants.grey1MBKED,
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                ),
                ChangeAccout(
                  color: ColorConstants().mainColor,
                  spaceBetween: false,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: ColorConstants.white1MBKED,
                      fontSize: 14,
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
            Text(
              "Stock transfer list",
              style: GlobalStyles.normalStyle.copyWith(
                  color: ColorConstants.grey1MBKED,
                  fontSize: 14,
                  fontWeight: FontWeight.w500),
            ),
            DataGiridTransferTab()
          ]),
        )
      ],
    );
  }
}
