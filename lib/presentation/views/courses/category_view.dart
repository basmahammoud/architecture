import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled20/presentation/views/courses/subcategory_view.dart';

import '../../../core/constants/constants.dart';
import '../../blocs/courses/category_bloc/category_bloc.dart';
import '../../blocs/courses/category_bloc/category_event.dart';
import '../../blocs/courses/category_bloc/category_state.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // إطلاق حدث تحميل الكاتيغوريز عند بناء الواجهة
    context.read<CategoryBloc>().add(const LoadCategoriesEvent());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          if (state is CategoryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CategoryLoaded) {
            final categories = state.categories;

            if (categories.isEmpty) {
              return const Center(child: Text('No categories available.'));
            }

            return ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return ListTile(
                  leading: Image.network(
                    '${Constants.imageUrl}storage/${category.image}',
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.image_not_supported),
                  ),
                  title: Text(category.name),
                  subtitle: Text('Type: ${category.type}'),
                  onTap: () {
                    // عند الضغط على الكاتيجوري انتقل إلى صفحة السب كاتيغوري
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SubCategoryView(categoryId: category.id),
                      ),
                    );
                  },
                );
              },
            );
          } else if (state is CategoryError) {
            return Center(
              child: Text(
                'Error: ${state.message}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else {
            return const SizedBox(); // حالة CategoryInitial
          }
        },
      ),
    );
  }
}
