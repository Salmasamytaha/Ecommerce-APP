import 'package:device_preview/device_preview.dart';

import 'package:ecommerce/apiservice/api_service.dart';

import 'package:flutter/material.dart';

import '../productmodel&repository/product_model.dart';

class ProductSource {
  final ApiService api;

  ProductSource({required this.api});
  Future<List<ProductModel>> getAllProducts() async{
    final res=await api.get('products');
    final data=res.data;
    if(data==null)return [];
    final list=(data['products']as List).cast<Map<String,dynamic>>();
    return list.map((e)=>ProductModel.fromJson(e)).toList();
  }
  Future<List<String>> getAllCategories() async{
    final res=await api.get('products/categories');
    if(res.data==null)return [];
    return(res.data as List).map((e)=>e['name'].toString()).toList();
  }

}