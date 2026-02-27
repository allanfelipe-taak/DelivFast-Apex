public class Produto {
    public String nome;
    public Decimal preco; // Alterado de Double para Decimal

    public Produto(String nome, Decimal preco) { // Alterado aqui também
        this.nome = nome;
        this.preco = preco;
    }
}