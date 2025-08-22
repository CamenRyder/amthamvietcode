import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: <Widget>[
        SliverAppBar(
          backgroundColor: ColorConstants().black2MBKE,
          elevation: 0,
          shadowColor: ColorConstants().transparentMBKE,
          leading: Padding(
              padding: EdgeInsets.all(12),
              child: Image.asset('assets/images/png/logo_square.png')),
          title: Container(
            width: double.infinity,
            height: 35,
            decoration: BoxDecoration(
              color: ColorConstants().black3MBKE,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                    padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                    child:
                        SvgPicture.asset("assets/images/svg/search_icon.svg")),
                AutoSizeText(
                  LocaleKeys.searchIdStock.tr(),
                  style: GlobalStyles.normalStyle.copyWith(
                      fontSize: 14, color: ColorConstants().grey1MBKE),
                )
              ],
            ),
          ),
          centerTitle: false,
          actions: <Widget>[
            SvgPicture.asset('assets/images/svg/nouti_icon.svg'),
            const SizedBox(
              width: 5,
            ),
            Padding(
              padding: EdgeInsets.only(left: 8.0, right: 8.0),
              child: CircleAvatar(
                radius: 11,
                backgroundColor: ColorConstants().red1MBKE,
              ),
            )
          ],
        ),
        SliverList(
          delegate: new SliverChildListDelegate([]),
        )
      ]),
    );
  }
}
