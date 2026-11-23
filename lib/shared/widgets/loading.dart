import 'package:material_ui/material_ui.dart';
import 'package:sound_center/shared/widgets/text_view.dart';

class Loading extends StatelessWidget {
  const Loading({super.key, this.label, this.color});

  final String? label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 5,
        children: [
          CircularProgressIndicator(color: color),
          if (label != null) TextView(label!),
        ],
      ),
    );
  }
}
