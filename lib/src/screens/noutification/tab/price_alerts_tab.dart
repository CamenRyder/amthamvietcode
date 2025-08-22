import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:msvn/src/screens/noutification/model/notification_model.dart';
import 'package:msvn/src/screens/noutification/widget/noutification_item.dart';

class PriceAlertsTab extends StatefulWidget {
  const PriceAlertsTab({super.key});

  @override
  State<PriceAlertsTab> createState() => _PriceAlertsTabState();
}

class _PriceAlertsTabState extends State<PriceAlertsTab> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: listPriceScene.length,
        itemBuilder: (BuildContext context, index) {
          return NoutificationItem(
              onTap: () {
                setState(() {
                  listPriceScene[index].viewed = !listPriceScene[index].viewed;
                });
              },
              notificationModel: listPriceScene[index]);
        });
  }
}
