import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:source_systems/viewmodels/auth_viewmodel.dart';
import 'package:source_systems/views/splash.dart';
import 'core/errors/error_handler.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GlobalKey<ScaffoldMessengerState> snackbarKey =
    GlobalKey<ScaffoldMessengerState>();

Future<void> main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    await Supabase.initialize(
      url: 'https://rgwqacwyomktogtjboii.supabase.co',
      publishableKey: 'sb_publishable_1FRs2J3kS4UhkLDXBsLXRg_Rz89upbV',
    );
    runApp(const MainApp());
  } catch (e) {
    ErrorHandler.getMessage(snackbarKey.currentContext!, e);
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AuthViewModel())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flight Manager',
        home: SplashScreen(),
      ),
    );
  }
}
