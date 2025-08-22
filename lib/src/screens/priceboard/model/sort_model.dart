import 'package:msvn/src/screens/watch_list/model/watch_list_view_model.dart';
import 'package:shared/modules/priceboard/bloc/priceboard/model/model_sort_data.dart';

ModelSortData getModelSortData(
    {int? indexPack, required int indexCondition, WatchListViewModel? model}) {
  String dataType = "";
  String favId = "";
  String favouritId = "";
  String favouriteName = "";
  String fieldSort = "";
  String market = "";
  String orderByType = "";
  if (model != null) {
    favId = model.id.toString();
    favouritId = model.id.toString();
    favouriteName = model.name;
  }
  if (indexPack != null) {
    switch (indexPack) {
      case 0:
        dataType = "market";
        market = "O";
        break;
      case 1:
        dataType = "market";
        market = "V";
        break;
      case 2:
        dataType = "market";
        market = "N";
        break;
      case 3:
        dataType = "market";
        market = "H";
        break;
      case 4:
        dataType = "market";
        market = "U";
        break;
      default:
        dataType = "favourite";
        market = "";
    }
  } else {
    dataType = "favourite";
    market = "";
  }

  if (indexCondition == 0) {
    orderByType = "0";
  } else if (indexCondition < 5) {
    orderByType = "DESC";
  } else {
    orderByType = "ASC";
  }
  switch (indexCondition) {
    case 0:
      fieldSort = "0";
      break;
    case 1:
      fieldSort = "Totalshares";
      break;
    case 2:
      fieldSort = "TotalValue";
      break;
    case 3:
      fieldSort = "Change";
      break;
    case 4:
      fieldSort = "ChangePercent";
      break;
    case 5:
      fieldSort = "Change";
      break;
    case 6:
      fieldSort = "ChangePercent";
      break;
    default:
      fieldSort = "UnChange";
  }
  return ModelSortData(
      dataType: dataType,
      favId: favId,
      favouritId: favouritId,
      favouriteName: favouriteName,
      fieldSort: fieldSort,
      market: market,
      orderByType: orderByType);
}
