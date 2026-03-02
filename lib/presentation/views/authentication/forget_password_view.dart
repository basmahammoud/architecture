import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/authenticatin/forget_password_params.dart';
import '../../../data/models/authenticatin/reset_password_params.dart';
import '../../blocs/authentication/forget_password_bloc/reset_password/reset_password_bloc.dart';
import '../../blocs/authentication/forget_password_bloc/reset_password/reset_password_event.dart';
import '../../blocs/authentication/forget_password_bloc/send_reset_code/send_reset_code_bloc.dart';
import '../../blocs/authentication/forget_password_bloc/send_reset_code/send_reset_code_event.dart';
import '../../blocs/authentication/forget_password_bloc/send_reset_code/send_reset_code_state.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmNewPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isCodeSent = false;

  void _sendResetCode() {
    if (_formKey.currentState!.validate()) {
      final params = ForgetPasswordParams(email: emailController.text.trim());
      BlocProvider.of<SendResetCodeBloc>(context).add(
        SendResetCodeButtonPressed(params: params),
      );
    }
  }

  void _resetPassword() {
    if (_formKey.currentState!.validate()) {
      final params = ResetPasswordParams(
        email: emailController.text.trim(),
        newPassword: newPasswordController.text.trim(),
        code: codeController.text.trim(),
        passwordConfirmation: confirmNewPasswordController.text.trim(),
      );
      BlocProvider.of<ResetPasswordBloc>(context).add(
        ResetPasswordButtonPressed(
          email: params.email,
          newPassword: params.newPassword,
          code: params.code,
          confirmNewPassword: params.passwordConfirmation,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text('نسيت كلمة المرور'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocListener<SendResetCodeBloc, SendResetCodeState>(
          listener: (context, state) {
            if (state is SendResetCodeLoading) {
              // ممكن تستخدم showDialog loading هنا لو حبيت
            } else if (state is SendResetCodeSuccess) {
              setState(() {
                isCodeSent = true;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            } else if (state is SendResetCodeFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error)),
              );
            }
          },
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: 'الإيميل',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال البريد الإلكتروني';
                    }
                    if (!value.contains('@')) {
                      return 'بريد إلكتروني غير صالح';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                BlocBuilder<SendResetCodeBloc, SendResetCodeState>(
                  builder: (context, state) {
                    if (state is SendResetCodeLoading) {
                      return const CircularProgressIndicator();
                    }
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _sendResetCode,
                        child: const Text('إرسال الكود'),
                      ),
                    );
                  },
                ),
                if (isCodeSent) ...[
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: codeController,
                    decoration: const InputDecoration(
                      labelText: 'أدخل الكود',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'يرجى إدخال الكود المرسل';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: newPasswordController,
                    decoration: const InputDecoration(
                      labelText: 'كلمة المرور الجديدة',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'يرجى إدخال كلمة المرور الجديدة';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: confirmNewPasswordController,
                    decoration: const InputDecoration(
                      labelText: 'تأكيد كلمة المرور الجديدة',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'يرجى تأكيد كلمة المرور الجديدة';
                      }
                      if (value != newPasswordController.text) {
                        return 'كلمة المرور غير متطابقة';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _resetPassword,
                    child: const Text('تأكيد تغيير كلمة المرور'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:untitled20/presentation/blocs/authentication/forget_password_bloc/send_reset_code/send_reset_code_bloc.dart';
// import 'package:untitled20/presentation/blocs/authentication/forget_password_bloc/send_reset_code/send_reset_code_state.dart';
//
// import '../../../data/models/authenticatin/forget_password_params.dart';
// import '../../blocs/authentication/forget_password_bloc/send_reset_code/send_reset_code_event.dart';
//
// class ForgetPasswordScreen extends StatefulWidget {
//   const ForgetPasswordScreen({Key? key}) : super(key: key);
//
//   @override
//   State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
// }
//
// class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController codeController =
//       TextEditingController(); // Controller for the reset code
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   bool isCodeSent = false; // Flag to show/hide the reset code input
//
//   void _sendResetCode() {
//     if (_formKey.currentState!.validate()) {
//       final params = ForgetPasswordParams(email: emailController.text.trim());
//       BlocProvider.of<SendResetCodeBloc>(context).add(
//         SendResetCodeButtonPressed(params: params),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('نسيت كلمة المرور'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: BlocListener<SendResetCodeBloc, SendResetCodeState>(
//           listener: (context, state) {
//             if (state is SendResetCodeLoading) {
//               // ممكن تستخدم showDialog loading هنا لو حبيت
//             } else if (state is SendResetCodeSuccess) {
//               setState(() {
//                 isCodeSent = true; // Enable the reset code input field
//               });
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(state.message)),
//               );
//               // تقدر هنا توجه المستخدم لصفحة reset password
//             } else if (state is SendResetCodeFailure) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(state.error)),
//               );
//             }
//           },
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 TextFormField(
//                   controller: emailController,
//                   decoration: const InputDecoration(
//                     labelText: 'الإيميل',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'يرجى إدخال البريد الإلكتروني';
//                     }
//                     if (!value.contains('@')) {
//                       return 'بريد إلكتروني غير صالح';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 BlocBuilder<SendResetCodeBloc, SendResetCodeState>(
//                   builder: (context, state) {
//                     if (state is SendResetCodeLoading) {
//                       return const CircularProgressIndicator();
//                     }
//                     return SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: _sendResetCode,
//                         child: const Text('إرسال الكود'),
//                       ),
//                     );
//                   },
//                 ),
//                 // Show the reset code input field after the code is sent successfully
//                 if (isCodeSent) ...[
//                   const SizedBox(height: 20),
//                   TextFormField(
//                     controller: codeController,
//                     decoration: const InputDecoration(
//                       labelText: 'أدخل الكود',
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'يرجى إدخال الكود المرسل';
//                       }
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: () {
//                       // هنا يمكنك تنفيذ المنطق للتحقق من الكود المرسل
//                     },
//                     child: const Text('تأكيد الكود'),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
