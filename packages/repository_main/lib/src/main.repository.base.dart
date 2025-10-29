import 'package:service_main/main.service.dart';

class MainRepository {
  final MainService _mainService;
  
  MainRepository(
      {MainService? mainService})
      : _mainService = mainService ?? MainService();
}
