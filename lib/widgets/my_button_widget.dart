import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {

  final String text;
  final VoidCallback? onPressed;
  final bool outlined;

  const MyButtonWidget({
    super.key,
    required this.text,
    required this.onPressed,
    this.outlined=false,
    });


  @override
  Widget build(BuildContext context) {
    return SizedBox(

      width: double.infinity,
      child: outlined

      ?OutlinedButton(onPressed: onPressed,
       child: Text(text),
       )

       :ElevatedButton(onPressed: onPressed,
        child: Text(text),
       ),
    );
  }
}