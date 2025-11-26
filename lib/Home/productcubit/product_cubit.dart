import 'package:ecommerce/Home/productmodel&repository/product_repository.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/Home/productcubit/product_state.dart' show ProductState, ProductInitial, ProductLoading, ProductLoaded, ProductError;
import 'package:ecommerce/Home/productdatasource/product_source.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class ProductCubit extends Cubit<ProductState> {
  final ProductRepository repo;

  ProductCubit(this.repo) :super(ProductInitial());
Future<void>fetchedProducts() async {
  emit(ProductLoading());
  try {
 final list= await repo.getAllProducts();
 emit(ProductLoaded(list));
  }catch(e){
    emit(ProductError(e.toString()));
  }
}

}