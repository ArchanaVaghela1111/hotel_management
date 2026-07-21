<%@ page import="java.sql.*" %>
<%
int id = Integer.parseInt(request.getParameter("id"));

Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

PreparedStatement ps =cn.prepareStatement("DELETE FROM register WHERE id=?");
ps.setInt(1, id);
ps.executeUpdate();

response.sendRedirect("../admin/register_data.jsp");
%>