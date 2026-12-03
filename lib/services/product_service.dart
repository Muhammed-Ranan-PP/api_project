import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/product_model.dart';

class ProductService {
    Future<List<ProductModel>>fetchProducts()async{
        final url = Uri.parse("https://fakestoreapi.com/products");
        final response = await http.get(url);
        if(response.statusCode == 200){
        final List<dynamic>data = jsonDecode(response.body);
        return data.map((item)=>ProductModel.fromJson(item)).toList();
        }else{
            throw Exception("Failed to Load Products");
        }
    }
}