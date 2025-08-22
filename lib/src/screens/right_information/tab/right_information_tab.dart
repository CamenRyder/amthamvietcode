import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/right_information/model/right_information_model.dart';
import 'package:msvn/src/screens/right_information/widget/right_information_item.dart';

class RightInformationTab extends StatefulWidget {
  List<RightInformationModel> listRightInformationModel;
  RightInformationTab({super.key, required this.listRightInformationModel});

  @override
  State<RightInformationTab> createState() => _RightInformationTabState();
}

class _RightInformationTabState extends State<RightInformationTab> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              return RightInformationItem(
                index: index,
                rightInformationModel: widget.listRightInformationModel[index],
              );
            },
            childCount: widget.listRightInformationModel.length,
          ),
        ),
      ],
    );
  }
}
