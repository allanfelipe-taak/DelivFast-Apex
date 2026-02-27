public class Restaurante {
    public String nome;
    public String endereco;
    public CategoriaRestaurante categoria;
    public List<Produto> cardapio;


   public Restaurante(String nome, String endereco, CategoriaRestaurante categoria) {
        this.nome = nome;
        this.endereco = endereco;
        this.categoria = categoria;
        this.cardapio = new List<Produto>();
    }

    public void adicionarProduto(Produto p) {
        for (Produto item : cardapio) {
            if (item.nome.equalsIgnoreCase(p.nome)) {
                System.debug('Erro: Produto já esciste no cardápio.');
                return;
            
      }
        }
        cardapio.add(p);
        System.debug('Sucesso: Produto adicionado.');
    }             
            
        public void exibirCardapio() {
        if (cardapio.isEmpty()) {
            System.debug('Cardápio vazio.');
            return;
        }
        for (Integer i = 0; i < cardapio.size(); i++) {
            System.debug((i + 1) + '. ' + cardapio[i].nome + ' - R$' + cardapio[i].preco);
        }
    }
}