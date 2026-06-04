import 'package:demo_state_management_app/models/product.dart';
import 'package:demo_state_management_app/servics/product_service.dart';
import 'package:flutter/material.dart';

class ProductFormScreen extends StatefulWidget {
  Product? product;
  ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  var productNameController = TextEditingController();
  var productPriceController = TextEditingController();
  var productDiscountController = TextEditingController();
  var productService = ProductService();

  @override
  void initState() {
    if (widget.product != null) {
      productNameController.text = "${widget.product?.title}";
      productPriceController.text = "${widget.product?.price}";
      productDiscountController.text = "${widget.product?.discount}";
    }
    super.initState();
  }

  _onCreateProduct() {
    if (productNameController.text.isEmpty) {
      return;
    }
    if (productPriceController.text.isEmpty) {
      return;
    }
    if (productDiscountController.text.isEmpty) {
      return;
    }
    var name = productNameController.text.trim();
    var price = productPriceController.text.trim();
    var discount = productDiscountController.text.trim();
    if (widget.product == null) {
      productService.createProduct(
        Product(
          id: 0,
          title: name,
          price: double.parse(price),
          discount: double.parse(discount),
        ),
      );
    } else {
      productService.updateProduct(
        Product(
          id: widget.product?.id,
          title: name,
          price: double.parse(price),
          discount: double.parse(discount),
        ),
      );
    }
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.cyan,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          widget.product?.id != null ? "Update Product" : "Create Product",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        padding: EdgeInsets.only(left: 16, right: 16, top: 35),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            TextFormField(
              controller: productNameController,
              decoration: InputDecoration(hint: Text("Product name")),
            ),
            TextFormField(
              controller: productPriceController,
              decoration: InputDecoration(hint: Text("Product price")),
            ),
            TextFormField(
              controller: productDiscountController,
              decoration: InputDecoration(hint: Text("Product discount")),
            ),
            GestureDetector(
              onTap: () {
                _onCreateProduct();
              },
              child: Container(
                margin: EdgeInsets.only(top: 35),
                padding: EdgeInsets.only(top: 18, bottom: 10),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.cyan,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Text(
                  widget.product?.id != null ? "Update" : "Create",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
