import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled20/presentation/blocs/courses/subcategory_bloc/subcategory_event.dart';
import 'package:untitled20/presentation/blocs/courses/subcategory_bloc/subcategory_state.dart';

import '../../../../domain/usecases/courses/subcategory_usecase.dart';

class SubCategoryBloc extends Bloc<SubCategoryEvent, SubCategoryState> {
  final GetSubCategoriesUseCase getSubCategoriesUseCase;

  SubCategoryBloc({required this.getSubCategoriesUseCase})
      : super(SubCategoryInitial()) {
    on<GetSubCategoriesEvent>(_onGetSubCategories);
  }

  Future<void> _onGetSubCategories(
    GetSubCategoriesEvent event,
    Emitter<SubCategoryState> emit,
  ) async {
    emit(SubCategoryLoading());
    try {
      final subCategories =
          await getSubCategoriesUseCase.call(event.categoryId);
      emit(SubCategoryLoaded(subCategories: subCategories));
    } catch (e) {
      emit(SubCategoryError(message: e.toString()));
    }
  }
}
