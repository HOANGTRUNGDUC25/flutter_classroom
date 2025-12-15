import 'package:dio/dio.dart';

class API{
  Future<void> getAllProduct() async{
    var dio = Dio();
    
    var response = await dio.request('https://fakestoreapi.com/products');
  
    if(response.statusCode == 200){
      print(response.data);
    }else{
      print("Loi");
    }
  }

}
var testApi = API();