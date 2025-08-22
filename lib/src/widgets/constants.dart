import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/translations/locate_keys.g.dart';
import 'package:shared/globals.dart' as globals;

double roundDouble(double value, int place) {
  num mod = pow(10.0, place);
  if (value == 'Infinity') {
    return 0;
  }
  return ((value * mod).round().toDouble() / mod);
}

const double appBarSize = 18; //tương đương cỡ chữ 20px trên figma
const double titleSize = 16; //tương đương cỡ chữ 17px trên figma
const double textSize = 15; //tương đương cỡ chữ 16px trên figma

// void Logout() {
//   MethodChannel _channel = const MethodChannel('multiple-flutters');
//   _channel.invokeMethod<void>("logout");
//   _channel.invokeMethod<void>("turnBack");
// }

String processNumber(String money) {
  try {
    int number = 0;

    List<String> list = money.split(".");
    number = int.parse(list[0].toString().replaceAll(",", ""));
    if (number == 0) return "0";
    if (number < 0) return "_";
    if (number < 1000) return money;

    final f = NumberFormat("#,###");

    return f.format(number).replaceAll(".", ",");
  } catch (_) {
    return "_";
  }
}

String convertDate(String time) {
  if (!time.isEmpty) {
    time = time + "T000000";
    if (globals.langId.trim() == "1") {
      return DateFormat("dd/MM/yyyy").format(DateTime.parse(time)).toString();
    } else {
      return DateFormat("MM/dd/yyyy").format(DateTime.parse(time)).toString();
    }
  }
  return "";
}

String convertDateDateTime(DateTime? time) {
  try {
    if (globals.langId.trim() == "1") {
      return DateFormat("dd/MM/yyyy").format(time!).toString();
    } else {
      return DateFormat("MM/dd/yyyy").format(time!).toString();
    }
  } catch (e) {
    return "-";
  }
}

void getAccountFromJson(Map<String, dynamic> json) {
  globals.sessionID = json["sessionId"] ?? "";
  globals.accountNo = json["accountNo"] ?? "";
  globals.customerId = json["customerId"] ?? "";
  globals.linkURL = json["linkURL"] ?? "";
  globals.langId = json["currenLanguage"].toString();
  globals.listSubAccount = [];
  globals.subAccountInfo = [];
  for (var element in json["listSubAccount"]) {
    globals.listSubAccount.add(element["accountNo"]);
    globals.subAccountInfo.add(element);
  }
  print("session: ${globals.sessionID}");
  print("accountNo: ${globals.accountNo}");
  print("customerId: ${globals.customerId}");
  print("linkURL: ${globals.linkURL}");
  print("currenLanguage: ${globals.langId}");
  print("listSubAccount: ${globals.listSubAccount}");
  print("subAccountInfo: ${globals.subAccountInfo}");
  print("Test: ${globals.subAccountInfo[0]["accountNo"]}");
}

String getStatusUtilities(num i) {
  print("status:v " + i.toString());
  switch (i) {
    case -2:
      return LocaleKeys.Order.tr();
    case -1:
      return LocaleKeys.all.tr();
    case 1:
      return LocaleKeys.awaiting.tr();
    case 2:
      return LocaleKeys.processing.tr();
    case 3:
      return LocaleKeys.Status03.tr();
    case 4:
      return LocaleKeys.rejected.tr();
    case 5:
      return LocaleKeys.cancelled.tr();
    case 6:
      return LocaleKeys.wait_to_confirm.tr();
    case 7:
      return LocaleKeys.wait_at_bank.tr();
    case 8:
      return LocaleKeys.processing.tr();
      int PROCESSING_AT_BANK_BY_STAFF = 8;
    case 9:
      return LocaleKeys.Status03.tr();
    case 10:
      return LocaleKeys.MT_Rejected_At_Bank.tr();
    case 11:
      return LocaleKeys.error_at_bank.tr();
      int ERROR_AT_BANK = 11;
    case 12:
      return LocaleKeys.wait_to_approve.tr();
      int WAIT_TO_APPROVE = 12;
    case 20:
      return LocaleKeys.Cancelling.tr();
      int CANCELLING = 20;
    case 22:
      return LocaleKeys.editing.tr();
      int EDITING = 22;
    case 23:
      return LocaleKeys.approved.tr();
      int APPROVED = 23;
    case 24:
      return LocaleKeys.liquidating.tr();
      int LIQUIDATING = 24;
    case 25:
      return LocaleKeys.liquidated.tr();
      int LIQUIDATED = 25;
    case 26:
      return LocaleKeys.approving.tr();
      int APPROVING = 26;
    case 27:
      return LocaleKeys.wait_to_receive.tr();
      int WAIT_TO_RECEIVE = 27;
    case 28:
      return LocaleKeys.received.tr();
      int RECEIVED = 28;
    case 29:
      return LocaleKeys.edited.tr();
      int EDITED = 29;
    case 30:
      return LocaleKeys.edited.tr();
      int REJECT_APPROVE = 30;
    case 31:
      return LocaleKeys.wait_to_implement.tr();
      int WAIT_TO_IMPLEMENT = 31;
    case 32:
      return LocaleKeys.reject_by_customer.tr();
      int REJECT_BY_CUSTOMER = 32;
    case 33:
      return LocaleKeys.has_not_registered.tr();
      int HAS_NOT_REGISTERED = 33;
    case 34:
      return LocaleKeys.expired_registration.tr();
      int EXPIRED_REGISTRATION = 34;
    case 35:
      return LocaleKeys.register_successfully.tr();
      int REGISTER_SUCCESSFULLY = 35;
    case 36:
      return LocaleKeys.confirmcode_expired.tr();
      int CONFIRMCODE_EXPIRED = 36;
    case 37:
      return LocaleKeys.confirmed.tr();
      int CONFIRMED = 37;
    case 38:
      return LocaleKeys.unconfirmed.tr();
      int UNCONFIRMED = 38;
    case 41:
      return LocaleKeys.failed_withdraw_from_core.tr();
      int FAILED_WITHDRAW_FROM_CORE = 41;
    case 42:
      return LocaleKeys.failed_deposit_to_core.tr();
      int FAILED_DEPOSIT_TO_CORE = 42;
    case 43:
      return LocaleKeys.pending_in_queue.tr();
      int PENDING_IN_QUEUE = 43;
    case 44:
      return LocaleKeys.error_process.tr();
      int ERROR_PROCESS = 44;
    case 45:
      return LocaleKeys.waiting_confirmed_otp.tr();
      int WAITING_CONFIRMED_OTP = 45;
    case 46:
      return LocaleKeys.wait_to_close.tr();
      int WAIT_TO_CLOSE = 46;
    case 47:
      return LocaleKeys.closed.tr();
      int CLOSED = 47;
    case 48:
      return LocaleKeys.lock_registration.tr();
      int LOCK_REGISTRATION = 48;
    case 81:
      return LocaleKeys.First_Approval.tr();
      int FIRST_APPROint = 81;
    case 82:
      return LocaleKeys.Second_Approval.tr();
      int SECOND_APPROint = 82;
    case 83:
      return LocaleKeys.SEND_TO_BANK.tr();
      int SEND_TO_BANK = 83;
    case 84:
      return LocaleKeys.send_to_core_fail.tr();
      int SEND_TO_CORE_FAIL = 84;
    case 94:
      return LocaleKeys.waiting_for_delivery.tr();
      int WAITINGFORDELIVERY = 94; // Chờ phân bổ
    case 95:
      return LocaleKeys.send_dedelivry.tr();
      int SENDDELIVERY = 95; // Đã phân bổ
    case 96:
      return LocaleKeys.not_pay_money.tr();
      int NOTPAYMONEY = 96; // Chưa đóng tiền
    case 97:
      return LocaleKeys.payed_money.tr();
      int PAYEDMONEY = 97; // Đã đóng tiền
    case 98:
      return LocaleKeys.pending.tr();
      int PENDING = 98; //Đang chờ
    case 99:
      return LocaleKeys.Confirm.tr();
      int AUTHORIZED = 99; //Xác nhận
    case 100:
      return LocaleKeys.Finished.tr();
      int SETTLED = 100; //Đã xử lý
    case 102:
      return LocaleKeys.wait_to_confirm.tr();
      int PENDING_APPROint = 102; //Chờ xác nhận
    case 103:
      return LocaleKeys.unsettled.tr();
      int UNSETTLED = 103; //Chưa xử lý
    case 104:
      return LocaleKeys.Fit_1_part.tr();
      int PARTIAL_SETTLED = 104; //Khớp một phần
    case 105:
      return LocaleKeys.Matched_all.tr();
      int FULLY_SETTLED = 105; //Khớp hết
    default:
      return LocaleKeys.all.tr();
  }
}

// void gotoScreen(BuildContext context, String name) {
//   switch (name) {
//     case "ideposit":
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(
//               builder: (context) => IdepositScreen(
//                     isIpad: globals.isIpad,
//                     initialIndex: 0,
//                   )),
//           (route) => false);
//       break;
//     case "orderHistory":
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => OrderHistoryScreen()),
//           (route) => false);
//       break;
//     case "registerService":
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => RegisterServiceScreen()),
//           (route) => false);
//       break;
//     case "tradingHistory":
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => TradingHistoryScreen()),
//           (route) => false);
//       break;
//     case "stock":
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => StockScreen()),
//           (route) => false);
//       break;
//     case "cash":
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => CashScreen()),
//           (route) => false);
//       break;
//     case "dept":
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => DeptScreen()),
//           (route) => false);
//       break;
//     case "rtt":
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (context) => RTTScreen()),
//           (route) => false);
//       break;
//     default:
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(
//               builder: (context) => IdepositScreen(
//                     isIpad: globals.isIpad,
//                     initialIndex: 0,
//                   )),
//           (route) => false);
//   }
// }
Future<void> showError(
    BuildContext context, String error, Function()? onTap) async {
  TextEditingController textEditingController = new TextEditingController();
  return showDialog<void>(
    context: context, useSafeArea: false,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return AlertDialog(
        insetPadding: EdgeInsets.fromLTRB(20, 0, 20, 0),
        contentPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        backgroundColor: Color(0xFF171E26),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: Container(
          height: 40,
          color: ColorConstants.grey1MBKED.withOpacity(0.2),
          child: Center(
            // padding: const EdgeInsets.only(left: 20),
            child: Text(
              "Error",
              textAlign: TextAlign.center,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().yellow2MBKE, fontSize: 16),
            ),
          ),
        ),
        content: SizedBox(
          height: GetSize().getHeight(context) * 1 / 5,
          width: GetSize().getWidth(context),
          child: Padding(
              padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    color: ColorConstants().red1MBKE,
                    size: 50,
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        error,
                        textAlign: TextAlign.center,
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                    ),
                  ),
                ],
              )),
        ),
        actions: <Widget>[
          // Container(
          //   height: 1,
          //   width: double.infinity,
          //   color: ColorConstants.yellow2MBKED,
          // ),
          Container(
            height: 1,
            color: ColorConstants().red1MBKE,
          ),
          InkWell(
            onTap: onTap == null
                ? () {
                    Navigator.pop(context);
                  }
                : onTap,
            child: Container(
              // width: double.infinity,
              height: 40,
              child: Center(
                  child: Text(LocaleKeys.close.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().red1MBKE, fontSize: 14))),
              decoration: BoxDecoration(
                // color: ColorConstants().red1MBKE.withOpacity(1),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
          // Container(
          //   height: 1,
          //   width: double.infinity,
          //   color: ColorConstants.yellow2MBKED,
          // ),
          // Container(
          //   height: 1,
          //   width: double.infinity,
          //   color: ColorConstants.yellow2MBKED,
          // ),
        ],
      );
    },
  );
}
