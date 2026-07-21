<%@ page import="java.sql.*" %>
<%
int id = Integer.parseInt(request.getParameter("id"));
String name = request.getParameter("name");
String email = request.getParameter("email");
String mobile = request.getParameter("mobile");
String message = request.getParameter("message");

Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

PreparedStatement ps = cn.prepareStatement("UPDATE contact SET name=?, email=?, mobile=?, message=? WHERE id=?");

ps.setString(1, name);
ps.setString(2, email);
ps.setString(3, mobile);
ps.setString(4, message);
ps.setInt(5, id);

ps.executeUpdate();
response.sendRedirect("../admin/contact_data.jsp");
%>