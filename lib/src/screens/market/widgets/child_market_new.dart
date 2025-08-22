import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class ChildMarketNew extends StatefulWidget {
  const ChildMarketNew({super.key});

  @override
  State<ChildMarketNew> createState() => _ChildMarketNewState();
}

class _ChildMarketNewState extends State<ChildMarketNew> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        //      Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => const ShareDetailScreen()),
        // );
      },
      child: Container(
        margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
        width: GetSize().getWidth(context) - 50,
        child: Row(
          children: [
            // SizedBox(width: 10),
            Expanded(
              child: Icon(
                Icons.abc_rounded,
                size: 30,
                color: Theme.of(context).primaryColorDark,
              ),
            ),

            SizedBox(
              width: GetSize().getWidth(context) - 70,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Bất động sản khu công nghiệp: đón đầu ăm mới tuơi vui qúa trời cuộc sống vui tươi cực kì',
                          overflow: TextOverflow.ellipsis,
                          style: GlobalStyles.normalStyle.copyWith(
                            color: ColorConstants().yellow1MBKE,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      CircleAvatar(
                        radius: 2,
                        backgroundColor: ColorConstants().yellow2MBKE,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AutoSizeText(
                        minFontSize: 12,
                        maxFontSize: 16,
                        'Dòng vốn FDI vào bất động sản khu công nghiệp tăng trong thời gian tháng 5, 6, 9....',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium!
                            .copyWith(fontWeight: FontWeight.w400),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      AutoSizeText(
                          minFontSize: 8,
                          maxFontSize: 12,
                          '15 January 2022',
                          maxLines: 2,
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(fontWeight: FontWeight.w400)),
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
