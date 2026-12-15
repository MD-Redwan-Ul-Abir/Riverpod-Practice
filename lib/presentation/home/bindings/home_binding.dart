import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/home_controller.dart';

final homeControllerProvider =
    NotifierProvider<HomeController, int>(HomeController.new);
