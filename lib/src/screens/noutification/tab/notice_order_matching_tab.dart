import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:msvn/src/screens/noutification/model/notification_model.dart';
import 'package:msvn/src/screens/noutification/widget/noutification_item.dart';

class NoticeOrderMatching extends StatefulWidget {
  const NoticeOrderMatching({super.key});

  @override
  State<NoticeOrderMatching> createState() => _NoticeOrderMatchingState();
}

class _NoticeOrderMatchingState extends State<NoticeOrderMatching> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: listOrderMatchingNotice.length,
        itemBuilder: (BuildContext context, index) {
          return NoutificationItem(
              onTap: () {
                setState(() {
                  listOrderMatchingNotice[index].viewed =
                      !listOrderMatchingNotice[index].viewed;
                });
              },
              notificationModel: listOrderMatchingNotice[index]);
        });
  }
}
