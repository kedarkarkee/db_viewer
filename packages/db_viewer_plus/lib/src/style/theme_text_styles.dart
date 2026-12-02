import 'package:db_viewer_plus/src/style/theme_colors.dart';
import 'package:material_ui/material_ui.dart';

class ThemeTextStyles {
  ThemeTextStyles._();

  static const textActionItemDisabled = TextStyle(
      color: ThemeColors.lightGrey, fontSize: 14, fontWeight: FontWeight.bold);
  static const textActionItemEnabled = TextStyle(
      color: ThemeColors.black, fontSize: 14, fontWeight: FontWeight.bold);

  static const expandableFilterTitleOpen = TextStyle(
      color: ThemeColors.black, fontSize: 14, fontWeight: FontWeight.bold);
  static const expandableFilterTitleClose = TextStyle(
      color: ThemeColors.black, fontSize: 14, fontWeight: FontWeight.bold);

  static const expandedFilterItem = TextStyle(
      color: ThemeColors.grey, fontSize: 14, fontWeight: FontWeight.w300);

  static const expandedFilterIndicatorOpen = TextStyle(
      color: ThemeColors.mediumGrey, fontSize: 14, fontWeight: FontWeight.bold);
  static const expandedFilterIndicatorClose = TextStyle(
      color: ThemeColors.mediumGrey, fontSize: 14, fontWeight: FontWeight.w300);

  static const dateSelectorItem =
      TextStyle(color: ThemeColors.black, fontSize: 15);
}
