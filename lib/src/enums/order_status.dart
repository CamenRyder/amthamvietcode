import 'dart:math';

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

enum StockOrderType {
  ERROR,
  TO_OrderInfo_StatusCancellingAtTCSC,
  TO_OrderInfo_StatusCancellingAtCenter,
  TO_OrderInfo_StatusSemiMatched,
  TO_OrderInfo_StatusPendingTCSC,
  TO_OrderInfo_StatusCanceled,
  TO_OrderInfo_StatusSemiMatched_Cancel,
  mts_status_matched,
  // TO_OrderInfo_StatusSemiMatched,
  TO_OrderInfo_StatusRejected,
  // TO_OrderInfo_StatusSemiMatched_Cancel,
  TO_OrderInfo_StatusSend,
  // TO_OrderInfo_StatusMatched,
  // TO_OrderInfo_StatusRejectedAtCenter,
  // TO_OrderInfo_StatusRejectedAtTCSC,
  // TO_OrderInfo_StatusPendingAtCenter,
  TO_OrderInfo_Status_Need_To_Be_Approved
}

StockOrderType getNightOrderStatusRes(
    num orderStatus, num matchedVolume, num cancelStatus) {
  print("orderStatus: " + orderStatus.toString());
  print("matchedVolume: " + matchedVolume.toString());
  print("cancelStatus: " + cancelStatus.toString());
  if (orderStatus == -1)
    return StockOrderType.TO_OrderInfo_StatusPendingTCSC;
  else if (orderStatus == 0) {
    if (cancelStatus == 0) {
      return StockOrderType.TO_OrderInfo_StatusCancellingAtTCSC;
    } else if (cancelStatus == 1) {
      return StockOrderType.TO_OrderInfo_StatusCancellingAtCenter;
    } else if (matchedVolume > 0) {
      return StockOrderType.TO_OrderInfo_StatusSemiMatched;
    } else {
      return StockOrderType.TO_OrderInfo_StatusPendingTCSC;
    }
  } else if (orderStatus == 1) {
    if (cancelStatus == 0) {
      return StockOrderType.TO_OrderInfo_StatusCancellingAtTCSC; //
    } else if (cancelStatus == 1) {
      return StockOrderType.TO_OrderInfo_StatusCancellingAtCenter; //
    } else if (matchedVolume > 0) {
      return StockOrderType.TO_OrderInfo_StatusSemiMatched; //
    } else if (cancelStatus == 3) {
      return StockOrderType.TO_OrderInfo_StatusPendingTCSC; //
    } else {
      return StockOrderType.TO_OrderInfo_StatusPendingTCSC; //
    }
  } else if (orderStatus == 2) {
    if (cancelStatus == 2 && matchedVolume == 0) {
      return StockOrderType.TO_OrderInfo_StatusCanceled; //
    } else if (cancelStatus == 2 && matchedVolume > 0) {
      return StockOrderType.TO_OrderInfo_StatusSemiMatched_Cancel; //
    } else {
      return StockOrderType.mts_status_matched; //
    }
  } else if (orderStatus == 3) {
    if (cancelStatus == 3) {
      return StockOrderType.TO_OrderInfo_StatusPendingTCSC; //
    } else {
      return StockOrderType.TO_OrderInfo_StatusRejected; //
    }
  } else if (orderStatus == 4)
    return StockOrderType.TO_OrderInfo_StatusPendingTCSC;
  else if (orderStatus == 5) {
    return StockOrderType.TO_OrderInfo_StatusSend; //
  } else if (orderStatus == 6) {
    return StockOrderType.TO_OrderInfo_StatusCanceled; //
  } else if (orderStatus == 12) {
    return StockOrderType.TO_OrderInfo_Status_Need_To_Be_Approved; //
  } else
    return StockOrderType.TO_OrderInfo_StatusPendingTCSC;
}

String getOrderStatusText(StockOrderType statusRes) {
  if (statusRes == StockOrderType.TO_OrderInfo_StatusCanceled) {
    return "Cancelled";
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusRejected) {
    return LocaleKeys.rejected;
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusSemiMatched) {
    return "Semi matched";
  }
  if (statusRes == StockOrderType.TO_OrderInfo_StatusSemiMatched_Cancel) {
    return "Semi matched cancelled";
  } else
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusMatched) {
  //   return "Matched";
  // }
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusRejectedAtCenter) {
  //   return "Rejected";
  // }
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusRejectedAtTCSC) {
  //   return "Rejected sec";
  // }
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusPendingAtCenter) {
  //   return "Pending";
  // }
  if (statusRes == StockOrderType.mts_status_matched) {
    return "MTS Matched";
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusPendingTCSC) {
    return "Pending sec";
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusCancellingAtTCSC) {
    return "Cancelling";
  } else if (statusRes ==
      StockOrderType.TO_OrderInfo_StatusCancellingAtCenter) {
    return "Cancelling center";
  } else if (statusRes ==
      StockOrderType.TO_OrderInfo_Status_Need_To_Be_Approved) {
    return "Order info status need to be approved";
  } else {
    return "Pending";
  }
}

Widget getOrderStatusIcon(StockOrderType statusRes) {
  if (statusRes == StockOrderType.TO_OrderInfo_StatusRejected) {
    return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
        height: 20, color: ColorConstants.red1MBKED);
  } else if (statusRes ==
      StockOrderType.TO_OrderInfo_StatusSemiMatched_Cancel) {
    return SvgPicture.asset('assets/images/svg/canceled_icon.svg',
        height: 20, color: ColorConstants.red1MBKED);
  }
  if (statusRes == StockOrderType.mts_status_matched) {
    return SvgPicture.asset('assets/images/svg/matched_icon.svg',
        height: 20, color: ColorConstants.green1MBKED);
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusCanceled) {
    return SvgPicture.asset(
      'assets/images/svg/canceled_icon.svg',
      height: 20,
      color: ColorConstants.red1MBKED,
    );
  } else if (statusRes ==
      StockOrderType.TO_OrderInfo_StatusCancellingAtCenter) {
    return SvgPicture.asset(
      'assets/images/svg/rejected_icon.svg',
      height: 20,
      color: ColorConstants.red1MBKED,
    );
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusSemiMatched) {
    return SvgPicture.asset('assets/images/svg/semi_matched.svg',
        height: 20, color: ColorConstants().yellow2MBKE);
  }
  if (statusRes == StockOrderType.TO_OrderInfo_StatusSemiMatched_Cancel) {
    return SvgPicture.asset('assets/images/svg/canceled_icon.svg',
        height: 20, color: ColorConstants.red1MBKED);
  } else
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusMatched) {
  //   return SvgPicture.asset('assets/images/svg/matched_icon.svg',
  //       height: 20, color: ColorConstants.green1MBKED);
  // }
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusRejectedAtCenter) {
  //   return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
  //       height: 20, color: ColorConstants.red1MBKED);
  // }
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusRejectedAtTCSC    ) {
  //   return SvgPicture.asset('assets/images/svg/rejected_icon.svg');
  // }
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusPendingAtCenter) {
  //   return SvgPicture.asset('assets/images/svg/pending_icon.svg',
  //       height: 20, color: ColorConstants.yellow2MBKED);
  // }
  if (statusRes == StockOrderType.TO_OrderInfo_StatusPendingTCSC) {
    return SvgPicture.asset('assets/images/svg/pending_icon.svg',
        height: 20, color: ColorConstants.yellow2MBKED);
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusCancellingAtTCSC) {
    return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
        height: 20, color: ColorConstants.red1MBKED);
  } else if (statusRes ==
      StockOrderType.TO_OrderInfo_StatusCancellingAtCenter) {
    return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
        height: 20, color: ColorConstants.red1MBKED);
  } else {
    return SvgPicture.asset('assets/images/svg/pending_icon.svg',
        height: 20, width: 20, color: ColorConstants.yellow2MBKED);
  }
}

String getOrderTest(StockOrderType statusRes) {
  if (statusRes == StockOrderType.TO_OrderInfo_StatusSemiMatched_Cancel) {
    return LocaleKeys.cancelled.tr();
  }
  if (statusRes == StockOrderType.mts_status_matched) {
    return LocaleKeys.matched.tr();
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusCanceled) {
    return LocaleKeys.cancelled.tr();
  } else if (statusRes ==
      StockOrderType.TO_OrderInfo_StatusCancellingAtCenter) {
    return LocaleKeys.cancelled.tr();
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusSemiMatched) {
    return LocaleKeys.semi_match.tr();
  }
  if (statusRes == StockOrderType.TO_OrderInfo_StatusSemiMatched_Cancel) {
    return LocaleKeys.cancelled.tr();
  } else
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusMatched) {
  //   return SvgPicture.asset('assets/images/svg/matched_icon.svg',
  //       height: 20, color: ColorConstants.green1MBKED);
  // }
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusRejectedAtCenter) {
  //   return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
  //       height: 20, color: ColorConstants.red1MBKED);
  // }
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusRejectedAtTCSC    ) {
  //   return SvgPicture.asset('assets/images/svg/rejected_icon.svg');
  // }
  // if (statusRes == StockOrderType.TO_OrderInfo_StatusPendingAtCenter) {
  //   return SvgPicture.asset('assets/images/svg/pending_icon.svg',
  //       height: 20, color: ColorConstants.yellow2MBKED);
  // }
  if (statusRes == StockOrderType.TO_OrderInfo_StatusPendingTCSC) {
    return LocaleKeys.pending.tr();
  } else if (statusRes == StockOrderType.TO_OrderInfo_StatusCancellingAtTCSC) {
    return LocaleKeys.cancelled.tr();
  } else if (statusRes ==
      StockOrderType.TO_OrderInfo_StatusCancellingAtCenter) {
    return LocaleKeys.cancelled.tr();
  } else {
    return LocaleKeys.pending.tr();
  }
}
