public with sharing class DelivFastService {
    public Map<String, Integer> gerarRelatorioProdutosMaisVendidos(List<Pedido> pedidos) {
        Map<String, Integer> contagem = new Map<String, Integer>();
        for (Pedido p : pedidos) {
            for (Pedido.ItemPedido item : p.itens) {
                Integer atual = contagem.containsKey(item.produto.nome) ? contagem.get(item.produto.nome) : 0;
                contagem.put(item.produto.nome, atual + item.quantidade);
            }
        }
        System.debug('Relatório: ' + contagem);
        return contagem;
    }
}