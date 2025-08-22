import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class NoutificationNewsItem extends StatefulWidget {
  const NoutificationNewsItem({super.key});

  @override
  State<NoutificationNewsItem> createState() => _NoutificationNewsItemState();
}

class _NoutificationNewsItemState extends State<NoutificationNewsItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: double.infinity,
      child: Row(   
        children: [
          Container(
            width: 50,
            child: Center(
                child: Icon(
              Icons.campaign_outlined,
              size: 30,
              color: Colors.white,
            )),
          ),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 5, bottom: 5, right: 10),

                  // width: double.infinity,
                  child: Text(
                    "Bất động sản khu công nghiệp: đón đầu duy udy uuuu  d asdsad sadassad s u",
                    style: GlobalStyles.normalStyle.copyWith(
                        color: ColorConstants().yellow2MBKE, fontSize: 14),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: SizedBox(
                    height: 50,
                    child: Center(
                      child: Text(
                        "Dòng vốn FDI vào bất động sản khu công nghiệp tăng trong thời gian tháng 5, 6, 9 đã có nheiu26 đồ ăn hơn nữa và nhiều thứ hay ho hơn",
                        maxLines: 2,
                        style: GlobalStyles.normalStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "21 December 2021",
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                        color: ColorConstants().grey6MBKE, fontSize: 14),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
