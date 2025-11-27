// lib/main.dart
import 'package:flutter/material.dart';
import 'package:homework_6_1_1/core/app_colors.dart';
import 'package:homework_6_1_1/model/product.dart';
import 'package:homework_6_1_1/pages/backDrop.dart';
import 'package:homework_6_1_1/pages/category_menu_page.dart';
import 'package:homework_6_1_1/pages/home.dart';
import 'package:homework_6_1_1/pages/login_page.dart';
import 'package:homework_6_1_1/supplemental/cut_corners_border.dart';

void main() {
  runApp(const MyApp());
}

// MyApp endi Stateful bo'ladi
class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Category _currentCategory = Category.all;

  void _onCategoryTap(Category newCategory) {
    setState(() {
      _currentCategory = newCategory;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shrine',
      initialRoute: '/login',
      routes: {
        '/login': (BuildContext context) => const LoginPage(),
        '/': (BuildContext context) => Backdrop(
          currentCategory: _currentCategory,
          frontLayer: HomePage(category: _currentCategory),
          backLayer: CategoryMenuPage(
            currentCategory: _currentCategory,
            onCategoryTap: _onCategoryTap,
          ),
          frontTitle: const Text('SHRINE'),
          backTitle: const Text('MENU'),
        ),
      },
      theme: _kShrineTheme,
    );
  }
}

final ThemeData _kShrineTheme = _buildShrineTheme();


ThemeData _buildShrineTheme() {
  // Codelabdagidek Material 2
  final ThemeData base = ThemeData.light(); // useMaterial3: true ni olib tashladik

  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: kShrinePink100,       // AppBar va aksentlar rangi
      onPrimary: kShrineBrown900,    // primary ustidagi matn rangi
      secondary: kShrineBrown900,
      error: kShrineErrorRed,
    ),

    // EKRAN FONI
    // Agar hamma joyi pushti bo‘lsin desangiz kShrinePink100 qo‘ying,
    // codelabga yaqin bo‘lishi uchun odatda kShrineBackgroundWhite ishlatiladi.
    scaffoldBackgroundColor: kShrinePink100,

    // AppBar rangini ham aniq belgilab qo'yamiz
    appBarTheme: const AppBarTheme(
      backgroundColor: kShrinePink100,
      foregroundColor: kShrineBrown900,
      elevation: 0,
      centerTitle: false,
    ),

    textTheme: _buildShrineTextTheme(base.textTheme),
    primaryTextTheme: _buildShrineTextTheme(base.primaryTextTheme),
    textSelectionTheme: const TextSelectionThemeData(
      selectionColor: kShrinePink100,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          width: 2.0,
          color: kShrineBrown900,
        ),
      ),
      floatingLabelStyle: TextStyle(
        color: kShrineBrown900,
      ),
    ),
  );
}


TextTheme _buildShrineTextTheme(TextTheme base) {
  return base
      .copyWith(
    headlineSmall: base.headlineSmall!.copyWith(
      fontWeight: FontWeight.w500,
    ),
    titleLarge: base.titleLarge!.copyWith(
      fontSize: 18.0,
    ),
    bodySmall: base.bodySmall!.copyWith(
      fontWeight: FontWeight.w400,
      fontSize: 14.0,
    ),
    bodyLarge: base.bodyLarge!.copyWith(
      fontWeight: FontWeight.w500,
      fontSize: 16.0,
    ),
  )
      .apply(
    fontFamily: 'Rubik',
    displayColor: kShrineBrown900,
    bodyColor: kShrineBrown900,
  );
}
