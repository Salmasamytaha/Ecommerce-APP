
import 'package:ecommerce/Home/productdatasource/product_source.dart';
import 'package:ecommerce/Home/productmodel&repository/product_model.dart';
import 'package:flutter/material.dart';

class ProductRepository {
  final ProductSource remote;

  ProductRepository({required this.remote});

  Future<List<ProductModel>>getAllProducts() async{
    final list= await remote.getAllProducts();
    return list;
  }
  Future<List<String>>getAllCategories()=>remote.getAllCategories();
}