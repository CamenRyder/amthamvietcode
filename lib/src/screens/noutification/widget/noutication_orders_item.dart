import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class NouticationOrdersItem extends StatefulWidget {
  const NouticationOrdersItem({super.key});

  @override
  State<NouticationOrdersItem> createState() => _NouticationOrdersItemState();
}

class _NouticationOrdersItemState extends State<NouticationOrdersItem> {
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
              Icons.flash_on_outlined,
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
                  child: SizedBox(
                    width: double.infinity,
                    child: Text(
                      "Kết quả khớp lệnh",
                      textAlign: TextAlign.left,
                      style: GlobalStyles.normalStyle.copyWith(
                          color: ColorConstants().yellow2MBKE, fontSize: 14),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 10),
                  child: SizedBox(
                    height: 50,
                    child: Center(
                      child: Text(
                        "22/02/22, 9:20:33 Mua 600 NRC giá 13.06",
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
                    "22 February 2022",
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
