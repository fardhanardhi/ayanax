import 'dart:io';

import 'package:animations/animations.dart';
import 'package:ayanax/common/core/custom_http_overrides.dart';
import 'package:ayanax/presentation/blocs/launches/launches_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ayanax/presentation/blocs/auth/auth_cubit.dart';
import 'package:ayanax/presentation/blocs/bottom_nav/bottom_nav_cubit.dart';
import 'package:ayanax/presentation/blocs/armada/fav_armada/fav_armada_cubit.dart';
import 'package:ayanax/presentation/blocs/armada/armada/armada_cubit.dart';
import 'package:ayanax/common/core/utils/theme.dart';
import 'package:ayanax/common/core/utils/transitions.dart';

import 'presentation/screens/screens.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  HttpOverrides.global = CustomHttpOverrides();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late AuthCubit authCubit;
  late BottomNavCubit bottomNavCubit;
  late ArmadaCubit peopleCubit;
  late FavArmadaCubit favPeopleCubit;

  late LaunchesCubit launchesCubit;

  @override
  void initState() {
    super.initState();
    authCubit = AuthCubit()..appStarted();
    bottomNavCubit = BottomNavCubit();
    peopleCubit = ArmadaCubit();
    favPeopleCubit = FavArmadaCubit();

    launchesCubit = LaunchesCubit();
  }

  @override
  void dispose() {
    authCubit.close();
    bottomNavCubit.close();
    peopleCubit.close();

    launchesCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => authCubit),
        BlocProvider(create: (_) => bottomNavCubit),
        BlocProvider(create: (_) => peopleCubit),
        BlocProvider(create: (_) => favPeopleCubit),
        //
        BlocProvider(create: (_) => launchesCubit),
      ],
      child: MaterialApp(
        title: 'AyanaX',
        debugShowCheckedModeBanner: false,
        theme: AppTheme(isDark: false).themeData,
        builder: (context, child) => Stack(
          children: [
            Container(color: Colors.black),
            Positioned.fill(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                child: Material(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: child,
                ),
              ),
            ),
          ],
        ),
        home: Scaffold(
          body: BlocBuilder<AuthCubit, AuthState>(
            bloc: authCubit,
            builder: (context, state) {
              return ASharedAxisTransitionSwitcher(
                transitionType: SharedAxisTransitionType.scaled,
                duration: const Duration(milliseconds: 300),
                reverse: state is AuthUnauthenticated,
                child: state is AuthInitial
                    ? const SplashScreen()
                    : state is AuthAuthenticated
                    ? const MainScreen()
                    : state is AuthUnauthenticated
                    ? const LoginScreen()
                    : const SplashScreen(),
              );
            },
          ),
        ),
      ),
    );
  }
}
