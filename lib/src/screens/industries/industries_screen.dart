import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:msvn/main.dart';
import 'package:shared/modules/market/bloc/stock_of_industry/stock_of_industry_bloc.dart';
import 'package:shared/modules/market/model/industry_model.dart';

class IndustriesScreen extends StatefulWidget {
  @override
  State<IndustriesScreen> createState() => _IndustriesScreenState();
}

class _IndustriesScreenState extends State<IndustriesScreen> {
  late StockOfIndustryBloc _bloc;
  List<IndustryModel> industries = [];
  @override
  void initState() {
    super.initState();
    _bloc = MarketTabBlocController().stockOfIndustryBloc;
    industries = _bloc.state.industries ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Color(0xFF1A1A1A),
          body: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        LucideIcons.arrowLeft,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(child: SizedBox()),
                    AutoSizeText(
                      LocaleKeys.branch.tr(),
                      style: GlobalStyles.boldStyle
                          .copyWith(color: Colors.white, fontSize: 18),
                    ),
                    Expanded(child: SizedBox()),
                    SizedBox(
                      width: 40,
                    )
                  ],
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: industries.length,
                    itemBuilder: (context, index) {
                      return _buildCategoryItem(industries[index], context, () {
                        {
                          int sectorId = industries[index].sectorId;
                          Navigator.pushNamed(context, '/stockofindustry',
                              arguments: {"sectorId": sectorId});
                        }
                      });
                    },
                  ),
                )
              ],
            ),
          )),
    );
  }

  Widget _buildCategoryItem(
      IndustryModel category, BuildContext context, onTap) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Material(
        // ignore: deprecated_member_use
        shadowColor: Colors.black.withOpacity(0.25),
        borderRadius: BorderRadius.circular(12),
        color: Color(0xFF2A2A2A),
        child: InkWell(
          onTap: () => onTap(),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 15),
            child: Row(
              children: [
                // Text
                Expanded(
                  child: Text(
                    category.sectorName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
