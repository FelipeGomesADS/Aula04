<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="ifsp.modelo.Produto" %>
<%@ page import="ifsp.modelo.Perfume" %>
<%@ page import="ifsp.modelo.Tenis" %>
<%@ page import="ifsp.dao.ProdutoDAO" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalhes do Produto</title>
    <link rel="stylesheet" href="css/detalhes.css">
</head>
<body>
    <div class="container">
        <h2>Detalhes do Produto</h2>
        
        <%
            // Recupera o parâmetro enviado pela URL
            String idStr = request.getParameter("id");
            Produto produto = null;
            
            if(idStr != null) {
                int id = Integer.parseInt(idStr);
                produto = ProdutoDAO.buscarPorId(id);
            }
            
            if(produto != null) {
        %>
        
        <table>
            <tr>
                <th>ID</th>
                <td><%= produto.getId() %></td>
            </tr>
            
            <tr>
                <th>Nome</th>
                <td><%= produto.getNome() %></td>
            </tr>
            
            <tr>
                <th>Preço</th>
                <td>R$ <%= String.format("%.2f", produto.getPreco()) %></td>
            </tr>
            
            <%
                if(produto instanceof Perfume) {
                    Perfume p = (Perfume) produto;
            %>
            
            <tr>
                <th>Tipo</th>
                <td>Perfume</td>
            </tr>
            
            <tr>
                <th>Marca</th>
                <td><%= p.getMarca() %></td>
            </tr>
            
            <tr>
                <th>Volume</th>
                <td><%= p.getMl() %> ml</td>
            </tr>
            
            <%
                } else if(produto instanceof Tenis) {
                    Tenis t = (Tenis) produto;
            %>
            
            <tr>
                <th>Tipo</th>
                <td>Tênis</td>
            </tr>
            
            <tr>
                <th>Marca</th>
                <td><%= t.getMarca() %></td>
            </tr>
            
            <tr>
                <th>Número</th>
                <td><%= t.getNumero() %></td>
            </tr>
            
            <%
                }
            %>
        </table>
        
        <%
            } else {
        %>
        
        <p>Produto não encontrado.</p>
        
        <%
            }
        %>
        
        <a href="index.jsp">← Voltar para lista de produtos</a>
    </div>
</body>
</html>
