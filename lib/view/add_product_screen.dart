import 'dart:math';

import 'package:ai39b/model/product_model.dart';
import 'package:ai39b/viewmodel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class AddProductScreen extends StatefulWidget {
  final productId;

  const AddProductScreen({super.key, this.productId});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController descController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.productId != null) {
        context.read<ProductViewModel>().getProductById(widget.productId);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();

    if (vm.product != null && widget.productId != null) {
      nameController.text = vm.product?.name ?? "";
      priceController.text = vm.product!.price.toString();
      descController.text = vm.product?.description ?? "";
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.productId == null ? "Add Product" : "Update Product",
        ),
      ),
      body: vm.loading
          ? CircularProgressIndicator()
          : Column(
              children: [

                
                TextFormField(
                  controller: nameController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    // label: Text("Email"),
                    hint: Text("product name"),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),

                    // errorBorder: ,
                    // disabledBorder: ,
                  ),
                ),

                SizedBox(height: 20),

                TextFormField(
                  controller: priceController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    // label: Text("Email"),
                    hint: Text("Rs 20"),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    // errorBorder: ,
                    // disabledBorder: ,
                  ),
                ),

                SizedBox(height: 20),

                TextFormField(
                  controller: descController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    // label: Text("Email"),
                    hint: Text("product description"),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    // errorBorder: ,
                    // disabledBorder: ,
                  ),
                ),

                SizedBox(height: 20),
                vm.loading
                    ? CircularProgressIndicator()
                    : SizedBox(
                        height: 50,
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () async {
                            final model = ProductModel(
                              id: widget.productId ?? "",
                              name: nameController.text,
                              price: double.parse(priceController.text),
                              description: descController.text,
                            );
                            if (widget.productId == null) {
                              final success = await vm.addProduct(model);
                              if (success) {
                                Fluttertoast.showToast(
                                  msg: "product added successfully",
                                );
                                Navigator.pop(context);
                              } else {
                                Fluttertoast.showToast(msg: vm.error.toString());
                              }
                            } else {
                              final success = await vm.editProduct(model);
                              if (success) {
                                Fluttertoast.showToast(
                                  msg: "product updated successfully",
                                );
                                Navigator.pop(context);
                              } else {
                                Fluttertoast.showToast(msg: vm.error.toString());
                              }
                            }

                          },
                          child: Text(
                            widget.productId == null
                                ? "Add Product"
                                : "Update Product",
                          ),
                        ),
                      ),
              ],
            ),
    );
  }
}
