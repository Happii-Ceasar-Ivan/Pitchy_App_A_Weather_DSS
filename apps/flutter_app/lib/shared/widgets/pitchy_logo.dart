import 'package:material_ui/material_ui.dart';

/// The final Pitchy logo (P-14). The PNG is rendered from
/// `assets/images/pitchy_logo.svg`; re-render it if the SVG changes.
class PitchyLogo extends StatelessWidget {
  const PitchyLogo({super.key, this.size = 32});

  static const asset = 'assets/images/pitchy_logo.png';

  final double size;

  @override
  Widget build(BuildContext context) => Image.asset(
    asset,
    width: size,
    height: size,
    semanticLabel: 'Pitchy',
    filterQuality: FilterQuality.medium,
  );
}
