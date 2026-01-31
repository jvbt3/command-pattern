import 'package:commandproject/ui/home/store/home_store.dart';
import 'package:commandproject/ui/home/widgets/home_page_manutencao.dart';
import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _homeStore = HomeStore();

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  _initialize() {
    _homeStore.getAllCustomerCommand.execute();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Clientes'),
        actions: [
          IconButton(
            onPressed: () async =>
                await Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) =>
                        const HomePageManutencao(),
                  ),
                ).then((_) {
                  _homeStore.getAllCustomerCommand.execute();
                }),
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListenableBuilder(
            listenable: _homeStore.getAllCustomerCommand,
            builder: (context, builder) {
              Widget widget = switch (_homeStore.getAllCustomerCommand.value) {
                SuccessCommand(:final value) => Expanded(
                  child: ListView.builder(
                    itemCount: value.length,
                    padding: const EdgeInsets.all(12),
                    itemBuilder: (context, index) {
                      final customer = value[index];
                      return Card(
                        elevation: 4,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 10,
                                child: Column(
                                  spacing: 8,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${customer.name} ${customer.secondName}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.email_outlined,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            customer.email,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      'ID: ${customer.id}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: IconButton(
                                  onPressed: () async {
                                    await _homeStore.deleteCustomerCommand
                                        .execute(customer.id!);

                                    _homeStore.getAllCustomerCommand.execute();
                                  },
                                  icon: Icon(Icons.delete, color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                FailureCommand(:final error) => Center(child: Text('$error')),
                RunningCommand() => Center(child: CircularProgressIndicator()),
                _ => Center(child: Text('Nenhum cliente encontrado.')),
              };
              return widget;
            },
          ),
        ],
      ),
    );
  }
}
