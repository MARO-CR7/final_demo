import 'package:final_demo/models/product_model.dart';
import 'package:final_demo/services/product_service.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier{
  Product? product;

  Future<void> getAllProvider() async{
    product = await ProductService.getAll();
    notifyListeners();
  }
} 