import 'package:flutter/material.dart';
import 'package:news/features/main_layout/presentation/pages/main_screen.dart';

class RoutesManager {
  static const String mainLayout = '/mainLayout';


  static Route? getRoute(RouteSettings settings) {
    switch(settings.name){
      case mainLayout:{
        return MaterialPageRoute(builder: (_) => const MainScreen());
      }
      default:
        return null;
    }
  }
}