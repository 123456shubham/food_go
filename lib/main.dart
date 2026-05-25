import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn/bloc_event/all_shop/all_shop_bloc.dart';
import 'package:learn/provider/CartProvider.dart';
import 'package:learn/provider/SettingProvider.dart';
import 'package:learn/screen/order_succes_screen.dart';
import 'package:learn/screen/splash_screen.dart';
import 'package:provider/provider.dart';
import 'bloc_event/auth/auth_bloc.dart';
import 'bloc_event/auth/verify_otp/verify_otp_bloc.dart';
import 'helper/shared_pref_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// Initialize SharedPreferences
  await SharedPrefService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MultiProvider(providers:[
      ChangeNotifierProvider(create: (context) => CartProvider()),
      ChangeNotifierProvider(create: (context)=>SettingProvider())
    ],
        child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => AuthBloc(),
              ),

              BlocProvider(
                create: (context) => VerifyOtpBloc(),
              ),

              BlocProvider(
                create: (context) => AllShopBloc(),
              ),
            ],
      child:  Consumer<SettingProvider>(builder: (context,value,child){

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          themeMode: value.mode,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          // theme: ThemeData(
          //   colorScheme: ColorScheme.fromSeed(
          //     seedColor: Colors.deepPurple,
          //   ),
          // ),

          home: const SplashScreen(),
        );
      })
      

    ));
  }
}
