import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/courses/subcategory_entity.dart';
import '../../blocs/courses/subcategory_bloc/subcategory_bloc.dart';
import '../../blocs/courses/subcategory_bloc/subcategory_event.dart';
import '../../blocs/courses/subcategory_bloc/subcategory_state.dart';

class SubCategoryView extends StatelessWidget {
  final int categoryId;

  const SubCategoryView({Key? key, required this.categoryId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // طلب البيانات عند بناء الصفحة
    context
        .read<SubCategoryBloc>()
        .add(GetSubCategoriesEvent(categoryId: categoryId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sub Categories'),
      ),
      body: BlocBuilder<SubCategoryBloc, SubCategoryState>(
        builder: (context, state) {
          if (state is SubCategoryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is SubCategoryLoaded) {
            final List<SubCategoryEntity> subCategories = state.subCategories;
            if (subCategories.isEmpty) {
              return const Center(child: Text('No subcategories found.'));
            }
            return ListView.builder(
              itemCount: subCategories.length,
              itemBuilder: (context, index) {
                final subCategory = subCategories[index];
                return ListTile(
                  title: Text(subCategory.name),
                  subtitle: Text(
                    'Type: ${subCategory.type} - Paid: ${subCategory.isPaid == 1 ? "Yes" : "No"}',
                  ),
                  // ممكن تضيف onTap أو أي تعامل ثاني هنا
                );
              },
            );
          } else if (state is SubCategoryError) {
            return Center(child: Text('Error: ${state.message}'));
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
