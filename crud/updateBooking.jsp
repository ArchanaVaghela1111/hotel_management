<%@ page import="java.sql.*" %>

<%
int booking_id = Integer.parseInt(request.getParameter("booking_id"));

String name = request.getParameter("name");
String mobile = request.getParameter("mobile");
String check_in = request.getParameter("check_in");
String check_out = request.getParameter("check_out");
String room_type = request.getParameter("room_type");
int adults = Integer.parseInt(request.getParameter("adults"));
int children = Integer.parseInt(request.getParameter("children"));
String email = request.getParameter("email");
String payment_method = request.getParameter("payment_method");
String payment_status = request.getParameter("payment_status");

try{

Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

PreparedStatement ps = con.prepareStatement(
"UPDATE booking SET name=?, mobile=?, check_in=?, check_out=?, room_type=?, adults=?, children=?, email=?, payment_method=?, payment_status=? WHERE booking_id=?"
);

ps.setString(1,name);
ps.setString(2,mobile);
ps.setString(3,check_in);
ps.setString(4,check_out);
ps.setString(5,room_type);
ps.setInt(6,adults);
ps.setInt(7,children);
ps.setString(8,email);
ps.setString(9,payment_method);
ps.setString(10,payment_status);
ps.setInt(11,booking_id);

ps.executeUpdate();

response.sendRedirect("../admin/booking_data.jsp");

}catch(Exception e){
out.println(e);
}
%>
