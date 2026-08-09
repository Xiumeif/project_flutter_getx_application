import 'package:flutter/cupertino.dart';

class TextButton extends StatelessWidget {
  const TextButton(Text text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Text("Don't have any accounts?"),
          TextButton(
            const Text('Sign up')
          )
        ],
      ),
    );
  }
}
