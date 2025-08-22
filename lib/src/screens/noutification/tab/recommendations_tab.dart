import 'package:flutter/material.dart';
import 'package:msvn/src/screens/noutification/model/notification_model.dart';
import 'package:msvn/src/screens/noutification/widget/noutification_item.dart';

class RecommendationsTab extends StatefulWidget {
  const RecommendationsTab({super.key});

  @override
  State<RecommendationsTab> createState() => _RecommendationsTabState();
}

class _RecommendationsTabState extends State<RecommendationsTab> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: listRecommendations.length,
        itemBuilder: (BuildContext context, index) {
          return NoutificationItem(
              onTap: () {
                setState(() {
                  listRecommendations[index].viewed =
                      !listRecommendations[index].viewed;
                });
              },
              notificationModel: listRecommendations[index]);
        });
  }
}
