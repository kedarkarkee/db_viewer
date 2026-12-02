import 'package:db_viewer_plus/src/style/theme_dimens.dart';
import 'package:db_viewer_plus/src/widget/filter/selectable_action.dart';
import 'package:material_ui/material_ui.dart';

class SelectWidget extends StatelessWidget {
  final bool areAllColumnsSelected;
  final Map<String, bool> columns;
  final VoidCallback onSelectAll;
  final ValueChanged<String> onToggleColumn;

  const SelectWidget({
    required this.areAllColumnsSelected,
    required this.columns,
    required this.onSelectAll,
    required this.onToggleColumn,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: ThemeDimens.padding16,
            vertical: ThemeDimens.padding8,
          ),
          child: Text(
            'SELECT',
            style: theme.textTheme.bodyLarge,
          ),
        ),
        Wrap(
          children: [
            SelectableAction(
              selected: areAllColumnsSelected,
              text: '*',
              onClick: onSelectAll,
            ),
            for (var i = 0; i < columns.keys.length; ++i)
              SelectableAction(
                selected: columns.values.toList()[i],
                text: columns.keys.toList()[i],
                onClick: () => onToggleColumn(columns.keys.toList()[i]),
              ),
          ],
        ),
      ],
    );
  }
}
