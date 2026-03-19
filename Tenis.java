package ifsp.modelo;

public class Tenis extends Produto {
    private String marca;
    private int numero;

    public Tenis(int id, String nome, double preco, String marca, int numero) {
        super(id, nome, preco);
        this.marca = marca;
        this.numero = numero;
    }

    public String getMarca() { return marca; }
    public void setMarca(String marca) { this.marca = marca; }
    public int getNumero() { return numero; }
    public void setNumero(int numero) { this.numero = numero; }
}
