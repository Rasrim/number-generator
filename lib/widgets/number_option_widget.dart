import 'package:material_ui/material_ui.dart';

class NumberOption extends StatelessWidget {

  final String number;
  final String title;
  final VoidCallback? onTap;

  const NumberOption({
    super.key,
    required this.number,
    required this.title,
    required this.onTap,
    });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 130,
        decoration: BoxDecoration(
          border: .all(color: Colors.grey),
          borderRadius: .circular(10),
        ),
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 15),
          Text(
            number,
            style: const TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      ),
    );
  }
}