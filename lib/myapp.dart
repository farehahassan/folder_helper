import 'dart:developer';

import 'package:flutter/material.dart';

class MyMainApp extends StatefulWidget {
  const MyMainApp({super.key});

  @override
  State<MyMainApp> createState() => _MyMainAppState();
}

class _MyMainAppState extends State<MyMainApp> {
  bool _loading = true;
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    final userProvider = Provider.of<UserDetailProvider>(
      context,
      listen: false,
    );
    await userProvider.initUserData();

    setState(() {
      _isLoggedIn = userProvider.userModel != null;
      _loading = false;
      // log(userProvider.initUserData().);
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isOnline = Provider.of<ConnectivityProvider>(context).isOnline;

    if (_loading) {
      return const MaterialApp(
        home: Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }

    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Helper',
          themeMode: themeProvider.isDarkMode
              ? ThemeMode.dark
              : ThemeMode.light,
          theme: TAppTheme.lightTheme,
          darkTheme: TAppTheme.darkTheme,
          home: isOnline
              ? (_isLoggedIn ? const CustomNavbar() : const OnboardScreen())
              : const NoInternetScreen(),
          onGenerateRoute: CustomRouter.allRoutes,
        );
      },
    );
  }
}
