import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:msvn/main.dart';
import 'package:msvn/translations/locate_keys.g.dart';

String checkStatus(String status) {
  switch (status) {
    case "D":
      return LocaleKeys.Refuse.tr();
    // case "OP":
    //   return LocaleKeys.Open.tr();
    case "SP":
      return LocaleKeys.Sent.tr();
    case "X":
      return LocaleKeys.cancelled.tr();
    case "m":
      return LocaleKeys.Fit_1_part.tr();
    case "EX":
      return LocaleKeys.Expire.tr();
    case "MC":
      return LocaleKeys.completed.tr();
    case "WS":
      return LocaleKeys.Wait_to_send.tr();
    case "WC":
      return "Chờ duyệt";
    case "OH_MS":
      return LocaleKeys.Fixed.tr();
    case "OH_CL":
      return LocaleKeys.Cancelling.tr();
    case "SD":
      return LocaleKeys.Sending.tr();
    case "MA":
      return LocaleKeys.Matched_all.tr();
    // case "WFC":
    //   return LocaleKeys.wait_to_confirm;
    case "WP":
      return LocaleKeys.Pending.tr();
    case "CA":
      return LocaleKeys.Cancel_.tr();
    case "WB":
      return LocaleKeys.Wait_for_bank_margin.tr();
    // case "WPB":
    //   return LocaleKeys.Waiting_for_error_handling.tr();
    case "OT":
      return LocaleKeys.Pending_set_outside.tr();
    case "OH_AD":
      return LocaleKeys.Fixing.tr();
    default:
      return "";
  }
}

Color checkColor(String status) {
  switch (status) {
    case "D":
      return ColorConstants().red3MBKE;
    case "OP":
      return ColorConstants().green1MBKE;
    case "SP":
      return ColorConstants().green1MBKE;
    case "X":
      return ColorConstants().grey20MBKE;
    case "m":
      return ColorConstants().blue1MBKE;
    case "EX":
      return ColorConstants().grey20MBKE;
    case "MC":
      return ColorConstants().green1MBKE;
    case "WS":
      return ColorConstants().yellow4MBKE;
    case "OH_MS":
      return ColorConstants().green1MBKE;
    case "OH_CL":
      return ColorConstants().red3MBKE;
    case "SD":
      return ColorConstants().yellow4MBKE;
    case "MA":
      return ColorConstants().green1MBKE;
    case "WFC":
      return ColorConstants().yellow4MBKE;
    case "WP":
      return ColorConstants().yellow4MBKE;
    case "CA":
      return ColorConstants().red3MBKE;
    case "WB":
      return ColorConstants().yellow4MBKE;
    case "WPB":
      return ColorConstants().yellow4MBKE;
    default:
      return ColorConstants().red3MBKE;
  }
}

// Market code
const HOSE_MARKET_CODE = "O";
const HNX_MARKET_CODE = "N";
const UPCOM_MARKET_CODE = "U";
const VN30_MARKET_CODE = "V";
const HNX30_MARKET_CODE = "H";
const VNXALL_MARKET_CODE = "X";
const VNX50_MARKET_CODE = "P";
const VN_ALLSHARE_CODE = "X";
const VNX200_MARKET_CODE = "Q";
const VNSI_MARKET_CODE = "S";
const ETF_TYPE = "E";
const WARRANT_TYPE = "CW";
const DERIVATIVES_MARKET_CODE = "F";
String checkMarket(String market) {
  switch (market) {
    case HOSE_MARKET_CODE:
      return "HSX";
    case HNX_MARKET_CODE:
      return "HNX";
    case UPCOM_MARKET_CODE:
      return "UPCOM";
    case VN30_MARKET_CODE:
      return "VN30";
    case HNX30_MARKET_CODE:
      return "HNX30";
    case VNX50_MARKET_CODE:
      return "VNX50";
    case VN_ALLSHARE_CODE:
      return "VNX-ALL";
    case DERIVATIVES_MARKET_CODE:
      return "Derivatives";
    // case VNX200_MARKET_CODE:
    //   return "";
    // case VNSI_MARKET_CODE:
    //   return "";
    // case ETF_TYPE:
    //   return "";
    // case VNXALL_MARKET_CODE:
    //   return "";
    // case WARRANT_TYPE:
    //   return "";
    default:
      return "HSX";
  }
}

checkPrice(String conPrice, String market) {
  if (conPrice.trim() == "" || conPrice == "LO" || conPrice == "L") return "LO";
  if (conPrice == "A" || conPrice == "ATO") return "ATO";
  if (conPrice == "C" || conPrice == "ATC") return "ATC";
  if (conPrice == "O" || conPrice == "MOK") return "MOK";
  if (conPrice == "K" || conPrice == "MAK") return "MAK";
  if (conPrice == "M") {
    if (market == "O") {
      return "MP";
    }
    return "MTL";
  }
  if (conPrice == "S" || conPrice == "SBO") return "SBO";
  if (conPrice == "S" || conPrice == "OBO") return "OBO";
  if (conPrice == "P" || conPrice == "PLO") return "PLO";
  if (conPrice == "<") return "SO>";
  if (conPrice == ">") return "SO<";
  if (conPrice == "I") return "IO";

  return conPrice;
}

int checkRate(num total, num matched, num range) {
  double percent = matched * 100 / total;
  return ((percent < 10 ? 10 : percent) / 100 * range).round().toInt();
}
