import 'package:material_ui/material_ui.dart';

class CustomTextBottom extends StatelessWidget {
  const CustomTextBottom({super.key, required this.text, required this.onPress});

  final String text;
  final VoidCallback onPress;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPress,
      child: Text(text),
    );
  }
}
