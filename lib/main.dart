import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:http/http.dart' as http;
import 'package:untitled20/core/network/call_api_service.dart';
import 'package:untitled20/data/data_source/authentication/verify_email_remote_source.dart';
import 'package:untitled20/data/repositories/authentication/verify_email_repository_impl.dart';
import 'package:untitled20/presentation/blocs/authentication/forget_password_bloc/reset_password/reset_password_bloc.dart';
import 'package:untitled20/presentation/blocs/authentication/forget_password_bloc/send_reset_code/send_reset_code_bloc.dart';
import 'package:untitled20/presentation/blocs/authentication/login_bloc/login_bloc.dart';
import 'package:untitled20/presentation/blocs/authentication/register_cubit/register_bloc.dart';
import 'package:untitled20/presentation/blocs/authentication/verify_email_bloc/verify_email_bloc.dart';
import 'package:untitled20/presentation/blocs/courses/category_bloc/category_bloc.dart';
import 'package:untitled20/presentation/blocs/courses/subcategory_bloc/subcategory_bloc.dart';
import 'package:untitled20/presentation/blocs/profile/edit_profile_bloc/edit_profile_bloc.dart';
import 'package:untitled20/presentation/blocs/profile/profile_bloc/user_profile_bloc.dart';
import 'package:untitled20/presentation/views/courses/category_view.dart';

import 'data/data_source/authentication/login_remote_source.dart';
import 'data/data_source/authentication/register_remote_source.dart';
import 'data/data_source/authentication/reset_password_remote_source.dart';
import 'data/data_source/authentication/send_reset_code_remote_source.dart';
import 'data/data_source/courses/category_remote_source.dart';
import 'data/data_source/courses/subcategory_remote_source.dart';
import 'data/data_source/profile/edit_profile_remote_source.dart';
import 'data/data_source/profile/user_profile_remote_source.dart';
import 'data/models/designs/drawing_board_data.dart';
import 'data/models/designs/image_data.dart';
import 'data/models/designs/offset_adapter.dart';
import 'data/models/designs/page_data.dart';
import 'data/models/designs/shape_data.dart';
import 'data/models/designs/text_data.dart';
import 'data/repositories/authentication/login_repository_impl.dart';
import 'data/repositories/authentication/register_repository_impl.dart';
import 'data/repositories/authentication/reset_password_repository_impl.dart';
import 'data/repositories/authentication/send_reset_code_repository_impl.dart';
import 'data/repositories/courses/category_repository_impl.dart';
import 'data/repositories/courses/subcategory_repository_impl.dart';
import 'data/repositories/profile/edit_profile_repository_impl.dart';
import 'data/repositories/profile/user_profile_repository_impl.dart';
import 'domain/usecases/authentication/auth_login_usecase.dart';
import 'domain/usecases/authentication/auth_register_usecase.dart';
import 'domain/usecases/courses/category_usecase.dart';
import 'domain/usecases/courses/subcategory_usecase.dart';
import 'domain/usecases/profile/edit_profile_usecase.dart';
import 'domain/usecases/profile/user_profile_usecase.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // init Hive
  await Hive.initFlutter();
  // Register Adapters
  Hive.registerAdapter(PageDataAdapter());
  Hive.registerAdapter(ElementDataAdapter());
  Hive.registerAdapter(ShapeModelAdapter());
  Hive.registerAdapter(TextModelAdapter());
  Hive.registerAdapter(ImageModelAdapter());
  Hive.registerAdapter(DrawingBoardModelAdapter());
  Hive.registerAdapter(DrawingPathAdapter());
  Hive.registerAdapter(OffsetAdapter());
  Hive.registerAdapter(ColorAdapter());
  // Open Boxes
  await Hive.openBox<PageData>('pagesBox');
  await Hive.openBox<ElementData>('elementsBox');
  await Hive.openBox<ShapeModel>('shapesBox');
  await Hive.openBox<TextModel>('textBox');

  final callApiService = CallApiService(client: http.Client());

  // Verify Email
  final verifyEmailRemoteSource =
      VerifyEmailRemoteSourceImpl(apiService: callApiService);
  final verifyEmailRepository = VerifyEmailRepositoryImpl(
      verifyEmailRemoteSource: verifyEmailRemoteSource);
  // final verifyEmailUseCase =
  //     VerifyEmailUseCase(verifyemailRepository: verifyEmailRepository);

  // Register
  final registerRemoteSource =
      RegisterRemoteSourceImpl(callApiService: callApiService);
  final registerRepository =
      RegisterRepositoryImpl(registerRemoteSource: registerRemoteSource);
  final registerUseCase = RegisterUseCase(authRepository: registerRepository);

  // Login
  final loginRemoteSource =
      LoginRemoteSourceImpl(callApiService: callApiService);
  final loginRepository =
      LoginRepositoryImpl(loginRemoteSource: loginRemoteSource);
  final loginUseCase = LoginUseCase(authRepository: loginRepository);

  // User Profile
  final userProfileRemoteSource =
      UserProfileRemoteSourceImpl(apiService: callApiService);
  final userProfileRepository =
      UserProfileRepositoryImpl(remoteSource: userProfileRemoteSource);
  final userProfileUseCase =
      UserProfileUseCase(userProfileRepository: userProfileRepository);

  // Edit Profile
  final editProfileRemoteSource =
      EditProfileRemoteSourceImpl(apiService: callApiService);
  final editProfileRepository =
      EditProfileRepositoryImpl(remoteSource: editProfileRemoteSource);
  final editProfileUseCase =
      EditProfileUseCase(editProfileRepository: editProfileRepository);

  // Send Reset Code
  final sendResetCodeRemoteSource =
      SendResetCodeRemoteSourceImpl(apiService: callApiService);
  final sendResetCodeRepository = SendResetCodeRepositoryImpl(
      sendResetCodeRemoteSource: sendResetCodeRemoteSource);

  // Reset Password
  final resetPasswordRemoteSource =
      ResetPasswordRemoteSourceImpl(apiService: callApiService);
  final resetPasswordRepository = ResetPasswordRepositoryImpl(
      resetPasswordRemoteSource: resetPasswordRemoteSource);

  // إعداد Category RemoteSource و Repository و UseCase
  final categoryRemoteSource =
      CategoryRemoteSourceImpl(apiService: callApiService);
  final categoryRepository =
      CategoryRepositoryImpl(remoteSource: categoryRemoteSource);
  final categoryUseCase =
      GetCategoriesUseCase(categoryRepository: categoryRepository);

  // SubCategory ✅
  final subCategoryRemoteSource =
      SubCategoryRemoteSourceImpl(apiService: callApiService);
  final subCategoryRepository =
      SubCategoryRepositoryImpl(remoteSource: subCategoryRemoteSource);
  final subCategoryUseCase =
      GetSubCategoriesUseCase(subCategoryRepository: subCategoryRepository);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => RegisterBloc(registerUseCase: registerUseCase),
        ),
        BlocProvider(
          create: (context) => LoginBloc(loginUseCase: loginUseCase),
        ),
        BlocProvider(
          create: (context) => UserProfileBloc(useCase: userProfileUseCase),
        ),
        BlocProvider(
          create: (context) =>
              EditProfileBloc(editProfileUseCase: editProfileUseCase),
        ),
        BlocProvider(
          create: (context) =>
              SendResetCodeBloc(repository: sendResetCodeRepository),
        ),
        BlocProvider(
          create: (context) =>
              ResetPasswordBloc(repository: resetPasswordRepository),
        ),
        BlocProvider(
          create: (context) =>
              VerifyEmailBloc(repository: verifyEmailRepository),
        ),

        // إضافة CategoryBloc هنا
        BlocProvider(
          create: (context) =>
              CategoryBloc(getCategoriesUseCase: categoryUseCase),
        ),

        BlocProvider(
          create: (context) =>
              SubCategoryBloc(getSubCategoriesUseCase: subCategoryUseCase),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: CategoryView(),
        ),
      ),
    ),
  );
}

// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:untitled20/presentation/views/authentication/register_view.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> {
//   @override
//   void initState() {
//     super.initState();
//
//     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//       Timer.periodic(const Duration(milliseconds: 0), (timer) {
//         setState(() {});
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Blob Wave Animation',
//       theme: ThemeData(
//         brightness: Brightness.dark,
//         useMaterial3: true,
//       ),
//       home: Scaffold(
//           // backgroundColor: const Color.fromARGB(255, 27, 34, 42),
//           backgroundColor: Colors.white,
//           body: RegisterScreen()),
//     );
//   }
// }
