
import 'package:material_ui/material_ui.dart';

class KontenTerpusat extends StatelessWidget {
  final Widget child;

  const KontenTerpusat({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 1100,
        ),
        child: child,
      ),
    );
  }
}
