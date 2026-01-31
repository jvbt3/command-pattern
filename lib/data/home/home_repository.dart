import 'dart:convert';

import 'package:commandproject/domain/dto/customer_dto.dart';
import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

class HomeRepository {
  final _dio = Dio();

  AsyncResult<String> createCustomer(CustomerDto customer) async {
    final response = await _dio.post(
      'https://crudcrud.com/api/d6064bd5d39346b28aa893b2683f1d84/customer',
      data: json.encode(customer.toMap()),
    );

    if (response.statusCode != 201) {
      return Failure(Exception('Falha ao cadastrar cliente. Verifique!'));
    }

    return Success('Cliente cadastrado com sucesso!');
  }

  AsyncResult<List<CustomerDto>> getAllCustomer() async {
    List<CustomerDto> customers = [];

    final response = await _dio.get(
      'https://crudcrud.com/api/d6064bd5d39346b28aa893b2683f1d84/customer',
    );

    if (response.statusCode != 200) {
      return Failure(Exception('Falha ao cadastrar cliente. Verifique!'));
    }

    customers = (response.data as List)
        .map((map) => CustomerDto.fromMap(map))
        .toList();

    return Success(customers);
  }

  AsyncResult<String> deleteCustomer(String id) async {
    final response = await _dio.delete(
      'https://crudcrud.com/api/d6064bd5d39346b28aa893b2683f1d84/customer/$id',
    );

    if (response.statusCode != 200) {
      return Failure(Exception('Erro ao deletar cliente. Verifique!'));
    }

    return Success('Cliente deletado com sucesso.');
  }
}
