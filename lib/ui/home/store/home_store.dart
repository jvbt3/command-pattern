// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:commandproject/data/home/home_repository.dart';
import 'package:result_command/result_command.dart';

class HomeStore {
  final HomeRepository _homeRepository;

  HomeStore() : _homeRepository = HomeRepository();

  late final getAllCustomerCommand = Command0(_homeRepository.getAllCustomer);
  late final createCustomerCommand = Command1(_homeRepository.createCustomer);
  late final deleteCustomerCommand = Command1(_homeRepository.deleteCustomer);
}
