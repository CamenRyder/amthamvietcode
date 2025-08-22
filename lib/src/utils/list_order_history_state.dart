import 'package:flutter/material.dart';

bool isDarkMode = true;
int indexOrderHistory = -1;
int indextBondTrading = -1;
int indexDetailOrder = -1;
int indexConditionOrder = -1;
int indexAgreementOrder = -1;

class ListOrderHistoryState extends ChangeNotifier {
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

  Future<void> updateIndexBondTrading(int indexItem) async {
    if (indexItem == indextBondTrading) {
      indextBondTrading = -1;
    } else {
      indextBondTrading = indexItem;
    }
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
}
