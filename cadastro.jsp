<%@ page import="java.sql.*" %>

<%
String nome = request.getParameter("nome");
String senha = request.getParameter("senha");
String email = request.getParameter("email");
String telefone = request.getParameter("telefone");

Connection conn = null;
PreparedStatement stmt = null;

try {

    Class.forName("com.mysql.cj.jdbc.Driver");

    String url = "jdbc:mysql://localhost:3306/loja";

    String usuario = "webuser";

    String senhaBanco = "";

    conn = DriverManager.getConnection(url, usuario, senhaBanco);

    String sql = "INSERT INTO clientes(nome, senha, email, telefone) VALUES (?, ?, ?, ?)";

    stmt = conn.prepareStatement(sql);

    stmt.setString(1, nome);
    stmt.setString(2, senha);
    stmt.setString(3, email);
    stmt.setString(4, telefone);

    stmt.executeUpdate();

    out.println("<h2>Cliente cadastrado com sucesso!</h2>");

} catch(Exception e) {

    out.println("Erro: " + e.getMessage());

} finally {

    if(stmt != null) stmt.close();

    if(conn != null) conn.close();
}
%>