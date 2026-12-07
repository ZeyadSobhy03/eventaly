import 'package:material_ui/material_ui.dart';
import '../resources/color_manger/color_manger.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.text,
    required this.predixIcons,
    this.isSecure = false,
    this.suffixIcons,
    this.onClick,
    this.maxLines = 1,
    this.controller,
    this.validator,
  });

  final String text;
  final IconData? predixIcons;
  final bool isSecure;
  final IconData? suffixIcons;
  final VoidCallback? onClick;
  final int maxLines;

  final TextEditingController? controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(color: ColorMangers.blue),
      validator: validator,
      controller: controller,
      maxLines: maxLines,
      obscureText: isSecure,
      decoration: InputDecoration(
        labelText: text,
        prefixIcon:
            predixIcons != null
                ? Icon(predixIcons, color: Theme.of(context).iconTheme.color)
                : null,
        suffixIcon:
            suffixIcons != null
                ? IconButton(
                  onPressed: onClick,
                  icon: Icon(
                    suffixIcons,
                    color: Theme.of(context).iconTheme.color,
                  ),
                )
                : null,
      ),
    );
  }
}
