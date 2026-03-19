package ifsp.modelo;

public class Perfume extends Produto {
    private String marca;
    private int ml;

    public Perfume(int id, String nome, double preco, String marca, int ml) {
        super(id, nome, preco);
        this.marca = marca;
        this.ml = ml;
    }

    public String getMarca() { return marca; }
    public void setMarca(String marca) { this.marca = marca; }
    public int getMl() { return ml; }
    public void setMl(int ml) { this.ml = ml; }
}
