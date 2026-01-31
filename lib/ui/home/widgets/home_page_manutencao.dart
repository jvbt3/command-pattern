import 'package:commandproject/domain/dto/customer_dto.dart';
import 'package:commandproject/ui/home/store/home_store.dart';
import 'package:flutter/material.dart';

class HomePageManutencao extends StatefulWidget {
  const HomePageManutencao({super.key});

  @override
  State<HomePageManutencao> createState() => _HomePageManutencaoState();
}

class _HomePageManutencaoState extends State<HomePageManutencao> {
  final _homeStore = HomeStore();

  final _nameEC = TextEditingController();
  final _secondNameEC = TextEditingController();
  final _emailEC = TextEditingController();

  @override
  void dispose() {
    _nameEC.dispose();
    _secondNameEC.dispose();
    _emailEC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                spacing: 8,
                children: [
                  TextFormField(
                    controller: _nameEC,
                    decoration: InputDecoration(
                      labelText: 'Nome',
                      hintText: 'Nome do cliente',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  TextFormField(
                    controller: _secondNameEC,
                    decoration: InputDecoration(
                      labelText: 'Sobrenome',
                      hintText: 'Sobrenome do cliente',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  TextFormField(
                    controller: _emailEC,
                    decoration: InputDecoration(
                      labelText: 'E-mail',
                      hintText: 'E-mail do cliente',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  Row(
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            final customer = CustomerDto(
                              id: '',
                              name: _nameEC.text.trim(),
                              secondName: _secondNameEC.text.trim(),
                              email: _emailEC.text.trim(),
                            );

                            await _homeStore.createCustomerCommand.execute(
                              customer,
                            );

                            final result =
                                _homeStore.createCustomerCommand.value;

                            if (result.isSuccess) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.green,
                                    content: Text(
                                      'Cliente cadastrado com sucesso!',
                                    ),
                                  ),
                                );

                                Navigator.pop(context);
                              });
                            } else {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    content: Text(
                                      'Falha ao cadastrar cliente. Verifique!',
                                    ),
                                  ),
                                );
                              });
                            }
                          },
                          child: const Text('Salvar'),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          child: const Text('Deletar'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AnimatedBuilder(
              animation: _homeStore.createCustomerCommand,
              builder: (_, __) {
                if (!_homeStore.createCustomerCommand.value.isRunning) {
                  return const SizedBox.shrink();
                }

                return Container(
                  color: Colors.black.withValues(alpha: 0.3),
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
