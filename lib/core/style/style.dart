import 'package:flutter/material.dart';
import 'package:taallam/core/style/repo.dart';

class AppStyle {
  static ThemeData get theme {
    TextTheme textTheme = const TextTheme(
      headlineSmall: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 24,
      ), // Bold
      displayLarge: TextStyle(fontSize: 45, fontWeight: FontWeight.w700),
      titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      titleMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
      titleSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
      labelSmall: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
    );
    return ThemeData(
      fontFamily: 'alqabas',
      textTheme: textTheme,
      primaryColor: StyleRepo.move,
      appBarTheme: AppBarTheme(backgroundColor: StyleRepo.white),
      scaffoldBackgroundColor: StyleRepo.white,
      navigationBarTheme: NavigationBarThemeData(
        labelTextStyle: WidgetStateProperty.all(textTheme.bodyMedium),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: StyleRepo.move);
          }
          return IconThemeData(color: StyleRepo.grayL2);
        }),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: StyleRepo.move,
          foregroundColor: StyleRepo.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(75),
          ),
          fixedSize: Size(360, 60),
          textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: StyleRepo.white,
        labelStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(75),

          borderSide: BorderSide(
            color: StyleRepo.move, // لون الحد
            width: 2.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(75),
          borderSide: BorderSide(color: StyleRepo.red, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(75),
          borderSide: BorderSide(color: StyleRepo.yellowL2, width: 2),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(75),
          borderSide: BorderSide(
            color: StyleRepo.yellowL2, // لون الحد عند التركيز
            width: 2.0,
          ),
        ),
      ),
    );
  }
}
