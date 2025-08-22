import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:msvn/main.dart';

class DilogConfirm extends StatefulWidget {
  const DilogConfirm({super.key});

  @override
  State<DilogConfirm> createState() => _DilogConfirmState();
}

class _DilogConfirmState extends State<DilogConfirm> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Cảm ơn quý khách",
        textAlign: TextAlign.center,
        style: GlobalStyles.boldStyle.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: ColorConstants().white1MBKE),
      ),
      content: Text(
        "Chúng tôi trân trọng cảm ơn quý khách đã gửi góp ý về cho chúng tôi. Chúng tôi sẽ cải thiện tốt hơn về chất lượng dịch vụ của mình.",
        textAlign: TextAlign.center,
        style: GlobalStyles.boldStyle.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: ColorConstants().white1MBKE),
      ),
      actions: [
        Padding(
            padding: const EdgeInsets.only(left: 0, right: 0),
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: Container(
                // width: double.infinity,
                height: 40,
                child: Center(
                    child: Text(LocaleKeys.close.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            fontWeight: FontWeight.w700,
                            color: ColorConstants().black1MBKE))),
                decoration: BoxDecoration(
                  color: ColorConstants().yellow2MBKE.withOpacity(1),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            )),
      ],
    );
  }
}
