<%@page language="java" import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mensagem Enviada</title>
</head>
<body>

<%
    String tipo = request.getParameter("tipo");
    String nome = request.getParameter("nome");
    String email = request.getParameter("email");
    String telefone = request.getParameter("telefone");
    String mensagem = request.getParameter("mensagem");
    
    String database = "Projeto";
    String endereco = "jdbc:mysql://localhost:3306/" + database;
    String usuario = "root";
    String senha = "";
    
    String driver = "com.mysql.jdbc.Driver";
    
    Class.forName(driver);
    Connection conexao = DriverManager.getConnection(endereco, usuario, senha);
    
    String sql = "INSERT INTO doacoes (tipo, nome, email, telefone, mensagem, data_registro) VALUES (?, ?, ?, ?, ?, NOW())";
    PreparedStatement stm = conexao.prepareStatement(sql);
    stm.setString(1, tipo);
    stm.setString(2, nome);
    stm.setString(3, email);
    stm.setString(4, telefone);
    stm.setString(5, mensagem);
    
    stm.execute();
    stm.close();
    conexao.close();
    
    if(tipo.equals("doar")) {
        out.print("<h2>Obrigado por querer doar!</h2>");
    } else {
        out.print("<h2>Sua solicitacao foi enviada!</h2>");
    }
%>

<br>
<a href="site.html">Voltar</a>

</body>
</html>
