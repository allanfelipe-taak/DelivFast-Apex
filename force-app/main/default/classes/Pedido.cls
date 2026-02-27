public class Pedido {
    public Cliente cliente;
    public Restaurante restaurante;
    public List<ItemPedido> itens;
    public StatusPedido status;
    public Double total;


// Subclasse ItemPedido dentro de Pedido para facilitar 

public class ItemPedido {
        public Produto produto;
        public Integer quantidade;
        public Double subTotal;

        public ItemPedido(Produto p, Integer q) {
            this.produto = p;
            this.quantidade = q;
            this.subTotal = p.preco * q;
        }
    }

    public Pedido(Cliente c, Restaurante r) {
        this.cliente = c;
        this.restaurante = r;
        this.itens = new List<ItemPedido>();
        this.status = StatusPedido.CARRINHO;
        this.total = 0.0;
    }

    public void adicionarItemPedido(Produto p, Integer qtd) {
        // Lógica de validação do cardápio e soma de quantidade
        itens.add(new ItemPedido(p, qtd));
        calcularTotal();
    }

    public void calcularTotal() {
        total = 0.0;
        for (ItemPedido item : itens) {
            total += item.subTotal;
        }
    }

    public void confirmarPedido() {
        if (status == StatusPedido.CARRINHO && !itens.isEmpty()) {
            status = StatusPedido.EM_PROCESSAMENTO;
        }
    }
}