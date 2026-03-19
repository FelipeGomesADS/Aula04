package ifsp.dao;

import java.util.ArrayList;
import ifsp.modelo.*;

public class ProdutoDAO {
    
    public static ArrayList<Produto> produtos() {
        ArrayList<Produto> lista = new ArrayList<>();
        lista.add(new Tenis(1, "Nike Air Max", 599.90, "Nike", 42));
        lista.add(new Perfume(2, "Sauvage Dior", 750.00, "Dior", 100));
        lista.add(new Tenis(3, "Adidas Ultraboost", 899.00, "Adidas", 40));
        lista.add(new Perfume(4, "Bleu de Chanel", 680.00, "Chanel", 150));
        return lista;
    }
    
    public static Produto buscarPorId(int id) {
        ArrayList<Produto> lista = produtos();
        for(Produto p : lista) {
            if(p.getId() == id) {
                return p;
            }
        }
        return null;
    }
}

