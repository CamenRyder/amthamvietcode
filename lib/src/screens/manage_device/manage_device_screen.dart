import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/manage_device/model/manage_device_model.dart';
import 'package:msvn/src/screens/manage_device/widget/datagrid/manage_device_datagrid.dart';
import 'package:shared/modules/manage_device/models/manage_device_model.dart';
import 'package:shared/modules/user_information/models/user_information_model.dart';

import 'widget/custom_dialog.dart';

class ManageDeviceScreen extends StatefulWidget {
  ManageDeviceResponse? manageDeviceResponse;
  ManageDeviceScreen({
    super.key,
    this.manageDeviceResponse,
  });

  @override
  State<ManageDeviceScreen> createState() => _ManageDeviceScreenState();
}

class _ManageDeviceScreenState extends State<ManageDeviceScreen> {
  List<ManageDeviceModel> list = [];
  @override
  Widget build(BuildContext context) {
    if (widget.manageDeviceResponse != null) {
      list = [];
      print('ManageDeviceBloc: object 2222');
      for (int i = 0; i < widget.manageDeviceResponse!.result!.length; i++) {
        list.add(ManageDeviceModel(
            id: widget.manageDeviceResponse!.result![i].iD!,
            name: widget.manageDeviceResponse!.result![i].deviceName!,
            type: widget.manageDeviceResponse!.result![i].deviceType!,
            date: widget.manageDeviceResponse!.result![i].createdDate!,
            status: widget.manageDeviceResponse!.result![i].status!));
        setState(() {
          list;
        });
      }
    } else {
      print('ManageDeviceBloc: object 111');
    }
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: AutoSizeText(
          "Manage OTP Device",
          maxFontSize: 25,
          style: GlobalStyles.boldStyle
              .copyWith(color: ColorConstants.white1MBKED),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: InkWell(
              onTap: () {
                showDialogImportPin(
                  context,
                  '1',
                  (pin, saveAcceptCode) {
                    print("duy");
                  },
                );
              },
              child: Icon(
                Icons.add_circle_outline_sharp,
                size: 30,
                color: Colors.green,
              ),
            ),
          )
        ],
      ),
      body: ManageDeviceDataGrid(listManageDeviceModel: list),
    );
  }
}
