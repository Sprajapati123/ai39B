import 'package:ai39b/model/product_model.dart';
import 'package:ai39b/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class ProductRepo {


  //database
  Future<void> addProduct(ProductModel model);
  Future<void> editProduct(ProductModel model);
  Future<void> deleteProduct(String id);
  Future<ProductModel> getProductById(String id);
  Future<List<ProductModel>> getAllProduct();




}