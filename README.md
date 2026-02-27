📦 Projeto DelivFast - Sistema de Delivery (Apex)
Este projeto consiste em uma aplicação de gerenciamento de delivery desenvolvida em Apex, focada nos pilares da Programação Orientada a Objetos (POO) e manipulação de estruturas de dados em memória.

🚀 Estrutura do Projeto
O sistema foi dividido em 4 etapas principais, conforme os requisitos da apostila:

1. Modelagem de Dados (POO)
Implementação das entidades fundamentais do ecossistema de delivery:

Cliente: Gestão de dados pessoais e contato.

Produto: Definição de itens vendáveis com nome e preço decimal.

Restaurante: Entidade central que possui categoria e endereço.

Enums: Padronização de Categorias de Restaurante e Status de Pedidos para evitar erros de entrada de dados.

2. Gestão de Cardápio
Lógica de controle sobre os itens oferecidos pelos restaurantes:

Validação de Duplicidade: O sistema impede a inserção de produtos com nomes idênticos (case-insensitive).

Motor de Busca: Implementação de busca por termo para filtrar produtos no cardápio.

3. Processamento de Pedidos
Núcleo da aplicação que conecta clientes a produtos:

Item do Pedido: Classe interna que gerencia a quantidade e o subtotal por produto.

Validação de Estoque: Verificação obrigatória que impede a adição de produtos que não pertencem ao cardápio do restaurante selecionado.

Cálculo de Total: Atualização automática do valor total a cada alteração no carrinho.

4. Inteligência de Negócio (Relatórios)
Uso de coleções avançadas (Map) para extração de métricas:

Produtos Mais Vendidos: Agrupamento e contagem total de unidades vendidas por nome de produto.

Pedidos por Cliente: Mapeamento de histórico de compras agrupado por CPF do cliente.

🛠️ Tecnologias Utilizadas
Linguagem: Apex (Salesforce).

Ambiente de Desenvolvimento: VS Code com Salesforce Extension Pack.

Ferramenta de Teste: Anonymous Apex (scripts/apex/hello.apex).

📋 Como Executar
Realize o Deploy das classes para sua Org Salesforce.

Abra o arquivo scripts/apex/hello.apex.

Execute o código via Anonymous Apex.

Acompanhe as validações e resultados através do Debug Log do console.
