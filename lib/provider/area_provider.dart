import 'package:newcairo/data/model/response/area_model.dart';
import 'package:newcairo/data/model/response/governorate_model.dart';
import 'package:newcairo/data/repository/area_repo.dart';
import 'package:flutter/material.dart';
import 'package:newcairo/di_container.dart';
import 'package:newcairo/helper/api_checker.dart';
import 'package:newcairo/services/navigation_services.dart';

class AreaProvider extends ChangeNotifier {
  final AreaRepo areaRepo;

  AreaProvider({required this.areaRepo});

  bool _isLoading = true;
  List<GovernorateModel> _governorates = [];
  List<AreaModel> _areas = [];
  GovernorateModel? _selectedGovernorate;
  AreaModel? _selectedArea;

  bool get isLoading => _isLoading;

  List<GovernorateModel> get governorates => _governorates;

  List<AreaModel> get areas => _areas;

  GovernorateModel? get selectedGovernorate => _selectedGovernorate;

  AreaModel? get selectedArea => _selectedArea;

  List<AreaModel> get getAreasInSelectedGov {
    return _areas.where((e) => e.governorateId == _selectedGovernorate?.id).toList();
  }

  void selectGovernorate(GovernorateModel governorate) async {
    _selectedGovernorate = governorate;
    _selectedArea = null;
    notifyListeners();
  }

  void selectArea(AreaModel area) async {
    _selectedArea = area;
    notifyListeners();
  }

  void clearArea() async {
    _selectedArea = null;
    notifyListeners();
  }

  void clearSelection() async {
    _selectedArea = null;
    _selectedGovernorate = null;
  }

  Future<void> getGovernorates() async {
    _isLoading = true;
    notifyListeners();

    final apiResponse = await areaRepo.getGovernorates();
    if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
      _governorates = List.from(apiResponse.response!.data).map((e) => GovernorateModel.fromJson(e)).toList();
    } else {
      ApiChecker.checkApi(locator<NavigationServices>().navigatorKey!.currentContext!, apiResponse);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> getAreas() async {
    _isLoading = true;
    notifyListeners();

    final apiResponse = await areaRepo.getAreas();
    if (apiResponse.response != null && apiResponse.response!.statusCode == 200) {
      _areas = List.from(apiResponse.response!.data).map((e) => AreaModel.fromJson(e)).toList();
    } else {
      ApiChecker.checkApi(locator<NavigationServices>().navigatorKey!.currentContext!, apiResponse);
    }

    _isLoading = false;
    notifyListeners();
  }
}
