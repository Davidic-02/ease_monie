import 'package:dio/dio.dart';
import 'package:ease_monie/bloc/flutterwave/flutterwave_bloc.dart';
import 'package:ease_monie/bloc/flutterwave/flutterwave_event.dart';
import 'package:ease_monie/bloc/login/login_bloc.dart';
import 'package:ease_monie/bloc/maps/maps_bloc.dart';
import 'package:ease_monie/bloc/registration/registration_bloc.dart';
import 'package:ease_monie/bloc/user/user_bloc.dart';
import 'package:ease_monie/bloc/user/user_event.dart';
import 'package:ease_monie/bloc/otp/otp_bloc.dart'; // Add this import
import 'package:ease_monie/data/repos/map_repo.dart';
import 'package:ease_monie/data/repos/wave_repo.dart';
import 'package:ease_monie/data/retrofit/map_retrofit.dart';
import 'package:ease_monie/data/retrofit/map_retrofit2.dart';
import 'package:ease_monie/screens/landing.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';
import 'package:ease_monie/data/repos/user_repo.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    final UserRepository userRepository = UserRepository();
    final Dio dio = Dio();
    dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
      logPrint: (obj) => print('🌐 DIO: $obj'),
    ));
    final MapApiService mapApiService = MapApiService(dio);
    final RoutingApiService routingApiService = RoutingApiService(dio);
    final MapRepository mapRepository = MapRepository(mapApiService, routingApiService );
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<UserRepository>.value(value: userRepository),
        RepositoryProvider<FlutterwaveRepository>.value(value: FlutterwaveRepository('FLWSECK_TEST-8b7611a4ee3b30356750e48ae92dffca-X')),
        RepositoryProvider<MapRepository>.value(value: mapRepository), // Add MapRepository
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LoginBloc>(
            create: (context) => LoginBloc(userRepository: userRepository),
          ),
          BlocProvider<UserBloc>(
            create: (context) => UserBloc(userRepository)..add(LoadUser()),
          ),
          BlocProvider<RegistrationBloc>(
            create: (context) => RegistrationBloc(userRepository: userRepository),
          ),
          // Add the OtpBloc provider
          BlocProvider<OtpBloc>(
            create: (context) => OtpBloc(), // Add your dependencies if needed
          ),
          BlocProvider<BankBloc>(
            create: (context) => BankBloc(  RepositoryProvider.of<FlutterwaveRepository>(context),)..add(FetchBanks()),
          ),
          BlocProvider<MapBloc>(
            create: (context) => MapBloc(
              RepositoryProvider.of<MapRepository>(context),
            ),
          ),

        ],
        child: Builder(
          builder: (context) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Ease Monie',
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
                useMaterial3: true,
              ),
              home: Landing(userRepository: userRepository),
            );
          },
        ),

      ),
    );
  }
}