import 'package:get/get.dart';

class ApiProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = 'https://api.example.com';
    httpClient.timeout = Duration(seconds: 30);
    
    // Add request interceptor
    httpClient.addRequestModifier<dynamic>((request) {
      request.headers['Content-Type'] = 'application/json';
      return request;
    });

    // Add response interceptor
    httpClient.addResponseModifier((request, response) {
      return response;
    });
  }

  Future<Response> getData(String endpoint) => get(endpoint);
  Future<Response> postData(String endpoint, dynamic data) => post(endpoint, data);
  Future<Response> putData(String endpoint, dynamic data) => put(endpoint, data);
  Future<Response> deleteData(String endpoint) => delete(endpoint);
}