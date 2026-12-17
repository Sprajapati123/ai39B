import 'package:ai39b/model/product_model.dart';
import 'package:ai39b/model/product_model.dart';
import 'package:ai39b/model/user_model.dart';
import 'package:ai39b/repo/product_repo.dart';
import 'package:ai39b/repo/user_repo.dart';
import 'package:flutter/material.dart';


class ProductViewModel extends ChangeNotifier {
  final ProductRepo _productRepo;

  ProductViewModel({required ProductRepo productRepo}) : _productRepo = productRepo;

  bool _visibility = false;

  bool get visibility => _visibility;

  updateVisibility(bool value) {
    _visibility = value;
    notifyListeners();
  }

  bool _loading = false;

  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String? _error = "";

  String? get error => _error;

  setErrorMessage(String? value) {
    _error = value;
    notifyListeners();
  }

  ProductModel? _product;

  ProductModel? get product => _product;

  List<ProductModel>? _allProduct;

  List<ProductModel>? get allProduct => _allProduct;

  Future<void> getProductById(String id) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final data = await _productRepo.getProductById(id);
      _product = data;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      _product = null;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getAllProduct() async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final data = await _productRepo.getAllProduct();
      _allProduct = data;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      _allProduct = null;
    } finally {
      setLoading(false);
    }
  }


  Future<bool> addProduct(ProductModel model) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _productRepo.addProduct(model);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteProduct(String id) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _productRepo.deleteProduct(id);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> editProduct(ProductModel model) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _productRepo.editProduct(model);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }
}
