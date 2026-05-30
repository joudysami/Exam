import 'package:exam_app/firebase_options.dart';
import 'package:exam_app/provider/appsetting_provider.dart';
import 'package:exam_app/provider/examdata_provider.dart';
import 'package:exam_app/routes/app_route_names.dart';
import 'package:exam_app/routes/app_router.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:exam_app/provider/data_provider.dart';

Future<void> main() async { 
   WidgetsFlutterBinding.ensureInitialized();
   FirebaseApp app = await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
 
  await Hive.initFlutter();
  runApp(
  MultiProvider(providers: [
     ChangeNotifierProvider(
    create: (context) => DataProvider(),),

    ChangeNotifierProvider(create: (context)=>AppsettingProvider()),
    ChangeNotifierProvider(create: (context) => ExamdataProvider()),
   
  ],
    child: Myapp()));}
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     initialRoute: AppRouteNames.splash_screen,
      onGenerateRoute: AppRouter.onGenerateRoute,
  
     


    );

  }
}