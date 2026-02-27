// --- SETUP DOS DADOS ---
Restaurante bella = new Restaurante('Bella Pizza', 'Av antártico 381', CategoriaRestaurante.PIZZARIA);
Produto p1 = new Produto('Pizza Mussarela', 35.00);
Produto p2 = new Produto('Pizza Calabresa', 38.00);
Produto p3 = new Produto('Refrigerante', 8.00);
Produto pInvalido = new Produto('Pastel', 6.50);

// --- TESTE ETAPA 2 (Cardápio) ---
System.debug('--- TESTANDO CARDÁPIO ---');
bella.adicionarProduto(p1);
bella.adicionarProduto(p1); // Deve exibir erro de duplicidade
bella.adicionarProduto(p2);
bella.adicionarProduto(p3);
bella.exibirCardapio();

// --- TESTE ETAPA 3 (Pedidos) ---
System.debug('--- TESTANDO PEDIDO ---');
Cliente ana = new Cliente('Ana', '123.456.789-00', 'Rua Central, 123', '(11) 99999-8888');
Pedido ped = new Pedido(ana, bella);

ped.adicionarItemPedido(p1, 2); // Válido
ped.adicionarItemPedido(pInvalido, 1); // Deve exibir erro (não está no cardápio)
ped.confirmarPedido();

// --- RESULTADO ---
System.debug('Status Final: ' + ped.status);
System.debug('Total do Pedido: R$' + ped.total);