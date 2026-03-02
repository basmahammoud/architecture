import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

class SignUpPromptWidget extends StatelessWidget {
  final VoidCallback onSignUp;

  const SignUpPromptWidget({super.key, required this.onSignUp});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Don't have an account?",
          style: TextStyle(color: Constants.text, fontSize: 13),
        ),
        TextButton(
          onPressed: onSignUp,
          child: const Text(
            'Sign up!',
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
