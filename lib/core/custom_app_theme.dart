import 'package:flutter/material.dart';

import 'app_color.dart';

class CustomAppTheme {
  const CustomAppTheme(this.context);
  final BuildContext context;
  ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      // textTheme: _textTheme,
      bottomSheetTheme: const BottomSheetThemeData(surfaceTintColor: Colors.transparent),
      fontFamily: "OpenSans",
      radioTheme: _radioTheme,
      checkboxTheme: _checkboxTheme,
      switchTheme: _switchTheme,
      textTheme: Theme.of(context)
          .textTheme
          .apply(fontFamily: 'OpenSans'),
    );
  }
}

SwitchThemeData get _switchTheme {
  return SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {

          return AppColors.colorPrimary;
        }
        return Colors.grey;
      },
    ),
    trackColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {

          return AppColors.colorPrimary.withValues(alpha:0.5);
        }
        return Colors.grey.withValues(alpha: 0.5);
      },
    ),
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );
}


CheckboxThemeData get _checkboxTheme {
  return CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          // The checkbox is selected
          return AppColors.colorPrimary;
        }
        return AppColors.colorPrimary;
      },
    ),
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );
}

RadioThemeData get _radioTheme {
  return RadioThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {

          return AppColors.colorPrimary;
        }
        return AppColors.colorPrimary;
      },
    ),
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );
}

