import 'package:provider/provider.dart';
import 'package:yuno/viewmodel/auth_viewmodel.dart';
import 'package:yuno/viewmodel/home_viewmodel.dart';

List<ChangeNotifierProvider> providers = [
  ChangeNotifierProvider(create: (_) => AuthViewModel()),
  ChangeNotifierProvider(create: (_) => HomeViewModel()),
];
