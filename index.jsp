<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%@ page import="ifsp.modelo.Produto" %>
<%@ page import="ifsp.dao.ProdutoDAO" %>

<%!
    public String formatarPreco(double valor) {
        return String.format("R$ %.2f", valor);
    }
%>

<%
    ArrayList<Produto> produtos = ProdutoDAO.produtos();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Produtos</title>
    <link rel="stylesheet" href="css/index.css">
</head>
<body>
    <div class="container">
        <h1>Loja IFSP</h1>
        <h2>Lista de Produtos</h2>
        
        <table border="1">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nome</th>
                    <th>Preço</th>
                    <th>Detalhes</th>
                </tr>
            </thead>
            <tbody>
                <% for(Produto p : produtos) { %>
                <tr>
                    <td><%= p.getId() %></td>
                    <td><%= p.getNome() %></td>
                    <td><%= formatarPreco(p.getPreco()) %></td>
                    <td>
                        <a href="detalhes.jsp?id=<%= p.getId() %>">Ver Detalhes</a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
