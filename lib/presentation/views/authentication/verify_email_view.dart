import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/authenticatin/verify_email_params.dart';
import '../../blocs/authentication/verify_email_bloc/verify_email_bloc.dart';
import '../../blocs/authentication/verify_email_bloc/verify_email_event.dart';
import '../../blocs/authentication/verify_email_bloc/verify_email_state.dart';
import '../../widgets/custom_gradient_button.dart';
import '../../widgets/wave_blob_widget.dart';
import 'login_view.dart';

class VerifyEmailView extends StatefulWidget {
  final String email; // إضافة متغير لتلقي البريد الإلكتروني

  VerifyEmailView(
      {required this.email}); // استلام البريد الإلكتروني من واجهة تسجيل الدخول

  @override
  _VerifyEmailViewState createState() => _VerifyEmailViewState();
}

class _VerifyEmailViewState extends State<VerifyEmailView> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Timer.periodic(const Duration(milliseconds: 0), (timer) {
        setState(() {});
      });
    });
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Verify Email')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocListener<VerifyEmailBloc, VerifyEmailState>(
          listener: (context, state) {
            if (state is VerifyEmailFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error)),
              );
            } else if (state is VerifyEmailSuccess) {
              // الانتقال إلى صفحة تسجيل الدخول عند النجاح
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginView()),
              );
            }
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // رسالة فوق المربعات
              Text(
                'Please Check Your Email.\nWe\'ve sent a code to ${widget.email}',
                style: TextStyle(color: Colors.purpleAccent, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      WaveBlobWidget(),
                      SizedBox(
                        width: 40,
                        child: TextField(
                          controller: _controllers[index],
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          maxLength: 1,
                          decoration: InputDecoration(
                            counterText: '',
                            border: InputBorder.none, // إزالة الحدود
                          ),
                          onChanged: (value) {
                            if (value.length == 1 && index < 5) {
                              FocusScope.of(context)
                                  .nextFocus(); // الانتقال إلى الحقل التالي
                            }
                          },
                        ),
                      ),
                    ],
                  );
                }),
              ),
              SizedBox(height: 20),
              BlocBuilder<VerifyEmailBloc, VerifyEmailState>(
                builder: (context, state) {
                  if (state is VerifyEmailLoading) {
                    return Center(child: CircularProgressIndicator());
                  } else {
                    return CustomGradientButton(
                      text: 'Verify Email',
                      onPressed: () {
                        String code = _controllers
                            .map((controller) => controller.text)
                            .join(); // دمج القيم من المربعات
                        final params = VerifyEmailParams(
                          email:
                              widget.email, // استخدام البريد الإلكتروني المستلم
                          code: code,
                        );
                        context
                            .read<VerifyEmailBloc>()
                            .add(VerifyEmailRequested(params));
                      },
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class WaveBlobWidget extends StatelessWidget {
//   const WaveBlobWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 60, // ضبط العرض ليكون مناسبًا
//       height: 60, // ضبط الارتفاع ليكون مناسبًا
//       decoration: BoxDecoration(
//         color: Colors.transparent,
//         borderRadius: BorderRadius.circular(8.0),
//       ),
//       child: WaveBlob(
//         blobCount: 2,
//         centerCircle: false,
//         overCircle: true,
//         colors: [
//           const Color(0xff9949ab).withOpacity(0.3),
//           const Color(0xffe7dde0).withOpacity(0.3),
//         ],
//         child: SizedBox.shrink(),
//       ),
//     );
//   }
// }
