import 'package:db_viewer_plus/src/style/theme_dimens.dart';
import 'package:db_viewer_plus/src/widget/filter/selectable_action.dart';
import 'package:material_ui/material_ui.dart';

class FromWidget extends StatelessWidget {
  final String tableName;

  const FromWidget({
    required this.tableName,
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
            'FROM',
            style: theme.textTheme.bodyLarge,
          ),
        ),
        SelectableAction(text: tableName, selected: true),
      ],
    );
  }
}
