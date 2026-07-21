<%@page import="java.sql.*" %>
<html>
    <body>
        <%
        String name= request.getParameter("name");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String message = request.getParameter("message");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury", "root", "");
            String que="INSERT INTO contact (name, email, mobile, message) VALUES (?, ?, ?, ?)";
            PreparedStatement stmt = con.prepareStatement(que);
            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, mobile);
            stmt.setString(4, message);

            int rowsInserted = stmt.executeUpdate();
            if (rowsInserted > 0) {
                out.println("<script>alert('Contact Submitted Successfully!');window.location.href='../index.jsp';</script>");
            } else {
                out.println("<script>alert('Contact Submission Failed!');</script>");
            }
            stmt.close();
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
        %>
    </body>
</html>