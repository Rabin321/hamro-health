import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hamrohealth/app/multiple_bloc_providers.dart';
import 'package:hamrohealth/app/utils/routers_logic/app_router.dart';
import 'package:hamrohealth/screens/splashScreen.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// void main() async {
//   final appRouter = AppRouter();
//   // debugPaintSizeEnabled = true;

//   runApp(MultipleBlocProviders(
//       child: MyApp(
//     appRouter: appRouter,
//   )));
// }

void main() async {
  final appRouter = AppRouter();
  //   // debugPaintSizeEnabled = true;
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultipleBlocProviders(child: MyApp(appRouter: appRouter)),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.appRouter});
  final AppRouter appRouter;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark));
    return ScreenUtilInit(
      designSize: const Size(360, 690), // was
      // designSize: const Size(375, 812), //375, 812

      minTextAdapt: true,
      splitScreenMode: true,
      child: SafeArea(
        top: true,
        child: MaterialApp(
          //
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          title: 'Hamro Health',
          onGenerateRoute: widget.appRouter.generateRoute,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: Colors.white,
          ),
          builder: (context, widget) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: const TextScaler.linear(1.0),
              ),
              child: widget!,
            );
          },
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
