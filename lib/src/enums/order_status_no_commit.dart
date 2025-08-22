import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';

enum Order_Status_Type {
  Nothing,
  Pending,
  Waiting,
  Finished,
  Rejected,
  Unknown,
  Expired,
  Cancelled,
  Partial,
  Approvalchecking,
  Need_Tobe_Approved,
  Wait_To_Active,

  // Thêm mới lúc làm cho TPS
  Submitted,
  SENDING,
  PRICE_WARNING,
  MODIFY_SENT,
  CANCEL_SENT,
  KILLED,
  PARTIALEXPIRED,
  CONDITIONAL,
  INACTIVE_CONDITIONAL,
  CONDITIONAL_ORDER_ODD_LOT,
  INACTIVE_CONDITIONAL_ORDER_ODD_LOT,
  BEALLOCATED,
  UNDEFINED,
  STOP_SENT,

  // init(fromRawValue: Int){
  //     self = Order_Status_Type(rawValue: fromRawValue) ?? .Nothing
  // }
}

// Widget getOrderStatusIcon(Order_Status_Resource statusRes) {
//   if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusSemiMatched_Cancel) {
//     return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
//         height: 20, color: ColorConstants.red1MBKED);
//   }
//   if (statusRes == Order_Status_Resource.mts_status_matched) {
//     return SvgPicture.asset('assets/images/svg/matched_icon.svg',
//         height: 20, color: ColorConstants.green1MBKED);
//   } else if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusCanceled) {
//     return SvgPicture.asset(
//       'assets/images/svg/rejected_icon.svg',
//       height: 20,
//       color: ColorConstants.yellow2MBKED,
//     );
//   } else if (statusRes ==
//       Order_Status_Resource.TO_OrderInfo_StatusCancellingAtCenter) {
//     return SvgPicture.asset(
//       'assets/images/svg/rejected_icon.svg',
//       height: 20,
//       color: ColorConstants.yellow2MBKED,
//     );
//   } else
//   // if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusSemiMatched) {
//   //   return SvgPicture.asset('assets/images/svg/matched_icon.svg',
//   //       height: 20, color: ColorConstants.green1MBKED);
//   // }
//   if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusSemiMatched_Cancel) {
//     return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
//         height: 20, color: ColorConstants.red1MBKED);
//   } else
//   // if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusMatched) {
//   //   return SvgPicture.asset('assets/images/svg/matched_icon.svg',
//   //       height: 20, color: ColorConstants.green1MBKED);
//   // }
//   // if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusRejectedAtCenter) {
//   //   return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
//   //       height: 20, color: ColorConstants.red1MBKED);
//   // }
//   // if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusRejectedAtTCSC    ) {
//   //   return SvgPicture.asset('assets/images/svg/rejected_icon.svg');
//   // }
//   // if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusPendingAtCenter) {
//   //   return SvgPicture.asset('assets/images/svg/pending_icon.svg',
//   //       height: 20, color: ColorConstants.yellow2MBKED);
//   // }
//   if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusPendingTCSC) {
//     return SvgPicture.asset('assets/images/svg/pending_icon.svg');
//   } else if (statusRes == Order_Status_Resource.TO_OrderInfo_StatusCancellingAtTCSC) {
//     return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
//         height: 20, color: ColorConstants.red1MBKED);
//   } else if (statusRes ==
//       Order_Status_Resource.TO_OrderInfo_StatusCancellingAtCenter) {
//     return SvgPicture.asset('assets/images/svg/rejected_icon.svg',
//         height: 20, color: ColorConstants.red1MBKED);
//   } else {
//     return SvgPicture.asset('assets/images/svg/pending_icon.svg',
//         height: 20, width: 20, color: ColorConstants.yellow2MBKED);
//   }
// }

Order_Status_Type getOrderStatus(num code) {
  switch (code) {
    case -1:
      return Order_Status_Type.Nothing;
    case 0:
      return Order_Status_Type.Pending;
    case 1:
      return Order_Status_Type.Waiting;
    case 2:
      return Order_Status_Type.Finished;
    case 3:
      return Order_Status_Type.Rejected;
    case 4:
      return Order_Status_Type.Unknown;
    case 21:
      return Order_Status_Type.Expired;
    case 6:
      return Order_Status_Type.Cancelled;
    case 7:
      return Order_Status_Type.Partial;
    case 11:
      return Order_Status_Type.Approvalchecking;
    case 12:
      return Order_Status_Type.Need_Tobe_Approved;
    case 13:
      return Order_Status_Type.Wait_To_Active;

    // Thêm mới lúc làm cho TPS
    case 5:
      return Order_Status_Type.Submitted;
    case 22:
      return Order_Status_Type.SENDING;
    case 23:
      return Order_Status_Type.PRICE_WARNING;
    case 24:
      return Order_Status_Type.MODIFY_SENT;
    case 25:
      return Order_Status_Type.CANCEL_SENT;
    case 26:
      return Order_Status_Type.KILLED;
    case 27:
      return Order_Status_Type.PARTIALEXPIRED;
    case 28:
      return Order_Status_Type.CONDITIONAL;
    case 29:
      return Order_Status_Type.INACTIVE_CONDITIONAL;
    case 30:
      return Order_Status_Type.CONDITIONAL_ORDER_ODD_LOT;
    case 31:
      return Order_Status_Type.INACTIVE_CONDITIONAL_ORDER_ODD_LOT;
    case 32:
      return Order_Status_Type.BEALLOCATED;
    case 33:
      return Order_Status_Type.UNDEFINED;
    case 34:
      return Order_Status_Type.STOP_SENT;

    default:
      return Order_Status_Type.Nothing;
  }
}
/*
"TO_OrderInfo_StatusPendingToolTip_SC"= "Lệnh đang chờ khớp tại MSVN";
"TO_OrderInfo_StatusPendingToolTip_EX" = "Lệnh đang chờ khớp tại sàn";
"TO_OrderInfo_StatusSemiMatchedTooltip" = "Lệnh đã khớp 1 phần.";
"TO_OrderInfo_StatusMatchedTooltip" = "Lệnh đã khớp hoàn toàn";
"TO_OrderInfo_StatusSemiMatched_CancelTooltip" = "Lệnh đã khớp 1 phần và hủy phần còn lại";
"TO_OrderInfo_StatusCancelledTooltip" = "Lệnh đã được hủy";
"TO_OrderInfo_StatusRejectedTooltip" = "Lệnh bị từ chối";
"TO_OrderInfo_StatusExpiredTooltip" = "Lệnh bị hết hiệu lực";
"TO_OrderInfo_StatusNeedToBeApprovedTooltip" = "Lệnh chờ duyệt";
"TO_OrderInfo_StatusRejectCancelTooltip" = "Lệnh hủy bị từ chối";
"TO_OrderInfo_StatusChangingTooltip" = "Lệnh đang sửa";
"TO_OrderInfo_StatusChangedTooltip" = "Lệnh đã sửa";
"TO_OrderInfo_StatusChangeReiectedTooltip" = "Lệnh sửa bị từ chối";
"TO_OrderInfo_StatusApproving" = "Đang duyệt";
"TO_OrderInfo_StatusApprovingTooltip" = "Lệnh đang duyệt";
"TO_OrderInfo_StatusWaitToActive" = "Chờ kích hoạt";
"TO_OrderInfo_StatusWaitToActiveTooltip" = "Lệnh đang chờ kích hoạt";
"TO_OrderInfo_StatusRejectCancel_Matching_Tooltip" = "Hủy lệnh khớp bị từ chối";
"TO_OrderInfo_StatusPendingNight" = "Đang chờ";
"TO_OrderInfo_StatusPendingTCSCTooltip" = "Lệnh đang chờ tại CTCK";
"TO_OrderInfo_StatusSend" = "Đã chuyển";
*/

/*
"TO_OrderInfo_StatusPendingToolTip_SC" = "Order is waiting to be matched in TVS";
"TO_OrderInfo_StatusPendingToolTip_EX" ="Order is waiting to be matched in HSX, HNX";
"TO_OrderInfo_StatusSemiMatchedTooltip" = "Partial match order";
"TO_OrderInfo_StatusMatchedTooltip" = "Fully matched order";
"TO_OrderInfo_StatusSemiMatched_CancelTooltip" = "Order is matched partially and the remain is cancelled";
"TO_OrderInfo_StatusCancelledTooltip" = "Order is cancelled";
"TO_OrderInfo_StatusRejectedTooltip" = "Order is refused";
"TO_OrderInfo_StatusExpiredTooltip" = "Order is expired";
"TO_OrderInfo_StatusNeedToBeApprovedTooltip" = "Order need to be approved";
"TO_OrderInfo_StatusRejectCancelTooltip" = "Cancel order is refused";
"TO_OrderInfo_StatusChangingTooltip" = "Order is changing";
"TO_OrderInfo_StatusChangedTooltip" = "Order is changed";
"TO_OrderInfo_StatusChangeReiectedTooltip" = "Change order is refused";
"TO_OrderInfo_StatusApproving" = "Approving";
"TO_OrderInfo_StatusApprovingTooltip" = "Order is approving";
"TO_OrderInfo_StatusWaitToActive" = "Wait to active";
"TO_OrderInfo_StatusWaitToActiveTooltip" = "Order is waiting to active";
"TO_OrderInfo_StatusRejectCancel_Matching_Tooltip" = "Cancel matched order is rejected";
"TO_OrderInfo_StatusPendingNight" = "Pending";
"TO_OrderInfo_StatusPendingTCSCTooltip" = "Order is waiting at securities company";
"TO_OrderInfo_StatusSend" = "Transfered";
*/
enum Order_Status_Resource {
  // icon
  TO_OrderInfo_IconPending_SC,
  TO_OrderInfo_IconPending_EX,
  TO_OrderInfo_IconNTBA,
  TO_OrderInfo_IconRejected,
  TO_OrderInfo_IconSemiMatched,
  TO_OrderInfo_IconMatchedCancelled,
  TO_OrderInfo_IconRejectedCancelled_Matching,
  TO_OrderInfo_IconMatched,
  TO_OrderInfo_IconCancelling,
  TO_OrderInfo_IconRejectedCancel,
  TO_OrderInfo_IconCancelled,
  TO_OrderInfo_IconChanging,
  TO_OrderInfo_IconRejectedChange,
  TO_OrderInfo_IconChanged,
  TO_OrderInfo_IconSuccess,
  TO_OrderInfo_IconRejectApprove,
  TO_OrderInfo_IconPending_Sec,
  TO_OrderInfo_IconPending_Night,
  TO_OrderInfo_IconReject,
  TO_OrderInfo_IconCancelling_Center,
  TO_OrderInfo_IconSemi_Matched,
  TO_OrderInfo_IconSemi_Matched_Cancelled,
  TO_OrderInfo_IconWaiting_Match_Rejected_Cancel,
  TO_OrderInfo_IconNeed_To_Be_Approved,
  TO_OrderInfo_IconChangingOrderIcon,
  TO_OrderInfo_IconRejectedChangeOrderIcon,
  TO_OrderInfo_IconChangedOrderIcon,

  // tool tip
  TO_OrderInfo_StatusPendingToolTip_SC,
  TO_OrderInfo_StatusPendingToolTip_EX,
  TO_OrderInfo_StatusSemiMatchedTooltip,
  TO_OrderInfo_StatusMatchedTooltip,
  TO_OrderInfo_StatusSemiMatched_CancelTooltip,
  TO_OrderInfo_StatusCancelledTooltip,
  TO_OrderInfo_StatusRejectedTooltip,
  TO_OrderInfo_StatusExpiredTooltip,
  TO_OrderInfo_StatusNeedToBeApprovedTooltip,
  TO_OrderInfo_StatusRejectCancelTooltip,
  TO_OrderInfo_StatusChangingTooltip,
  TO_OrderInfo_StatusChangedTooltip,
  TO_OrderInfo_StatusChangeReiectedTooltip,
  TO_OrderInfo_StatusApproving,
  TO_OrderInfo_StatusApprovingTooltip,
  TO_OrderInfo_StatusWaitToActive,
  TO_OrderInfo_StatusWaitToActiveTooltip,
  TO_OrderInfo_StatusRejectCancel_Matching_Tooltip,

  // status
  TO_OrderInfo_StatusPending,
  TO_OrderInfo_StatusPending_EX,
  TO_OrderInfo_StatusNeedToBeApproved,
  TO_OrderInfo_StatusSemiMatched,
  TO_OrderInfo_StatusMatched,
  TO_OrderInfo_StatusSemiMatched_Cancel,
  TO_OrderInfo_StatusCancelled,
  TO_OrderInfo_StatusRejected,
  TO_OrderInfo_StatusExpired,
  TO_OrderInfo_StatusCancelling,
  TO_OrderInfo_StatusPendingNight,
  TO_OrderInfo_StatusPendingTCSCTooltip,
  TO_OrderInfo_StatusChanging,
  TO_OrderInfo_StatusSend,
  TO_OrderInfo_StatusSENDING,
  TO_OrderInfo_StatusPRICE_WARNING,
  TO_OrderInfo_StatusMODIFY_SENT,
  TO_OrderInfo_StatusCANCEL_SENT,
  TO_OrderInfo_StatusKILLED,
  TO_OrderInfo_StatusPARTIALEXPIRED,
  TO_OrderInfo_StatusCONDITIONAL,
  TO_OrderInfo_StatusINACTIVE_CONDITIONAL,
  TO_OrderInfo_StatusCONDITIONAL_ORDER_ODD_LOT,
  TO_OrderInfo_StatusINACTIVE_CONDITIONAL_ORDER_ODD_LOT,
  TO_OrderInfo_StatusBEALLOCATED,
  TO_OrderInfo_StatusUNDEFINED,
  TO_OrderInfo_StatusSTOP_SENT,
  TO_OrderInfo_StatusInactive,
  TO_OrderInfo_StatusOrderCancelled,
  TO_OrderInfo_StatusWaitingProccess,
  TO_OrderInfo_StatusSplitOrder,
  TO_OrderInfo_StatusSubmitted,

  // =====     FOS
  // status
  COO_InActiveStatus,
  COO_ActiveStatus,
  TO_OrderInfo_StatusSemiMatched_Cancel_FOS,

  // Icon
  IMG_COO_INACTIVE,
  IMG_COO_ACTIVE,

  // Tooltip
  TO_OrderInfo_StatusCancellingAtCenterTooltip,
  TO_OrderInfo_StatusCancellingAtTCSCTooltip,
  TO_OrderInfo_StatusRejectedAtTCSCTooltip,
  TO_OrderInfo_StatusChangingAtTCSCTooltip,
  TO_OrderInfo_StatusExpiry,
  TO_OrderInfo_Status_Conditional_Order_Active,
  TO_OrderInfo_Status_Conditional_Order_InActive,

  // func description() -> String {
  //     return self.rawValue.localized()
  // }
}

getTextOrderStatus(Order_Status_Resource order_status_resource) {
  print("Trang5 tha1ii: " + order_status_resource.toString());
  print("getTextOrderStatus: " + order_status_resource.toString());
  switch (order_status_resource) {
    case Order_Status_Resource.TO_OrderInfo_IconPending_SC:
      return "pending_2";
    case Order_Status_Resource.TO_OrderInfo_IconPending_EX:
      return "pending_3";
    case Order_Status_Resource.TO_OrderInfo_IconNTBA:
      return "NTBA";
    case Order_Status_Resource.TO_OrderInfo_IconRejected:
      return "rejected";
    case Order_Status_Resource.TO_OrderInfo_IconSemiMatched:
      return "semi_matched";
    case Order_Status_Resource.TO_OrderInfo_IconMatchedCancelled:
      return "matched_cancelled";
    case Order_Status_Resource.TO_OrderInfo_IconRejectedCancelled_Matching:
      return "matched_rej";
    case Order_Status_Resource.TO_OrderInfo_IconMatched:
      return "matched";
    case Order_Status_Resource.TO_OrderInfo_IconCancelling:
      return "cancelling";
    case Order_Status_Resource.TO_OrderInfo_IconRejectedCancel:
      return "rejected_cancel";
    case Order_Status_Resource.TO_OrderInfo_IconCancelled:
      return "cancelled";
    case Order_Status_Resource.TO_OrderInfo_IconChanging:
      return "Changing";
    case Order_Status_Resource.TO_OrderInfo_IconRejectedChange:
      return "RejectedChange";
    case Order_Status_Resource.TO_OrderInfo_IconChanged:
      return "Changed";
    case Order_Status_Resource.TO_OrderInfo_IconSuccess:
      return "success";
    case Order_Status_Resource.TO_OrderInfo_IconRejectApprove:
      return "NTBA-Rej";
    case Order_Status_Resource.TO_OrderInfo_IconPending_Sec:
      return "pending_sec";
    case Order_Status_Resource.TO_OrderInfo_IconPending_Night:
      return "pending";
    case Order_Status_Resource.TO_OrderInfo_IconReject:
      return "rejected_sec";
    case Order_Status_Resource.TO_OrderInfo_IconCancelling_Center:
      return "cancelling_center";
    case Order_Status_Resource.TO_OrderInfo_IconSemi_Matched:
      return "semi-matched";
    case Order_Status_Resource.TO_OrderInfo_IconSemi_Matched_Cancelled:
      return "semi-matched_cancelled";
    case Order_Status_Resource.TO_OrderInfo_IconWaiting_Match_Rejected_Cancel:
      return "waiting_match_rejected_cancel";
    case Order_Status_Resource.TO_OrderInfo_IconNeed_To_Be_Approved:
      return "need_to_be_approved";
    case Order_Status_Resource.TO_OrderInfo_IconChangingOrderIcon:
      return "ChangingOrderIcon";
    case Order_Status_Resource.TO_OrderInfo_IconRejectedChangeOrderIcon:
      return "RejectedChangeOrderIcon";
    case Order_Status_Resource.TO_OrderInfo_IconChangedOrderIcon:
      return "ChangedOrderIcon";

    // tool tip
    case Order_Status_Resource.TO_OrderInfo_StatusPendingToolTip_SC:
      return LocaleKeys.TO_OrderInfo_StatusPendingToolTip_SC.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusPendingToolTip_EX:
      return LocaleKeys.TO_OrderInfo_StatusPendingToolTip_EX.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusSemiMatchedTooltip:
      return LocaleKeys.TO_OrderInfo_StatusSemiMatchedTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusMatchedTooltip:
      return LocaleKeys.TO_OrderInfo_StatusMatchedTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusSemiMatched_CancelTooltip:
      return LocaleKeys.TO_OrderInfo_StatusSemiMatched_CancelTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusCancelledTooltip:
      return LocaleKeys.TO_OrderInfo_StatusCancelledTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusRejectedTooltip:
      return LocaleKeys.TO_OrderInfo_StatusRejectedTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusExpiredTooltip:
      return LocaleKeys.TO_OrderInfo_StatusExpiredTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusNeedToBeApprovedTooltip:
      return LocaleKeys.TO_OrderInfo_StatusNeedToBeApprovedTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusRejectCancelTooltip:
      return LocaleKeys.TO_OrderInfo_StatusRejectCancelTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusChangingTooltip:
      return LocaleKeys.TO_OrderInfo_StatusChangingTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusChangedTooltip:
      return LocaleKeys.TO_OrderInfo_StatusChangedTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusChangeReiectedTooltip:
      return LocaleKeys.TO_OrderInfo_StatusChangeReiectedTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusApproving:
      return LocaleKeys.TO_OrderInfo_StatusApproving.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusApprovingTooltip:
      return LocaleKeys.TO_OrderInfo_StatusApprovingTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusWaitToActive:
      return LocaleKeys.TO_OrderInfo_StatusWaitToActive.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusWaitToActiveTooltip:
      return LocaleKeys.TO_OrderInfo_StatusWaitToActiveTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusRejectCancel_Matching_Tooltip:
      return LocaleKeys.TO_OrderInfo_StatusRejectCancel_Matching_Tooltip.tr();
    // status
    case Order_Status_Resource.TO_OrderInfo_StatusPending:
      return LocaleKeys.TO_OrderInfo_StatusPending.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusPending_EX:
      return LocaleKeys.TO_OrderInfo_StatusPending_EX.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusNeedToBeApproved:
      return LocaleKeys.TO_OrderInfo_StatusNeedToBeApproved.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusSemiMatched:
      return LocaleKeys.TO_OrderInfo_StatusSemiMatched.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusMatched:
      return LocaleKeys.TO_OrderInfo_StatusMatched.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusSemiMatched_Cancel:
      return LocaleKeys.TO_OrderInfo_StatusSemiMatched_Cancel.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusCancelled:
      return LocaleKeys.TO_OrderInfo_StatusCancelled.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusRejected:
      return LocaleKeys.TO_OrderInfo_StatusRejected.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusExpired:
      return LocaleKeys.TO_OrderInfo_StatusExpired.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusCancelling:
      return LocaleKeys.TO_OrderInfo_StatusCancelling.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusPendingNight:
      return LocaleKeys.TO_OrderInfo_StatusPendingNight.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusPendingTCSCTooltip:
      return LocaleKeys.TO_OrderInfo_StatusPendingTCSCTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusChanging:
      return LocaleKeys.TO_OrderInfo_StatusChanging.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusSend:
      return LocaleKeys.TO_OrderInfo_StatusSend.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusSENDING:
    //   return LocaleKeys.TO_OrderInfo_StatusSENDING.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusPRICE_WARNING:
    //   return LocaleKeys.TO_OrderInfo_StatusPRICE_WARNING.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusMODIFY_SENT:
    //   return LocaleKeys.TO_OrderInfo_StatusMODIFY_SENT.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusCANCEL_SENT:
    //   return LocaleKeys.TO_OrderInfo_StatusCANCEL_SENT.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusKILLED:
    //   return LocaleKeys.TO_OrderInfo_StatusKILLED.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusPARTIALEXPIRED:
    //   return LocaleKeys.TO_OrderInfo_StatusPARTIALEXPIRED.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusCONDITIONAL:
    //   return LocaleKeys.TO_OrderInfo_StatusCONDITIONAL.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusINACTIVE_CONDITIONAL:
    //   return LocaleKeys.TO_OrderInfo_StatusINACTIVE_CONDITIONAL.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusCONDITIONAL_ORDER_ODD_LOT:
    //   return LocaleKeys.TO_OrderInfo_StatusCONDITIONAL_ORDER_ODD_LOT.tr();
    // case Order_Status_Resource
    //     .TO_OrderInfo_StatusINACTIVE_CONDITIONAL_ORDER_ODD_LOT:
    //   return LocaleKeys.TO_OrderInfo_StatusINACTIVE_CONDITIONAL_ORDER_ODD_LOT.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusBEALLOCATED:
    //   return LocaleKeys.TO_OrderInfo_StatusBEALLOCATED.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusUNDEFINED:
    //   return LocaleKeys.TO_OrderInfo_StatusUNDEFINED.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusSTOP_SENT:
    //   return LocaleKeys.TO_OrderInfo_StatusSTOP_SENT.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusInactive:
    //   return LocaleKeys.TO_OrderInfo_StatusInactive.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusOrderCancelled:
    //   return LocaleKeys.TO_OrderInfo_StatusOrderCancelled.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusWaitingProccess:
    //   return LocaleKeys.TO_OrderInfo_StatusWaitingProccess.tr();
    // case Order_Status_Resource.TO_OrderInfo_StatusSplitOrder:
    //   return LocaleKeys.TO_OrderInfo_StatusSplitOrder.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusSubmitted:
      return LocaleKeys.TO_OrderInfo_StatusSubmitted.tr();

    // :return:return===     FOS
    // status
    case Order_Status_Resource.COO_InActiveStatus:
      return LocaleKeys.COO_InActiveStatus.tr();
    case Order_Status_Resource.COO_ActiveStatus:
      return LocaleKeys.COO_ActiveStatus.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusSemiMatched_Cancel_FOS:
      return LocaleKeys.TO_OrderInfo_StatusSemiMatched_Cancel_FOS.tr();

    // Icon
    case Order_Status_Resource.IMG_COO_INACTIVE:
      return LocaleKeys.COO_InActiveStatus.tr();
    case Order_Status_Resource.IMG_COO_ACTIVE:
      return LocaleKeys.COO_ActiveStatus.tr();

    // Tooltip
    case Order_Status_Resource.TO_OrderInfo_StatusCancellingAtCenterTooltip:
      return LocaleKeys.TO_OrderInfo_StatusCancellingAtCenterTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusCancellingAtTCSCTooltip:
      return LocaleKeys.TO_OrderInfo_StatusCancellingAtTCSCTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusRejectedAtTCSCTooltip:
      return LocaleKeys.TO_OrderInfo_StatusRejectedAtTCSCTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusChangingAtTCSCTooltip:
      return LocaleKeys.TO_OrderInfo_StatusChangingAtTCSCTooltip.tr();
    case Order_Status_Resource.TO_OrderInfo_StatusExpiry:
      return LocaleKeys.TO_OrderInfo_StatusExpiry.tr();
    case Order_Status_Resource.TO_OrderInfo_Status_Conditional_Order_Active:
      return LocaleKeys.TO_OrderInfo_Status_Conditional_Order_Active.tr();
    case Order_Status_Resource.TO_OrderInfo_Status_Conditional_Order_InActive:
      return LocaleKeys.TO_OrderInfo_Status_Conditional_Order_InActive.tr();
      break;
    default:
  }
}

extension StringX on Order_Status_Resource {
  /*String getFirstChar() {
        return (this[0] ?? "").toLowerCase();
    }*/
  String description() {
    print("getTextOrderStatus: " + this.toString());
    switch (this) {
      case Order_Status_Resource.TO_OrderInfo_IconPending_SC:
        return "pending_0_2";
      case Order_Status_Resource.TO_OrderInfo_IconPending_EX:
        return "pending_3";
      case Order_Status_Resource.TO_OrderInfo_IconNTBA:
        return "NTBA";
      case Order_Status_Resource.TO_OrderInfo_IconRejected:
        return LocaleKeys.rejected.tr();
      case Order_Status_Resource.TO_OrderInfo_IconSemiMatched:
        return "semi_matched";
      case Order_Status_Resource.TO_OrderInfo_IconMatchedCancelled:
        return "matched_cancelled";
      case Order_Status_Resource.TO_OrderInfo_IconRejectedCancelled_Matching:
        return "matched_rej";
      case Order_Status_Resource.TO_OrderInfo_IconMatched:
        return "matched";
      case Order_Status_Resource.TO_OrderInfo_IconCancelling:
        return "cancelling";
      case Order_Status_Resource.TO_OrderInfo_IconRejectedCancel:
        return "rejected_cancel";
      case Order_Status_Resource.TO_OrderInfo_IconCancelled:
        return "cancelled";
      case Order_Status_Resource.TO_OrderInfo_IconChanging:
        return "Changing";
      case Order_Status_Resource.TO_OrderInfo_IconRejectedChange:
        return "RejectedChange";
      case Order_Status_Resource.TO_OrderInfo_IconChanged:
        return "Changed";
      case Order_Status_Resource.TO_OrderInfo_IconSuccess:
        return "success";
      case Order_Status_Resource.TO_OrderInfo_IconRejectApprove:
        return "NTBA-Rej";
      case Order_Status_Resource.TO_OrderInfo_IconPending_Sec:
        return "pending_sec";
      case Order_Status_Resource.TO_OrderInfo_IconPending_Night:
        return "pending";
      case Order_Status_Resource.TO_OrderInfo_IconReject:
        return "rejected_sec";
      case Order_Status_Resource.TO_OrderInfo_IconCancelling_Center:
        return "cancelling_center";
      case Order_Status_Resource.TO_OrderInfo_IconSemi_Matched:
        return "semi-matched";
      case Order_Status_Resource.TO_OrderInfo_IconSemi_Matched_Cancelled:
        return "semi-matched_cancelled";
      case Order_Status_Resource.TO_OrderInfo_IconWaiting_Match_Rejected_Cancel:
        return "waiting_match_rejected_cancel";
      case Order_Status_Resource.TO_OrderInfo_IconNeed_To_Be_Approved:
        return "need_to_be_approved";
      case Order_Status_Resource.TO_OrderInfo_IconChangingOrderIcon:
        return "ChangingOrderIcon";
      case Order_Status_Resource.TO_OrderInfo_IconRejectedChangeOrderIcon:
        return "RejectedChangeOrderIcon";
      case Order_Status_Resource.TO_OrderInfo_IconChangedOrderIcon:
        return "ChangedOrderIcon";

      // tool tip
      case Order_Status_Resource.TO_OrderInfo_StatusPendingToolTip_SC:
        return LocaleKeys.TO_OrderInfo_StatusPendingToolTip_SC.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusPendingToolTip_EX:
        return LocaleKeys.TO_OrderInfo_StatusPendingToolTip_EX.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusSemiMatchedTooltip:
        return LocaleKeys.TO_OrderInfo_StatusSemiMatchedTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusMatchedTooltip:
        return LocaleKeys.TO_OrderInfo_StatusMatchedTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusSemiMatched_CancelTooltip:
        return LocaleKeys.TO_OrderInfo_StatusSemiMatched_CancelTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusCancelledTooltip:
        return LocaleKeys.TO_OrderInfo_StatusCancelledTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusRejectedTooltip:
        return LocaleKeys.TO_OrderInfo_StatusRejectedTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusExpiredTooltip:
        return LocaleKeys.TO_OrderInfo_StatusExpiredTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusNeedToBeApprovedTooltip:
        return LocaleKeys.TO_OrderInfo_StatusNeedToBeApprovedTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusRejectCancelTooltip:
        return LocaleKeys.TO_OrderInfo_StatusRejectCancelTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusChangingTooltip:
        return LocaleKeys.TO_OrderInfo_StatusChangingTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusChangedTooltip:
        return LocaleKeys.TO_OrderInfo_StatusChangedTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusChangeReiectedTooltip:
        return LocaleKeys.TO_OrderInfo_StatusChangeReiectedTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusApproving:
        return LocaleKeys.TO_OrderInfo_StatusApproving.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusApprovingTooltip:
        return LocaleKeys.TO_OrderInfo_StatusApprovingTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusWaitToActive:
        return LocaleKeys.TO_OrderInfo_StatusWaitToActive.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusWaitToActiveTooltip:
        return LocaleKeys.TO_OrderInfo_StatusWaitToActiveTooltip.tr();
      case Order_Status_Resource
          .TO_OrderInfo_StatusRejectCancel_Matching_Tooltip:
        return LocaleKeys.TO_OrderInfo_StatusRejectCancel_Matching_Tooltip.tr();
      // status
      case Order_Status_Resource.TO_OrderInfo_StatusPending:
        return LocaleKeys.TO_OrderInfo_StatusPending.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusPending_EX:
        return LocaleKeys.TO_OrderInfo_StatusPending_EX.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusNeedToBeApproved:
        return LocaleKeys.TO_OrderInfo_StatusNeedToBeApproved.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusSemiMatched:
        return LocaleKeys.TO_OrderInfo_StatusSemiMatched.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusMatched:
        return LocaleKeys.TO_OrderInfo_StatusMatched.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusSemiMatched_Cancel:
        return LocaleKeys.TO_OrderInfo_StatusSemiMatched_Cancel.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusCancelled:
        return LocaleKeys.TO_OrderInfo_StatusCancelled.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusRejected:
        return LocaleKeys.TO_OrderInfo_StatusRejected.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusExpired:
        return LocaleKeys.TO_OrderInfo_StatusExpired.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusCancelling:
        return LocaleKeys.TO_OrderInfo_StatusCancelling.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusPendingNight:
        return LocaleKeys.TO_OrderInfo_StatusPendingNight.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusPendingTCSCTooltip:
        return LocaleKeys.TO_OrderInfo_StatusPendingTCSCTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusChanging:
        return LocaleKeys.TO_OrderInfo_StatusChanging.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusSend:
        return LocaleKeys.TO_OrderInfo_StatusSend.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusSENDING:
      //   return LocaleKeys.TO_OrderInfo_StatusSENDING.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusPRICE_WARNING:
      //   return LocaleKeys.TO_OrderInfo_StatusPRICE_WARNING.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusMODIFY_SENT:
      //   return LocaleKeys.TO_OrderInfo_StatusMODIFY_SENT.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusCANCEL_SENT:
      //   return LocaleKeys.TO_OrderInfo_StatusCANCEL_SENT.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusKILLED:
      //   return LocaleKeys.TO_OrderInfo_StatusKILLED.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusPARTIALEXPIRED:
      //   return LocaleKeys.TO_OrderInfo_StatusPARTIALEXPIRED.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusCONDITIONAL:
      //   return LocaleKeys.TO_OrderInfo_StatusCONDITIONAL.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusINACTIVE_CONDITIONAL:
      //   return LocaleKeys.TO_OrderInfo_StatusINACTIVE_CONDITIONAL.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusCONDITIONAL_ORDER_ODD_LOT:
      //   return LocaleKeys.TO_OrderInfo_StatusCONDITIONAL_ORDER_ODD_LOT.tr();
      // case Order_Status_Resource
      //     .TO_OrderInfo_StatusINACTIVE_CONDITIONAL_ORDER_ODD_LOT:
      //   return LocaleKeys.TO_OrderInfo_StatusINACTIVE_CONDITIONAL_ORDER_ODD_LOT.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusBEALLOCATED:
      //   return LocaleKeys.TO_OrderInfo_StatusBEALLOCATED.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusUNDEFINED:
      //   return LocaleKeys.TO_OrderInfo_StatusUNDEFINED.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusSTOP_SENT:
      //   return LocaleKeys.TO_OrderInfo_StatusSTOP_SENT.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusInactive:
      //   return LocaleKeys.TO_OrderInfo_StatusInactive.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusOrderCancelled:
      //   return LocaleKeys.TO_OrderInfo_StatusOrderCancelled.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusWaitingProccess:
      //   return LocaleKeys.TO_OrderInfo_StatusWaitingProccess.tr();
      // case Order_Status_Resource.TO_OrderInfo_StatusSplitOrder:
      //   return LocaleKeys.TO_OrderInfo_StatusSplitOrder.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusSubmitted:
        return LocaleKeys.TO_OrderInfo_StatusSubmitted.tr();

      // :return:return===     FOS
      // status
      case Order_Status_Resource.COO_InActiveStatus:
        return LocaleKeys.COO_InActiveStatus.tr();
      case Order_Status_Resource.COO_ActiveStatus:
        return LocaleKeys.COO_ActiveStatus.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusSemiMatched_Cancel_FOS:
        return LocaleKeys.TO_OrderInfo_StatusSemiMatched_Cancel_FOS.tr();

      // Icon
      case Order_Status_Resource.IMG_COO_INACTIVE:
        return LocaleKeys.COO_InActiveStatus.tr();
      case Order_Status_Resource.IMG_COO_ACTIVE:
        return LocaleKeys.COO_ActiveStatus.tr();

      // Tooltip
      case Order_Status_Resource.TO_OrderInfo_StatusCancellingAtCenterTooltip:
        return LocaleKeys.TO_OrderInfo_StatusCancellingAtCenterTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusCancellingAtTCSCTooltip:
        return LocaleKeys.TO_OrderInfo_StatusCancellingAtTCSCTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusRejectedAtTCSCTooltip:
        return LocaleKeys.TO_OrderInfo_StatusRejectedAtTCSCTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusChangingAtTCSCTooltip:
        return LocaleKeys.TO_OrderInfo_StatusChangingAtTCSCTooltip.tr();
      case Order_Status_Resource.TO_OrderInfo_StatusExpiry:
        return LocaleKeys.TO_OrderInfo_StatusExpiry.tr();
      case Order_Status_Resource.TO_OrderInfo_Status_Conditional_Order_Active:
        return LocaleKeys.TO_OrderInfo_Status_Conditional_Order_Active.tr();
      case Order_Status_Resource.TO_OrderInfo_Status_Conditional_Order_InActive:
        return LocaleKeys.TO_OrderInfo_Status_Conditional_Order_InActive.tr();
      default:
        return "";
    }
  }
}

class StatusOrder {
  Color? statusColorType;
  String? statusText;
  Widget? statusIcon;
  String? statusTooltip;
  String? statusDetail;
  StatusOrder(
      {this.statusColorType,
      this.statusText,
      this.statusIcon,
      this.statusTooltip,
      this.statusDetail});
}

StatusOrder processOrderStatus(
    num approvalStatus,
    num orderStatus,
    String orderRejectReason,
    num cancelledVolume,
    num volume,
    num sourceID,
    num matchedVolume,
    num cancelStatus,
    num changeStatus) {
  // statusColorType = .none;

  Color? statusColorType;
  String? statusText;
  Widget? statusIcon;
  String? statusTooltip;
  String? statusDetail;
  var orderStatusType = getOrderStatus(orderStatus);
  print("processOrderStatus: orderStatus " + orderStatusType.toString());
  if (orderStatusType == Order_Status_Type.Wait_To_Active) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusWaitToActive.description();
    // statusIcon = Order_Status_Resource.TO_OrderInfo_IconPending_SC.rawValue;
    statusIcon = SvgPicture.asset('assets/images/svg/pending_icon.svg',
        height: 20, color: ColorConstants.yellow2MBKED);
    statusTooltip = Order_Status_Resource.TO_OrderInfo_StatusWaitToActiveTooltip
        .description();
  } else if (orderStatusType == Order_Status_Type.Pending ||
      orderStatusType == Order_Status_Type.Waiting) {
    statusText = Order_Status_Resource.TO_OrderInfo_StatusPending.description();

    if (sourceID < 3) {
      statusColorType = ColorConstants().yellow2MBKE;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusPending.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconPending_SC.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/pending_icon.svg',
          height: 20, color: ColorConstants.yellow2MBKED);
      statusTooltip = Order_Status_Resource.TO_OrderInfo_StatusPendingToolTip_SC
          .description();
    } else {
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusPending_EX.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconPending_EX.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/pending_icon.svg',
          height: 20, color: ColorConstants.yellow2MBKED);
      statusTooltip = Order_Status_Resource.TO_OrderInfo_StatusPendingToolTip_EX
          .description();
    }

    if (matchedVolume >= volume) {
      //Khop het
      statusColorType = ColorConstants.green1MBKED;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusMatched.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconMatched.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/matched_icon.svg',
          height: 20, color: ColorConstants.green1MBKED);
      statusTooltip =
          Order_Status_Resource.TO_OrderInfo_StatusMatchedTooltip.description();
    } else if (matchedVolume > 0) {
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusSemiMatched.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconSemiMatched.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/semi_matched.svg',
          height: 20, color: ColorConstants.green1MBKED);
      statusTooltip = Order_Status_Resource
          .TO_OrderInfo_StatusSemiMatchedTooltip.description();
    }
  } else if (orderStatusType == Order_Status_Type.Finished) {
    //Lenh da hoan tat: Khop het/Huy het/Khop 1 phan Huy 1 phan

    if (orderRejectReason != "-1" &&
        orderRejectReason != "0" &&
        orderRejectReason != "" &&
        cancelledVolume >= volume) {
      //region ticket INNO-18800
      statusColorType = ColorConstants.red1MBKED;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusCancelled.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconCancelled.rawValue;
      statusIcon = SvgPicture.asset(
        'assets/images/svg/canceled_icon.svg',
        height: 20,
        color: ColorConstants.red1MBKED,
      );
      statusTooltip = Order_Status_Resource.TO_OrderInfo_StatusCancelledTooltip
          .description();

      if (sourceID == 2) {
        //ord.StatusDetail = Lấy mã lỗi ECS theo OrderRejectReason
        statusDetail = getCodeECS(num.parse(orderRejectReason));
        ;
      } else {
        //ord.StatusDetail = Lấy mã lỗi RCC theo OrderRejectReason
        statusDetail = getCodeECS(num.parse(orderRejectReason));
        ;
      }
    } else if (cancelStatus == 3 && matchedVolume == volume) {
      // truong hop huy khop bi tu choi //Huy khop bi tu choi => lenh thoa thuan khop

      statusColorType = ColorConstants.green1MBKED;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusMatched.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconRejectedCancelled_Matching.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/matched_icon.svg',
          height: 20, color: ColorConstants.green1MBKED);
      statusTooltip = Order_Status_Resource
          .TO_OrderInfo_StatusRejectCancel_Matching_Tooltip.description();
      //  statusDetail = errorReason;
      return StatusOrder(
          statusColorType: statusColorType,
          statusText: statusText,
          statusIcon: statusIcon,
          statusTooltip: statusTooltip,
          statusDetail: statusDetail);
    } else if (matchedVolume > 0 && cancelledVolume > 0) {
      //Khop 1 phan Huy 1 phan - hoan tat
      statusColorType = ColorConstants.green1MBKED;
      statusText = Order_Status_Resource.TO_OrderInfo_StatusSemiMatched_Cancel
          .description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconMatchedCancelled.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/matched_icon.svg',
          height: 20, color: ColorConstants.green1MBKED);
      statusTooltip = Order_Status_Resource
          .TO_OrderInfo_StatusSemiMatched_CancelTooltip.description();
    } else if (matchedVolume == volume) {
      statusColorType = ColorConstants.green1MBKED;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusMatched.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconMatched.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/matched_icon.svg',
          height: 20, color: ColorConstants.green1MBKED);
      statusTooltip =
          Order_Status_Resource.TO_OrderInfo_StatusMatchedTooltip.description();
    } else if (cancelledVolume == volume) {
      statusColorType = ColorConstants.red1MBKED;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusCancelled.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconCancelled.rawValue;
      statusIcon = SvgPicture.asset(
        'assets/images/svg/canceled_icon.svg',
        height: 20,
        color: ColorConstants.red1MBKED,
      );
      statusTooltip = Order_Status_Resource.TO_OrderInfo_StatusCancelledTooltip
          .description();
    } else {
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusSemiMatched.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconSemiMatched.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/matched_icon.svg',
          height: 20, color: ColorConstants.green1MBKED);
      statusTooltip = Order_Status_Resource
          .TO_OrderInfo_StatusSemiMatchedTooltip.description();
    }
  } else if (orderStatusType == Order_Status_Type.Rejected) {
    //Lenh bi tu choi

    statusColorType = ColorConstants.red1MBKED;
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusRejected.description();
    // statusIcon = Order_Status_Resource.TO_OrderInfo_IconRejected.rawValue;
    statusIcon = SvgPicture.asset('assets/images/svg/rejected_icon.svg',
        height: 20, color: ColorConstants.red1MBKED);
    statusTooltip =
        Order_Status_Resource.TO_OrderInfo_StatusRejectedTooltip.description();
    //  statusDetail = errorReason;

    if (
        // !orderRejectReason.isEmpty &&
        orderRejectReason != "-1" && orderRejectReason != "0") {
      if (sourceID == 2) {
        // Lấy mã lỗi ECS theo OrderRejectReason
        statusDetail = getCodeECS(num.parse(orderRejectReason));
        ;
      } else {
        // if(errorReason.isEmpty) {
        //     // Lấy mã lỗi RCC theo OrderRejectReason
        //     // statusDetail = Utils.getErrorStringWithPartnerCode(orderRejectReason);
        //     statusDetail = resCodeTranfer(orderRejectReason);
        // }
      }
    }

    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.Expired) {
    //Lenh het hieu luc do bi sua

    if (matchedVolume > 0 && matchedVolume < volume) {
      //Khop 1 phan expired 1 phan
      statusColorType = ColorConstants.red1MBKED;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusSemiMatched.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconSemiMatched.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/semi_matched.svg',
          height: 20, color: ColorConstants.green1MBKED);
      statusTooltip = Order_Status_Resource
          .TO_OrderInfo_StatusSemiMatchedTooltip.description();
    } else if (matchedVolume == volume) {
      statusColorType = ColorConstants.green1MBKED;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusMatched.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconMatched.rawValue;
      statusIcon = SvgPicture.asset('assets/images/svg/matched_icon.svg',
          height: 20, color: ColorConstants.green1MBKED);
      statusTooltip =
          Order_Status_Resource.TO_OrderInfo_StatusMatchedTooltip.description();
    } else if (cancelledVolume == volume) {
      statusColorType = ColorConstants.red1MBKED;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusCancelled.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconCancelled.rawValue;
      statusIcon = SvgPicture.asset(
        'assets/images/svg/canceled_icon.svg',
        height: 20,
        color: ColorConstants.red1MBKED,
      );
      statusTooltip = Order_Status_Resource.TO_OrderInfo_StatusCancelledTooltip
          .description();
    } else {
      //Lenh het hieu luc
      statusColorType = ColorConstants.red1MBKED;
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusExpired.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconCancelled.rawValue;
      statusIcon = SvgPicture.asset(
        'assets/images/svg/rejected_icon.svg',
        height: 20,
        color: ColorConstants.red1MBKED,
      );
      statusTooltip =
          Order_Status_Resource.TO_OrderInfo_StatusExpiredTooltip.description();
    }
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.Need_Tobe_Approved) {
    // Chờ duyệt

    if (approvalStatus == 0) {
      statusText = Order_Status_Resource.TO_OrderInfo_StatusNeedToBeApproved
          .description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconNTBA.rawValue;
      statusIcon = SvgPicture.asset(
        'assets/images/svg/rejected_icon.svg',
        height: 20,
        color: ColorConstants.red1MBKED,
      );
      statusTooltip = Order_Status_Resource
          .TO_OrderInfo_StatusNeedToBeApprovedTooltip.description();
      return StatusOrder(
          statusColorType: statusColorType,
          statusText: statusText,
          statusIcon: statusIcon,
          statusTooltip: statusTooltip,
          statusDetail: statusDetail);
    } else if (approvalStatus == 1) {
      // Đang duyệt

      //Giữ luôn icon chỉ thay đổi text
      statusText =
          Order_Status_Resource.TO_OrderInfo_StatusApproving.description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconNTBA.rawValue;
      statusIcon = SvgPicture.asset(
        'assets/images/svg/rejected_icon.svg',
        height: 20,
        color: ColorConstants.red1MBKED,
      );
      statusTooltip = Order_Status_Resource.TO_OrderInfo_StatusApprovingTooltip
          .description();
      return StatusOrder(
          statusColorType: statusColorType,
          statusText: statusText,
          statusIcon: statusIcon,
          statusTooltip: statusTooltip,
          statusDetail: statusDetail);
    } else if (approvalStatus == 2) {
      //Duyệt thành công, orderStatus trở về lệnh thường rồi //nên trường hợp này sẽ không vào
      return StatusOrder(
          statusColorType: statusColorType,
          statusText: statusText,
          statusIcon: statusIcon,
          statusTooltip: statusTooltip,
          statusDetail: statusDetail);
    } else if (approvalStatus == 3) {
      //Giữ luôn text chỉ thay đổi icon

      statusText = Order_Status_Resource.TO_OrderInfo_StatusNeedToBeApproved
          .description();
      // statusIcon = Order_Status_Resource.TO_OrderInfo_IconRejectApprove.rawValue;
      statusIcon = SvgPicture.asset(
        'assets/images/svg/rejected_icon.svg',
        height: 20,
        color: ColorConstants.red1MBKED,
      );
      statusTooltip = Order_Status_Resource.TO_OrderInfo_StatusNeedToBeApproved
          .description();
      //  statusDetail = errorReason;
      return StatusOrder(
          statusColorType: statusColorType,
          statusText: statusText,
          statusIcon: statusIcon,
          statusTooltip: statusTooltip,
          statusDetail: statusDetail);
    }
  } else if (orderStatusType == Order_Status_Type.SENDING) {
    statusText = Order_Status_Resource.TO_OrderInfo_StatusSENDING.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.PRICE_WARNING) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusPRICE_WARNING.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.MODIFY_SENT) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusMODIFY_SENT.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.CANCEL_SENT) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusCANCEL_SENT.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.KILLED) {
    statusText = Order_Status_Resource.TO_OrderInfo_StatusKILLED.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.PARTIALEXPIRED) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusPARTIALEXPIRED.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.CONDITIONAL) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusCONDITIONAL.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.INACTIVE_CONDITIONAL) {
    statusText = Order_Status_Resource.TO_OrderInfo_StatusINACTIVE_CONDITIONAL
        .description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.CONDITIONAL_ORDER_ODD_LOT) {
    statusText = Order_Status_Resource
        .TO_OrderInfo_StatusCONDITIONAL_ORDER_ODD_LOT.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType ==
      Order_Status_Type.INACTIVE_CONDITIONAL_ORDER_ODD_LOT) {
    statusText = Order_Status_Resource
        .TO_OrderInfo_StatusINACTIVE_CONDITIONAL_ORDER_ODD_LOT.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.BEALLOCATED) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusBEALLOCATED.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.UNDEFINED) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusUNDEFINED.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.STOP_SENT) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusSTOP_SENT.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (orderStatusType == Order_Status_Type.Submitted) {
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusSubmitted.description();
    // statusIcon = "";
    statusTooltip = "";
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else {
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  }
  // End check status enum

  if (cancelStatus == 0 || cancelStatus == 1) {
    // StatusText da đc mapping o tren
    statusColorType = ColorConstants.yellow2MBKED;
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusCancelling.description();
    // statusIcon = Order_Status_Resource.TO_OrderInfo_IconCancelling.rawValue;
    statusIcon = SvgPicture.asset(
      'assets/images/svg/rejected_icon.svg',
      height: 20,
      color: ColorConstants.red1MBKED,
    );
    statusTooltip =
        Order_Status_Resource.TO_OrderInfo_StatusCancelling.description();
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (cancelStatus == 3) {
    //Huy bi tu choi
    // StatusText da đc mapping o tren
    // statusIcon = Order_Status_Resource.TO_OrderInfo_IconRejectedCancel.rawValue;
    statusIcon = SvgPicture.asset(
      'assets/images/svg/rejected_icon.svg',
      height: 20,
      color: ColorConstants.red1MBKED,
    );
    statusTooltip = Order_Status_Resource.TO_OrderInfo_StatusRejectCancelTooltip
        .description();
    //  statusDetail = errorReason;
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  }

  if (changeStatus == 0 || changeStatus == 1) {
    statusColorType = ColorConstants.yellow2MBKED;
    statusText =
        Order_Status_Resource.TO_OrderInfo_StatusChanging.description();
    // statusIcon = Order_Status_Resource.TO_OrderInfo_IconChanging.rawValue;
    statusIcon = SvgPicture.asset(
      'assets/images/svg/rejected_icon.svg',
      height: 20,
      color: ColorConstants.red1MBKED,
    );
    statusTooltip =
        Order_Status_Resource.TO_OrderInfo_StatusChangingTooltip.description();
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  } else if (changeStatus == 2) {
    // statusIcon = Order_Status_Resource.TO_OrderInfo_IconChanged.rawValue;
    statusIcon = SvgPicture.asset(
      'assets/images/svg/rejected_icon.svg',
      height: 20,
      color: ColorConstants.red1MBKED,
    );
    statusTooltip =
        Order_Status_Resource.TO_OrderInfo_StatusChangedTooltip.description();
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  }
  // else if (changeStatus == 3) {
  //   statusIcon = SvgPicture.asset(
  //     'assets/images/svg/rejected_icon.svg',
  //     height: 20,
  //     color:Colors.blue
  //   );
  //   // statusIcon = Order_Status_Resource.TO_OrderInfo_IconRejectedChange.rawValue;
  //   statusTooltip = Order_Status_Resource
  //       .TO_OrderInfo_StatusChangeReiectedTooltip.description();

  //   // if(!errorReason.isEmpty)
  //   // {
  //   //   //  statusDetail = errorReason;
  //   // }
  //   // else
  //   // {
  //   //     if(changeRejReason != "-1" && sourceID == 2)
  //   //     {
  //   //         // mã lỗi ECS
  //   //         statusDetail = resCodeTranfer(changeRejReason);
  //   //     }
  //   //     else if(changeRejReason != "-1" && sourceID != 2)
  //   //     {
  //   //         // mã lỗi RCC
  //   //         statusDetail = Utils.getErrorStringWithPartnerCode(changeRejReason);
  //   //     }
  //   //     else
  //   //     {
  //   //       //  statusDetail = errorReason;
  //   //     }
  //   // }

  //   return StatusOrder(
  //       statusColorType: statusColorType,
  //       statusText: statusText,
  //       statusIcon: statusIcon,
  //       statusTooltip: statusTooltip,
  //       statusDetail: statusDetail);

  // }
  else {
    return StatusOrder(
        statusColorType: statusColorType,
        statusText: statusText,
        statusIcon: statusIcon,
        statusTooltip: statusTooltip,
        statusDetail: statusDetail);
  }
}
