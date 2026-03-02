import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

class LogInPromptWidget extends StatelessWidget {
  final VoidCallback onLogIn;

  const LogInPromptWidget({super.key, required this.onLogIn});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Do have an account?",
          style: TextStyle(color: Constants.text, fontSize: 13),
        ),
        TextButton(
          onPressed: onLogIn,
          child: const Text(
            'Log in!',
            style: TextStyle(
              color: Constants.text,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
