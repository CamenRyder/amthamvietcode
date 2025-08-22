import 'package:flutter/material.dart';

bool isDarkMode = true;
int indexOrderHistory = -1;
int indexConditionOrder = -1;
int indexAgreementOrder = -1;
int indexDetailOrder = -1;
int indexTradingHistory = -1;
int indexStock = -1;
int indexDeptCard = -1;
int indexDeptPaymentCard = -1;
int indexDeptAdvaced = -1;

class IndexListState extends ChangeNotifier {
  Future<void> updateIndexOrderHistory(int indexItem) async {
    if (indexItem == indexOrderHistory) {
      indexOrderHistory = -1;
    } else {
      indexOrderHistory = indexItem;
    }
    print(indexOrderHistory);
    notifyListeners();
  }

  Future<void> updateIndexConditionOrder(int indexItem) async {
    if (indexItem == indexConditionOrder) {
      indexConditionOrder = -1;
    } else {
      indexConditionOrder = indexItem;
    }
    print(indexConditionOrder);
    notifyListeners();
  }

  Future<void> updateIndexAgreementOrder(int indexItem) async {
    if (indexItem == indexAgreementOrder) {
      indexAgreementOrder = -1;
    } else {
      indexAgreementOrder = indexItem;
    }
    print(indexAgreementOrder);
    notifyListeners();
  }

  Future<void> updateIndexDetailOrder(int indexItem) async {
    if (indexItem == indexDetailOrder) {
      indexDetailOrder = -1;
    } else {
      indexDetailOrder = indexItem;
    }
    print(indexDetailOrder);
    notifyListeners();
  }

  Future<void> updateIndexTradingHistory(int indexItem) async {
    if (indexItem == indexTradingHistory) {
      indexTradingHistory = -1;
    } else {
      indexTradingHistory = indexItem;
    }
    notifyListeners();
  }

  Future<void> updateIndexStock(int indexItem) async {
    if (indexItem == indexStock) {
      indexStock = -1;
    } else {
      indexStock = indexItem;
    }
    notifyListeners();
  }

  Future<void> updateIndexDeptCard(int indexItem) async {
    if (indexItem == indexDeptCard) {
      indexDeptCard = -1;
    } else {
      indexDeptCard = indexItem;
    }
    notifyListeners();
  }

  Future<void> updateIndexDeptPaymentCard(int indexItem) async {
    if (indexItem == indexDeptPaymentCard) {
      indexDeptPaymentCard = -1;
    } else {
      indexDeptPaymentCard = indexItem;
    }
    notifyListeners();
  }

  Future<void> updateIndexDeptAdvanced(int indexItem) async {
    if (indexItem == indexDeptAdvaced) {
      indexDeptAdvaced = -1;
    } else {
      indexDeptAdvaced = indexItem;
    }
    notifyListeners();
  }
}
