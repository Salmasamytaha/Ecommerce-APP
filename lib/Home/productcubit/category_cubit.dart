import 'package:ecommerce/Home/productdatasource/product_source.dart';
import 'package:ecommerce/Home/productmodel&repository/product_repository.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryCubit extends Cubit <List<String>> {
  final ProductRepository repo;
  CategoryCubit(this.repo):super([]);
  Future<void>fetchedCategories()async{
    try{
     final categories=await repo.getAllCategories();
     emit(categories);
    }catch(_){
      emit([]);
    }
  }
}