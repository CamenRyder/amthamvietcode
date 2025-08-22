import 'package:flutter/material.dart';
import 'package:msvn/src/screens/noutification/model/notification_model.dart';
import 'package:msvn/src/screens/noutification/widget/noutification_item.dart';

class NoutificationMBKETab extends StatefulWidget {
  const NoutificationMBKETab({super.key});

  @override
  State<NoutificationMBKETab> createState() => _NoutificationMBKETabState();
}

class _NoutificationMBKETabState extends State<NoutificationMBKETab> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: listNotification.length,
        itemBuilder: (BuildContext context, index) {
          return NoutificationItem(
              onTap: () {
                setState(() {
                  listNotification[index].viewed =
                      !listNotification[index].viewed;
                });
              },
              notificationModel: listNotification[index]);
        });
  }
}
