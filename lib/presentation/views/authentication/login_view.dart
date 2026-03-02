// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../core/constants/constants.dart';
// import '../../../data/models/auth_login_params.dart';
// import '../../blocs/authentication/login_bloc/login_bloc.dart';
// import '../../blocs/authentication/login_bloc/login_event.dart';
// import '../../blocs/authentication/login_bloc/login_state.dart';
// import '../../widgets/custom_gradient_button.dart';
// import '../../widgets/custom_text_field.dart';
// import '../../widgets/signup_prompt.dart';
// import '../../widgets/wave_blob_painter.dart';
//
// class LoginView extends StatefulWidget {
//   const LoginView({Key? key}) : super(key: key);
//
//   @override
//   State<LoginView> createState() => _LoginViewState();
// }
//
// class _LoginViewState extends State<LoginView> {
//   final _formKey = GlobalKey<FormState>();
//
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   bool rememberMe = false;
//   @override
//   void dispose() {
//     emailController.dispose();
//     passwordController.dispose();
//     super.dispose();
//   }
//
//   void _onLoginButtonPressed() {
//     if (_formKey.currentState!.validate()) {
//       final loginParams = LoginParams(
//         email: emailController.text,
//         password: passwordController.text,
//       );
//
//       context
//           .read<LoginBloc>()
//           .add(LoginButtonPressed(loginParams: loginParams));
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Constants.primaryGradientStart,
//                   Constants.primaryGradientEnd
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//           ),
//           // البلوب ويف
//           CustomPaint(
//             size: MediaQuery.of(context).size,
//             painter: WaveBlobPainter(),
//           ),
//           // الفورم
//           Center(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(24),
//               child: BlocConsumer<LoginBloc, LoginState>(
//                 listener: (context, state) {
//                   if (state is LoginSuccess) {
//                     Constants.authToken = state.loginEntity.accessToken;
//                     print(
//                         "التوكن في اللوغ ان: ${state.loginEntity.accessToken}");
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(content: Text('تم تسجيل الدخول بنجاح!')),
//                     );
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => const NextScreen()),
//                     );
//                   } else if (state is LoginFailure) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text(state.message)),
//                     );
//                   }
//                 },
//                 builder: (context, state) {
//                   return Form(
//                     key: _formKey,
//                     child: Column(
//                       children: [
//                         const SizedBox(height: 16),
//                         const Text(
//                           'Sign In',
//                           style: TextStyle(
//                               color: Constants.text,
//                               fontSize: 28,
//                               fontWeight: FontWeight.bold),
//                         ),
//                         const SizedBox(height: 24),
//                         CustomTextField(
//                           controller: emailController,
//                           hintText: "Email",
//                           prefixIcon: Icons.mail_outline_outlined,
//                           obscureText: true,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'يرجى إدخال اسم المستخدم';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 16),
//                         CustomTextField(
//                           controller: passwordController,
//                           hintText: "Password",
//                           prefixIcon: Icons.no_encryption_gmailerrorred,
//                           obscureText: true,
//                           validator: (value) {
//                             if (value == null || value.isEmpty) {
//                               return 'يرجى إدخال كلمة المرور';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 16),
//                         Row(
//                           children: [
//                             Checkbox(
//                               value: rememberMe,
//                               activeColor: Constants.ActiveColor,
//                               checkColor: Constants.CheckColor,
//                               onChanged: (value) {
//                                 setState(() {
//                                   rememberMe = value!;
//                                 });
//                               },
//                             ),
//                             const Text('Remember me',
//                                 style: TextStyle(color: Constants.text)),
//                             const Spacer(),
//                             TextButton(
//                               onPressed: () {},
//                               child: const Text('Forgot password?',
//                                   style: TextStyle(color: Constants.text)),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 20),
//                         state is LoginLoading
//                             ? const CircularProgressIndicator(
//                                 color: Constants.text)
//                             : Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   // الزر
//                                   CustomGradientButton(
//                                     text: 'LOGIN',
//                                     onPressed: _onLoginButtonPressed,
//                                   ),
//
//                                   const SizedBox(width: 20),
//
//                                   // النص و Sign up
//                                   SignUpPromptWidget(onSignUp: () {
//                                     // أكشن التسجيل
//                                   })
//                                 ],
//                               ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled20/presentation/views/authentication/register_view.dart';

import '../../../core/constants/constants.dart';
import '../../../data/models/authenticatin/auth_login_params.dart';
import '../../blocs/authentication/login_bloc/login_bloc.dart';
import '../../blocs/authentication/login_bloc/login_event.dart';
import '../../blocs/authentication/login_bloc/login_state.dart';
import '../../widgets/custom_gradient_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/signup_prompt.dart';
import '../../widgets/wave_blob_painter.dart';
import '../Home/home_view.dart';
import 'forget_password_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _onLoginButtonPressed() {
    if (_formKey.currentState!.validate()) {
      final loginParams = LoginParams(
        email: emailController.text,
        password: passwordController.text,
      );

      context
          .read<LoginBloc>()
          .add(LoginButtonPressed(loginParams: loginParams));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Constants.primaryGradientStart,
                  Constants.primaryGradientEnd
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // البلوب ويف
          CustomPaint(
            size: Size(ScreenUtil().screenWidth, ScreenUtil().screenHeight),
            painter: WaveBlobPainter(),
          ),
          // الفورم
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: BlocConsumer<LoginBloc, LoginState>(
                listener: (context, state) {
                  if (state is LoginSuccess) {
                    Constants.authToken = state.loginEntity.accessToken;
                    print(
                        "التوكن في اللوغ ان: ${state.loginEntity.accessToken}");
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('تم تسجيل الدخول بنجاح!')),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage()),
                    );
                  } else if (state is LoginFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.message)),
                    );
                  }
                },
                builder: (context, state) {
                  return Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        SizedBox(height: 16.h),
                        Text(
                          'Sign In',
                          style: TextStyle(
                              color: Constants.text,
                              fontSize: 28.sp,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 24.h),
                        CustomTextField(
                          controller: emailController,
                          hintText: "Email",
                          prefixIcon: Icons.mail_outline_outlined,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'يرجى إدخال اسم المستخدم';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h),
                        CustomTextField(
                          controller: passwordController,
                          obscureText: true,
                          hintText: "Password",
                          prefixIcon: Icons.no_encryption_gmailerrorred,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'يرجى إدخال كلمة المرور';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h),
                        Row(
                          children: [
                            Checkbox(
                              value: rememberMe,
                              activeColor: Constants.ActiveColor,
                              checkColor: Constants.CheckColor,
                              onChanged: (value) {
                                setState(() {
                                  rememberMe = value!;
                                });
                              },
                            ),
                            Text('Remember me',
                                style: TextStyle(
                                    color: Constants.text, fontSize: 14.sp)),
                            const Spacer(),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const ForgetPasswordScreen()),
                                );
                              },
                              child: Text(
                                'Forgot password?',
                                style: TextStyle(
                                    color: Constants.text, fontSize: 14.sp),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20.h),
                        state is LoginLoading
                            ? const CircularProgressIndicator(
                                color: Constants.text)
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomGradientButton(
                                    text: 'LOGIN',
                                    onPressed: _onLoginButtonPressed,
                                  ),
                                  SizedBox(width: 20.w),
                                  SignUpPromptWidget(
                                    onSignUp: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                RegisterScreen()),
                                      );
                                    },
                                  ),
                                ],
                              ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class NextScreen extends StatelessWidget {
  const NextScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الشاشة الرئيسية")),
      body: Center(child: const Text("تم تسجيل الدخول بنجاح!")),
    );
  }
}
