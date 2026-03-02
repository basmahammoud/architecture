import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled20/data/models/profile/edit_profile_params.dart';
import 'package:untitled20/domain/entities/profile/user_profile_entity.dart';

import '../../blocs/profile/edit_profile_bloc/edit_profile_bloc.dart';
import '../../blocs/profile/edit_profile_bloc/edit_profile_event.dart';
import '../../blocs/profile/edit_profile_bloc/edit_profile_state.dart';

class EditProfileView extends StatefulWidget {
  final UserProfileEntity profile; // 👈 استقبال بيانات الـ profile

  const EditProfileView({super.key, required this.profile});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _experienceController = TextEditingController();
  final TextEditingController _figmaController = TextEditingController();

  int? _seekingValue = 1;

  @override
  void initState() {
    super.initState();
    // 👌 تعبئة البيانات من الـ profile
    _nameController.text = widget.profile.name ?? '';
    _emailController.text = widget.profile.email ?? '';
    _phoneController.text = widget.profile.phone ?? '';
    _experienceController.text = widget.profile.experience ?? '';
    _figmaController.text = widget.profile.figma ?? '';
    _seekingValue = widget.profile.seeking ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("تعديل الملف الشخصي"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocListener<EditProfileBloc, EditProfileState>(
          listener: (context, state) {
            if (state is EditProfileSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('✅ تم تحديث البيانات بنجاح')),
              );
              Navigator.pop(context, true);
            } else if (state is EditProfileFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('❌ ${state.error}')),
              );
            }
          },
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'الاسم'),
                  validator: (value) =>
                      value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  decoration:
                      const InputDecoration(labelText: 'البريد الإلكتروني'),
                  validator: (value) =>
                      value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(labelText: 'رقم الهاتف'),
                  validator: (value) =>
                      value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _experienceController,
                  decoration: const InputDecoration(labelText: 'الخبرة'),
                  validator: (value) =>
                      value!.isEmpty ? 'هذا الحقل مطلوب' : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<int>(
                  value: _seekingValue,
                  decoration: const InputDecoration(labelText: 'نوع العمل'),
                  items: const [
                    DropdownMenuItem(value: 1, child: Text('دوام جزئي')),
                    DropdownMenuItem(value: 2, child: Text('دوام كامل')),
                    DropdownMenuItem(value: 3, child: Text('فريلانسر')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _seekingValue = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'هذا الحقل مطلوب' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _figmaController,
                  decoration:
                      const InputDecoration(labelText: 'Figma رابط أو نص'),
                ),
                const SizedBox(height: 32),
                BlocBuilder<EditProfileBloc, EditProfileState>(
                  builder: (context, state) {
                    if (state is EditProfileLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final params = EditProfileParams(
                            name: _nameController.text,
                            email: _emailController.text,
                            phone: _phoneController.text,
                            experience: _experienceController.text,
                            seeking: _seekingValue ?? 1,
                            figma: _figmaController.text,
                          );
                          context
                              .read<EditProfileBloc>()
                              .add(EditProfileButtonPressed(params: params));
                        }
                      },
                      child: const Text('حفظ التغييرات'),
                    );
                  },
                )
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
// import 'package:untitled20/data/models/profile/edit_profile_params.dart';
//
// import '../../blocs/profile/edit_profile_bloc/edit_profile_bloc.dart';
// import '../../blocs/profile/edit_profile_bloc/edit_profile_event.dart';
// import '../../blocs/profile/edit_profile_bloc/edit_profile_state.dart';
//
// class EditProfileView extends StatefulWidget {
//   const EditProfileView({super.key});
//
//   @override
//   State<EditProfileView> createState() => _EditProfileViewState();
// }
//
// class _EditProfileViewState extends State<EditProfileView> {
//   final _formKey = GlobalKey<FormState>();
//
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _experienceController = TextEditingController();
//   final TextEditingController _seekingController = TextEditingController();
//   final TextEditingController _figmaController = TextEditingController();
//   final TextEditingController _visitsController = TextEditingController();
//   // إضافة متغير لتخزين القيمة المختارة
//   int? _seekingValue = 0; // 0 -> دوام جزئي, 1 -> دوام كامل, 2 -> فريلانسر
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("تعديل الملف الشخصي"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: BlocListener<EditProfileBloc, EditProfileState>(
//           listener: (context, state) {
//             if (state is EditProfileSuccess) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('✅ تم تحديث البيانات بنجاح')),
//               );
//               Navigator.pop(context, true); // ← هنا
//             } else if (state is EditProfileFailure) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('❌ ${state.error}')),
//               );
//             }
//           },
//           child: Form(
//             key: _formKey,
//             child: ListView(
//               children: [
//                 TextFormField(
//                   controller: _nameController,
//                   decoration: const InputDecoration(labelText: 'الاسم'),
//                   validator: (value) =>
//                       value!.isEmpty ? 'هذا الحقل مطلوب' : null,
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   controller: _emailController,
//                   decoration:
//                       const InputDecoration(labelText: 'البريد الإلكتروني'),
//                   validator: (value) =>
//                       value!.isEmpty ? 'هذا الحقل مطلوب' : null,
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   controller: _phoneController,
//                   decoration: const InputDecoration(labelText: 'رقم الهاتف'),
//                   validator: (value) =>
//                       value!.isEmpty ? 'هذا الحقل مطلوب' : null,
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   controller: _experienceController,
//                   decoration: const InputDecoration(labelText: 'الخبرة'),
//                   validator: (value) =>
//                       value!.isEmpty ? 'هذا الحقل مطلوب' : null,
//                 ),
//                 const SizedBox(height: 16),
//                 // حقل seeking تم تحويله إلى DropdownButtonFormField
//                 DropdownButtonFormField<int>(
//                   value: _seekingValue,
//                   decoration: const InputDecoration(labelText: 'نوع العمل'),
//                   items: const [
//                     DropdownMenuItem(value: 0, child: Text('دوام جزئي')),
//                     DropdownMenuItem(value: 1, child: Text('دوام كامل')),
//                     DropdownMenuItem(value: 2, child: Text('فريلانسر')),
//                   ],
//                   onChanged: (value) {
//                     setState(() {
//                       _seekingValue = value;
//                     });
//                   },
//                   validator: (value) =>
//                       value == null ? 'هذا الحقل مطلوب' : null,
//                 ),
//                 const SizedBox(height: 16),
//                 TextFormField(
//                   controller: _figmaController,
//                   decoration:
//                       const InputDecoration(labelText: 'Figma رابط أو نص'),
//                 ),
//                 const SizedBox(height: 32),
//                 BlocBuilder<EditProfileBloc, EditProfileState>(
//                   builder: (context, state) {
//                     if (state is EditProfileLoading) {
//                       return const Center(child: CircularProgressIndicator());
//                     }
//                     return ElevatedButton(
//                       onPressed: () {
//                         if (_formKey.currentState!.validate()) {
//                           final params = EditProfileParams(
//                             name: _nameController.text,
//                             email: _emailController.text,
//                             phone: _phoneController.text,
//                             experience: _experienceController.text,
//                             seeking:
//                                 _seekingValue ?? 0, // تأكد من إرسال قيمة صحيحة
//                             figma: _figmaController.text,
//                           );
//                           context
//                               .read<EditProfileBloc>()
//                               .add(EditProfileButtonPressed(params: params));
//                         }
//                       },
//                       child: const Text('حفظ التغييرات'),
//                     );
//                   },
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
