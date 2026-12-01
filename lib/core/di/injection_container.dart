import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:news/core/di/injection_container.config.dart';

final GetIt sl = GetIt.instance;

@InjectableInit()
void initDependencies() => sl.init();
