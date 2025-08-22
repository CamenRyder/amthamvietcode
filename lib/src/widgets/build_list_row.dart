import 'package:flutter/material.dart';

import '../../../../main.dart';

class BuildListRow extends StatelessWidget {
  BuildListRow({
    Key? key,
    required this.data,
  }) : super(key: key);
  final List<dynamic> data;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 10,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List<Widget>.generate(5, (index) {
          return Container(
            margin: EdgeInsets.all(10),
            height: 50,
            color: Colors.red,
            child: Row(
              children: [
                // Expanded(
                //   flex: 1,
                //   child: Text(
                //     title,
                //     style: GlobalStyles.normalStyle.copyWith(
                //       fontSize: 16,
                //       color: ColorConstants().grey15MBKE,
                //     ),
                //     softWrap: true,
                //   ),
                // ),
                // Expanded(
                //   flex: 1,
                //   child: Text(
                //     text,
                //     style: GlobalStyles.normalStyle.copyWith(
                //       fontSize: 16,
                //       color: Theme.of(context).primaryColorDark,
                //     ),
                //     textAlign: TextAlign.end,
                //   ),
                // ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
