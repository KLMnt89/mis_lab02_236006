import 'package:material_ui/material_ui.dart';

class ErrorMessage extends StatelessWidget {
  const ErrorMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Податоците не се вчитаа. Провери ја врската.'),
    );
  }
}
