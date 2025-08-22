import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/share_detail/model/event_model.dart';

class EventTab extends StatefulWidget {
  const EventTab({super.key});

  @override
  State<EventTab> createState() => _EventTabState();
}

class _EventTabState extends State<EventTab> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: ListView.builder(
        itemBuilder: (context, index) {
          return Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  listEventModel[index].title,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: normalSize),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          LocaleKeys.date_of_publication.tr() +
                              ": " +
                              DateFormat('yyyy-MM-dd').format(
                                  listEventModel[index].date_publication),
                          textAlign: TextAlign.start,
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().grey6MBKE,
                              fontSize: smallSize),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          LocaleKeys.eegistration_deadline.tr() +
                              ": " +
                              DateFormat('yyyy-MM-dd').format(
                                  listEventModel[index].registration_deadline),
                          textAlign: TextAlign.start,
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().grey6MBKE,
                              fontSize: smallSize),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          LocaleKeys.effective_date.tr() +
                              ": " +
                              DateFormat('yyyy-MM-dd')
                                  .format(listEventModel[index].effective_date),
                          textAlign: TextAlign.end,
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().grey6MBKE,
                              fontSize: smallSize),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Text(
                          LocaleKeys.Implementation_date.tr() +
                              ": " +
                              DateFormat('yyyy-MM-dd').format(
                                  listEventModel[index].implementation_date),
                          textAlign: TextAlign.end,
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().grey6MBKE,
                              fontSize: smallSize),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                )
              ],
            ),
          );
        },
        itemCount: listEventModel.length,
      ),
    );
  }
}
