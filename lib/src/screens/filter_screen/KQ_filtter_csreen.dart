import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/filter_screen/filter_screen.dart';
import 'package:msvn/src/screens/filter_screen/model/indicatior_model.dart';
import 'package:msvn/src/screens/market/widgets/datagird/datagird_demo.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/constants.dart';

import 'model/filter_model.dart';
import 'widget/setName.dart';

class KQFilterScreen extends StatefulWidget {
  FilterModel? filterModel;
  String? name;
  KQFilterScreen({super.key, required this.filterModel, required this.name});

  @override
  State<KQFilterScreen> createState() => _KQFilterScreenState();
}

class _KQFilterScreenState extends State<KQFilterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ColorConstants().buttonColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            size: 20,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          widget.name == null ? LocaleKeys.filter_results.tr() : widget.name!,
          style: GlobalStyles.boldStyle
              .copyWith(color: ColorConstants().white1MBKE, fontSize: bigSize),
        ),
        centerTitle: true,
        actions: widget.filterModel != null
            ? [
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Center(
                    child: InkWell(
                      onTap: () {
                        if (checkListALL()) {
                          showDialog<void>(
                              context: context,
                              useSafeArea: false,
                              // barrierDismissible: false, // user must tap button!
                              builder: (BuildContext context) {
                                return SetNameFilter(
                                  ontap: (name) {
                                    List<FilterModel> ssss = listFilterModels;
                                    widget.filterModel!.name = name;
                                    ssss.add(widget.filterModel!);

                                    setState(() {
                                      listFilterModels = ssss;
                                    });
                                    setDefautListAL();
                                    Navigator.of(context).pushAndRemoveUntil(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                FilterScreen()),
                                        (route) => false);
                                  },
                                );
                              });
                        } else {
                          showErrorDialog(
                              context, "Hãy chọn 1 mục vào bộ lọc để lưu lại",
                              () {
                            Navigator.pop(context);
                          });
                        }
                      },
                      child: Text(
                        LocaleKeys.save.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().yellow1MBKE,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                )
              ]
            : null,
      ),
      body: DataGridDemo(),
    );
  }
}
