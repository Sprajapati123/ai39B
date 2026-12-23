import 'package:ai39b/model/product_model.dart';
import 'package:ai39b/model/user_model.dart';
import 'package:ai39b/repo/product_repo.dart';
import 'package:ai39b/repo/user_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProductRepoImpl implements ProductRepo {
  final FirebaseFirestore firestore;

  ProductRepoImpl({FirebaseFirestore ? db})
      : firestore = db ?? FirebaseFirestore.instance;

  // final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<void> addProduct(ProductModel model) async {
    final id = firestore
        .collection("product")
        .doc()
        .id;
    model.id = id;
    return await firestore.collection("product").doc(id).set(model.toMap());
  }

  @override
  Future<void> deleteProduct(String id) async {
    return await firestore.collection("product").doc(id).delete();
  }

  @override
  Future<void> editProduct(ProductModel model) async {
    return await firestore
        .collection("product")
        .doc(model.id)
        .update(model.toMap());
  }

  @override
  Future<List<ProductModel>> getAllProduct() async {
    final data = await firestore.collection("product").get();

    List<ProductModel> allProduct = [];

    for (int i = 0; i < data.docs.length; i++) {
      allProduct.add(ProductModel.fromMap(data.docs[i].data()));
    }
    return allProduct;
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    final response = await firestore.collection("product").doc(id).get();

    final product = response.data();

    if (product == null) {
      throw Exception("unable to fetch product");
    }
    return ProductModel.fromMap(product);
  }
}
