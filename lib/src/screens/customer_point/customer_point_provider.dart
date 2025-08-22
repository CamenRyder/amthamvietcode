import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/customer_point/bloc/customer_point/customer_point_bloc_publich.dart';
import 'package:shared/modules/customer_point/models/customer_point_response.dart';

import 'customer_point_screen.dart';
import 'model/datagird_model.dart';

class CustomerPointProvider extends StatefulWidget {
  const CustomerPointProvider({super.key});

  @override
  State<CustomerPointProvider> createState() => _CustomerPointProviderState();
}

class _CustomerPointProviderState extends State<CustomerPointProvider>
    with TickerProviderStateMixin {
  late CustomerPointBloc customerPointBloc;
  String accountNo = "";
  DateTime toDate = DateTime.now();
  DateTime fromDate = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day - 30);
  DataGirdModel? dataGirdModel;
  @override
  void initState() {
    customerPointBloc = CustomerPointController().customerPointBloc;
    accountNo = selectAccout;
    // TODO: implement initState
    customerPointBloc
        .add(CustomerPointGetData(accountNo: accountNo, isBVSC: false));
    super.initState();
  }

  DataGirdModel _mapDataGrid(CustomerPointResponse customerPointResponse) {
    DataGirdModel _dataGirdModel = DataGirdModel(
        available: customerPointResponse.result![0].availablePoint!,
        total_redemption: customerPointResponse.result![0].remainValue!,
        recorded: customerPointResponse.result![0].totalPoint!,
        application: customerPointResponse.result![0].changedPoint!);
    return _dataGirdModel;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CustomerPointBloc, CustomerPointState>(
      bloc: customerPointBloc,
      listener: (BuildContext context, CustomerPointState state) {
        if (state is CustomerPointGetDataDone) {
          customerPointBloc.add(CustomerPointGetHistoryData(
            accountNo: accountNo,
            isBVSC: false,
            fromDate: convertDateTimetoString(fromDate),
            toDate: convertDateTimetoString(toDate),
          ));
          setState(() {
            dataGirdModel = _mapDataGrid(state.customerPointResponse!);
          });
        }
        if (state is CustomerPointGetHistoryDataDone) {}
      },
      child: CustomerPointScreen(
        accountNo: accountNo,
        fromDate: fromDate,
        toDate: toDate,
        dataGirdModel: dataGirdModel,
      ),
    );
  }
}
