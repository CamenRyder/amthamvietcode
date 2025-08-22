import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/screens/referrals/referrals_screen.dart';
import 'package:shared/modules/referral_customer/bloc/referral_customer/referral_customer_bloc_public.dart';
import 'package:shared/modules/referral_customer/model/referral_response_model.dart';

class ReferralsProvider extends StatefulWidget {
  const ReferralsProvider({super.key});

  @override
  State<ReferralsProvider> createState() => _ReferralsProviderState();
}

class _ReferralsProviderState extends State<ReferralsProvider> {
  late ReferralCustomerBloc referralCustomerBloc;
  ReferralResponse referralResponse = new ReferralResponse();
  int retCode = 0;
  @override
  void initState() {
    // TODO: implement initState
    referralCustomerBloc = ReferralCustomerController().referralCustomerBloc;
    referralCustomerBloc.add(GetReferralCustomer());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReferralCustomerBloc, ReferralCustomerState>(
      bloc: referralCustomerBloc,
      listener: (context, state) {
        print("ReferralCustomerState: " + state.toString());
        if (state is GetReferralCustomerDone) {
          setState(() {
            referralResponse = state.referralResponse;
          });

          referralCustomerBloc.emit(ReferralCustomerInitial());
        }
        if (state is ReferralCustomerError) {
          if (state.retcode == null) {
            showErrorDialog(context, state.message.toString(), () {
              Navigator.pop(context);
            });
          } else {
            setState(() {
              retCode = int.parse(state.retcode!);
            });
            print("retCod e: " + retCode.toString());
            showErrorDialog(context, getCodeECS(int.parse(state.retcode!)), () {
              Navigator.pop(context);
            });
          }
          referralCustomerBloc.emit(ReferralCustomerInitial());
        }
        if (state is NewReferralCustomerDone) {
          referralCustomerBloc.emit(ReferralCustomerInitial());
        }
      },
      child: ReferralsScreen(
        referralResponse: referralResponse,
        referralCustomerBloc: referralCustomerBloc,
      ),
    );
  }
}
