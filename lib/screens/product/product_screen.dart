import 'package:demo_state_management_app/models/product.dart';
import 'package:demo_state_management_app/screens/product/product_form_screen.dart';
import 'package:demo_state_management_app/servics/product_service.dart';
import 'package:demo_state_management_app/widgets/product_card_widget.dart';
import 'package:flutter/material.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<Product> productList = [];
  ProductService productService = ProductService();
  @override
  void initState() {
    _getAllProducts();
    super.initState();
  }

  _getAllProducts() {
    var list = productService.getAllProduct();
    if (list.isEmpty) {
      // productService.createProduct(
      //   Product(id: 1, title: "Coca Cola", price: 12.89, discount: 10),
      // );
      // productService.createProduct(
      //   Product(id: 2, title: "Water", price: 10.09, discount: 50),
      // );
      setState(() {
        productList = productService.getAllProduct();
      });
    } else {
      setState(() {
        productList = list;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProductFormScreen()),
              ).then((onValue) {
                _getAllProducts();
              });
            },
            icon: Icon(Icons.add),
          ),
        ],
        backgroundColor: Colors.cyan,
        title: Text("Products", style: TextStyle(color: Colors.white)),
      ),
      body: _productListView(),
    );
  }

  _productListView() {
    return ListView.builder(
      itemCount: productList.length,
      itemBuilder: (BuildContext context, index) {
        var product = productList[index];
        return GestureDetector(
          onTap: () {
            var data = productService.getProductById(product.id ?? 0);
            if (data.id != 0) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductFormScreen(product: product),
                ),
              ).then((onValue) {
                _getAllProducts();
              });
            }
          },
          child: ProductCardWidget(
            onClickIcon: (){
              productService.deleteProduct(product.id??0);
              _getAllProducts();
            },
            leading: "${product.id}",
            title: "${product.title}",
            subtitle:
                "Price: \$ ${product.price} Discount : ${product.discount}%",
            icon: Icon(Icons.delete, color: Colors.red),
          ),
        );
      },
    );
  }
}
