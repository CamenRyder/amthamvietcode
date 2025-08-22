import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:msvn/main.dart';
import 'package:share_plus/share_plus.dart';

class AnanlysisScreen extends StatefulWidget {
  String symbol;
  AnanlysisScreen({super.key, required this.symbol});

  @override
  State<AnanlysisScreen> createState() => _AnanlysisScreenState();
}

class _AnanlysisScreenState extends State<AnanlysisScreen> {
  bool like = false;
  String test =
      "Dự kiến đến cuối năm, Công ty TNHH Gia cầm Hòa Phát phấn đấu đạt sản lượng bình quân 950.000 – 1 triệu quả/ngày, giữ vững thị phần số 1 về sản lượng cung cấp trứng gà khu vực phía Bắc và nằm trong top 3 doanh nghiệp sản xuất trứng gà sạch lớn nhất Việt Nam.\n Được biết, Trứng gà Hòa Phát có nguồn gốc từ giống gà siêu trứng Hyline Brown nhập khẩu trực tiếp từ trang trại Anh, Úc. Trứng có màu nâu, thon dài, giá trị dinh dưỡng cao phù hợp với thị hiếu người tiêu dùng Việt Nam. Công ty Gia cầm Hòa Phát có khả năng cung ứng nhanh với số lượng lớn, đủ năng lực cung cấp theo mọi nhu cầu của khách hàng nên được đối tác đánh giá rất cao về chất lượng dịch vụ.";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          widget.symbol,
          style: GlobalStyles.normalStyle.copyWith(
              color: ColorConstants().white1MBKE,
              fontSize: bigSize,
              fontWeight: FontWeight.w700),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Text(
              test,
              overflow: TextOverflow.clip,
              style: GlobalStyles.normalStyle.copyWith(
                  color: ColorConstants().white1MBKE,
                  fontSize: 14,
                  fontWeight: FontWeight.w400),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              // child:
              // // Chartss(),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      like = !like;
                    });
                  },
                  child: Container(
                    height: 40,
                    width: 100,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: ColorConstants().buttonColor,
                        shape: BoxShape.rectangle,
                        border: like
                            ? Border.all(
                                color: ColorConstants().yellow2MBKE, width: 1)
                            : null),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.thumb_up_rounded,
                          color: like
                              ? ColorConstants().yellow2MBKE
                              : ColorConstants().white1MBKE,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          "Like",
                          style: GlobalStyles.normalStyle.copyWith(
                              color: like
                                  ? ColorConstants().yellow2MBKE
                                  : ColorConstants().white1MBKE,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: 40,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: ColorConstants().buttonColor,
                    shape: BoxShape.rectangle,
                  ),
                  child: InkWell(
                    onTap: () {
                      Share.share(
                          "https://fireant.vn/dashboard/content/symbols/" +
                              widget.symbol);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FaIcon(
                          FontAwesomeIcons.share,
                          color: Colors.white,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          "Share",
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
