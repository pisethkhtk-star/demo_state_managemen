
import 'package:demo_state_management_app/models/product.dart';

class ProductService {
  static List<Product> products = [];

  List<Product> getAllProduct(){
    return products;
  }

  Product getProductById(int id){
    return products.where((test) => test.id == id).first;
  }

  void createProduct(Product req){
    req.id = products.length+1;
    products.add(req);
  }

  void updateProduct(Product req){
    var index = products.indexWhere((product)=> product.id==req.id);
    if(index != -1) {
      products[index] = req;
    }
  }
  void deleteProduct(int id){
    products.removeAt(
      products.indexWhere((product)=> product.id==id )
    );
  }


}