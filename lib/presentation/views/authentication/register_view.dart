//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../core/constants/constants.dart';
// import '../../../data/models/authenticatin/auth_register_params.dart';
// import '../../blocs/authentication/login_bloc/login_state.dart';
// import '../../blocs/authentication/register_cubit/register_bloc.dart';
// import '../../blocs/authentication/register_cubit/register_event.dart';
// import '../../blocs/authentication/register_cubit/register_state.dart';
// import '../../widgets/custom_gradient_button.dart';
// import '../../widgets/custom_text_field.dart';
// import '../../widgets/login_prompt.dart';
// import '../../widgets/wave_blob_painter.dart';
// import 'login_view.dart';
//
// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({Key? key}) : super(key: key);
//
//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }
//
// class _RegisterScreenState extends State<RegisterScreen> {
//   final _formKey = GlobalKey<FormState>();
//
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final confirmPasswordController = TextEditingController();
//   final phoneController = TextEditingController();
//   final experienceController = TextEditingController();
//   final figmaController = TextEditingController();
//   final seekingController = TextEditingController();
//
//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     passwordController.dispose();
//     confirmPasswordController.dispose();
//     phoneController.dispose();
//     experienceController.dispose();
//     figmaController.dispose();
//     seekingController.dispose();
//     super.dispose();
//   }
//
//   void _onRegisterButtonPressed() {
//     if (_formKey.currentState!.validate()) {
//       final params = RegisterParams(
//         name: nameController.text,
//         email: emailController.text,
//         password: passwordController.text,
//         phone: phoneController.text.isEmpty ? "" : phoneController.text,
//         passwordConfirmation: confirmPasswordController.text,
//         experience:
//             experienceController.text.isEmpty ? "" : experienceController.text,
//         figma: figmaController.text.isEmpty ? null : figmaController.text,
//         seeking: int.tryParse(seekingController.text) ?? 0,
//       );
//       context
//           .read<RegisterBloc>()
//           .add(RegisterButtonPressed(registerParams: params));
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
//             size: Size(ScreenUtil().screenWidth, ScreenUtil().screenHeight),
//             painter: WaveBlobPainter(),
//           ),
//           // الفورم
//           Center(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.all(24.w),
//               child: BlocConsumer<RegisterBloc, RegisterState>(
//                 listener: (context, state) {
//                   if (state is RegisterSuccess) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(content: Text("تم التسجيل بنجاح")),
//                     );
//
//                     Constants.authToken = state.registerEntity.accessToken;
//                     print(
//                         "التوكن في الريجيستر: ${state.registerEntity.accessToken}");
//
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) =>
//                               const NextScreen()), // استبدل بـ الشاشة المطلوبة
//                     );
//                   } else if (state is RegisterFailure) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text('فشل التسجيل: ${state.message}')),
//                     );
//                   }
//                 },
//                 builder: (context, state) {
//                   return Form(
//                     key: _formKey,
//                     child: Column(
//                       children: [
//                         SizedBox(height: 16.h),
//                         Text(
//                           'Sign Up',
//                           style: TextStyle(
//                               color: Constants.text,
//                               fontSize: 28.sp,
//                               fontWeight: FontWeight.bold),
//                         ),
//                         SizedBox(height: 24.h),
//                         CustomTextField(
//                           controller: nameController,
//                           hintText: "Name",
//                           prefixIcon: Icons.person,
//                           validator: (value) =>
//                               value!.isEmpty ? "الحقل مطلوب" : null,
//                         ),
//                         SizedBox(height: 16.h),
//                         CustomTextField(
//                           controller: emailController,
//                           hintText: "Email",
//                           prefixIcon: Icons.mail_outline_outlined,
//                           validator: (value) =>
//                               value!.isEmpty ? "الحقل مطلوب" : null,
//                         ),
//                         SizedBox(height: 16.h),
//                         CustomTextField(
//                           controller: passwordController,
//                           hintText: "Password",
//                           prefixIcon: Icons.no_encryption_gmailerrorred,
//                           obscureText: true,
//                           validator: (value) =>
//                               value!.isEmpty ? "الحقل مطلوب" : null,
//                         ),
//                         SizedBox(height: 16.h),
//                         CustomTextField(
//                           controller: confirmPasswordController,
//                           obscureText: true,
//                           hintText:
//                               "Password Confirmation", // إضافة حقل تأكيد كلمة المرور
//                           prefixIcon: Icons.password,
//                           validator: (value) {
//                             if (value!.isEmpty) {
//                               return "الحقل مطلوب";
//                             }
//                             if (value != passwordController.text) {
//                               return "كلمة المرور غير متطابقة";
//                             }
//                             return null;
//                           },
//                         ),
//                         SizedBox(height: 20.h),
//                         state is LoginLoading
//                             ? const CircularProgressIndicator(
//                                 color: Constants.text)
//                             : Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   CustomGradientButton(
//                                     text: 'Register',
//                                     onPressed: _onRegisterButtonPressed,
//                                   ),
//                                   SizedBox(width: 20.w),
//                                   LogInPromptWidget(
//                                     onLogIn: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                             builder: (context) => LoginView()),
//                                       );
//                                     },
//                                   ),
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
//
// class NextScreen extends StatelessWidget {
//   const NextScreen({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("الشاشة الرئيسية")),
//       body: Center(child: const Text("تم تسجيل الدخول بنجاح!")),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:untitled20/presentation/views/authentication/verify_email_view.dart';

import '../../../core/constants/constants.dart';
import '../../../data/models/authenticatin/auth_register_params.dart';
import '../../blocs/authentication/register_cubit/register_bloc.dart';
import '../../blocs/authentication/register_cubit/register_event.dart';
import '../../blocs/authentication/register_cubit/register_state.dart';
import '../../widgets/custom_gradient_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/login_prompt.dart';
import '../../widgets/wave_blob_painter.dart';
import 'login_view.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();
  final experienceController = TextEditingController();
  final figmaController = TextEditingController();
  final birthDateController = TextEditingController();

  int? selectedSeeking = 1;
  DateTime? selectedBirthDate;
  int currentStep = 1;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    experienceController.dispose();
    figmaController.dispose();
    birthDateController.dispose();
    super.dispose();
  }

  void _onRegisterButtonPressed() {
    if (_formKey.currentState!.validate()) {
      debugPrint("Selected Seeking: $selectedSeeking"); // تتبع القيمة
      final params = RegisterParams(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
        phone: phoneController.text.isEmpty ? "" : phoneController.text,
        passwordConfirmation: confirmPasswordController.text,
        experience:
            experienceController.text.isEmpty ? "" : experienceController.text,
        figma: figmaController.text.isEmpty ? null : figmaController.text,
        seeking: selectedSeeking ?? 0,
        birthDate: birthDateController.text.isEmpty
            ? null
            : DateTime.parse(birthDateController.text),
      );
      debugPrint("Register Params: ${params.toString()}"); // تتبع المعلمات
      context.read<RegisterBloc>().add(
            RegisterButtonPressed(registerParams: params),
          );
    }
  }

  Future<void> _selectBirthDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedBirthDate ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: "اختر تاريخ الميلاد",
    );
    if (picked != null && picked != selectedBirthDate) {
      setState(() {
        selectedBirthDate = picked;
        birthDateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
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
                colors: [Constants.try4, Colors.black87],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          CustomPaint(
            size: Size(ScreenUtil().screenWidth, ScreenUtil().screenHeight),
            painter: WaveBlobPainter(),
          ),
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: BlocConsumer<RegisterBloc, RegisterState>(
                listener: (context, state) {
                  if (state is RegisterSuccess) {
                    print("✅ تم التسجيل بنجاح");
                    print(
                        "✅ Access Token: ${state.registerEntity.accessToken}");
                    if (state.registerEntity.accessToken != null) {
                      Constants.authToken = state.registerEntity.accessToken!;
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              VerifyEmailView(email: emailController.text),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text(
                                "تم التسجيل بنجاح ولكن لم يتم استقبال التوكن")),
                      );
                    }
                  } else if (state is RegisterFailure) {
                    print("❌ فشل التسجيل: ${state.message}");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('فشل التسجيل: ${state.message}')),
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
                          'Sign Up',
                          style: TextStyle(
                              color: Constants.text,
                              fontSize: 28.sp,
                              fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 24.h),
                        if (currentStep == 1) ...[
                          CustomTextField(
                            controller: nameController,
                            hintText: "Name",
                            prefixIcon: Icons.person,
                            validator: (value) =>
                                value!.isEmpty ? "الحقل مطلوب" : null,
                          ),
                          SizedBox(height: 16.h),
                          CustomTextField(
                            controller: emailController,
                            hintText: "Email",
                            prefixIcon: Icons.mail_outline_outlined,
                            validator: (value) =>
                                value!.isEmpty ? "الحقل مطلوب" : null,
                          ),
                          SizedBox(height: 16.h),
                          CustomTextField(
                            controller: passwordController,
                            hintText: "Password",
                            prefixIcon: Icons.lock_outline,
                            obscureText: true,
                            validator: (value) =>
                                value!.isEmpty ? "الحقل مطلوب" : null,
                          ),
                          SizedBox(height: 16.h),
                          CustomTextField(
                            controller: confirmPasswordController,
                            hintText: "Password Confirmation",
                            prefixIcon: Icons.lock_outline,
                            obscureText: true,
                            validator: (value) {
                              if (value!.isEmpty) return "الحقل مطلوب";
                              if (value != passwordController.text)
                                return "كلمة المرور غير متطابقة";
                              return null;
                            },
                          ),
                          SizedBox(height: 24.h),
                          CustomGradientButton(
                            text: 'التالي',
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                setState(() {
                                  currentStep = 2;
                                });
                              }
                            },
                          ),
                        ] else ...[
                          CustomTextField(
                            controller: phoneController,
                            hintText: "Phone",
                            prefixIcon: Icons.phone,
                          ),
                          SizedBox(height: 16.h),
                          CustomTextField(
                            controller: experienceController,
                            hintText: "Experience",
                            prefixIcon: Icons.work_outline,
                          ),
                          SizedBox(height: 16.h),
                          CustomTextField(
                            controller: figmaController,
                            hintText: "Figma URL (اختياري)",
                            prefixIcon: Icons.link,
                          ),
                          SizedBox(height: 16.h),
                          GestureDetector(
                            onTap: () => _selectBirthDate(context),
                            child: AbsorbPointer(
                              child: CustomTextField(
                                controller: birthDateController,
                                hintText: "Birth Date",
                                prefixIcon: Icons.calendar_today_outlined,
                                validator: (value) =>
                                    value!.isEmpty ? "الحقل مطلوب" : null,
                              ),
                            ),
                          ),
                          SizedBox(height: 16.h),
                          SizedBox(
                            width: 300.w,
                            height: 35.h,
                            child: DropdownButtonFormField<int>(
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 2.h, horizontal: 35.w),
                                filled: true,
                                fillColor: Colors.white.withOpacity(0.9),
                                hintText: "نوع العمل",
                                hintStyle: const TextStyle(
                                    fontSize: 14, color: Colors.grey),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.r),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              value: selectedSeeking,
                              icon: const Icon(Icons.arrow_drop_down),
                              items: const [
                                DropdownMenuItem(
                                    value: 1, child: Text("دوام جزئي")),
                                DropdownMenuItem(
                                    value: 2, child: Text("دوام كامل")),
                                DropdownMenuItem(
                                    value: 3, child: Text("فريلانسر")),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  selectedSeeking = value;
                                });
                              },
                              validator: (value) =>
                                  value == null ? "الحقل مطلوب" : null,
                            ),
                          ),
                          SizedBox(height: 24.h),
                          state is RegisterLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CustomGradientButton(
                                      text: 'Register',
                                      onPressed: _onRegisterButtonPressed,
                                    ),
                                    SizedBox(width: 20.w),
                                    LogInPromptWidget(
                                      onLogIn: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  const LoginView()),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                        ],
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
      body: const Center(child: Text("تم تسجيل الدخول بنجاح!")),
    );
  }
}
