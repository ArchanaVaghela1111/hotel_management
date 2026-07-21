<%@ page import="java.sql.*" %>
<%
int id = Integer.parseInt(request.getParameter("id"));

Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

PreparedStatement ps = cn.prepareStatement("SELECT * FROM contact WHERE id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<html>
    <head>
        <title>Edit Feedback</title>
        <link rel="stylesheet" href="css/main.css">
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <style>
    body{
        background:#f5f1ea;
        font-family: Arial, sans-serif;
    }

    .feedback-container{
        width: 420px;
        margin: 60px auto;
        background: #ffffff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        border-top: 5px solid #c8a165;
    }

    .feedback-container h2{
        text-align: center;
        color: #8b6b2e;
        margin-bottom: 25px;
        letter-spacing: 1px;
    }

    label{
        font-weight: 600;
        color: #6b4f1d;
        display:block;
        margin-bottom:5px;
    }

    input, textarea{
        width: 100%;
        padding: 10px;
        border: 1px solid #d4b483;
        border-radius: 6px;
        outline: none;
        margin-bottom: 18px;
        font-size: 14px;
        transition: 0.3s;
    }

    input:focus, textarea:focus{
        border-color: #c8a165;
        box-shadow: 0 0 5px rgba(200,161,101,0.4);
    }

    textarea{
        resize: none;
        height: 90px;
    }

    .update-btn{
        width: 100%;
        background: #c8a165;
        color: white;
        border: none;
        padding: 12px;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    .update-btn:hover{
        background: #a67c35;
    }
</style>
    </head>
<body>

<div class="feedback-container">
    <h2>Update Contact</h2>

    <form action="updateContact.jsp" method="post">

        <input type="hidden" name="id" value="<%=id%>">

        <label>Name</label>
        <input type="text" name="name" value="<%=rs.getString("name")%>" required>

        <label>Email</label>
        <input type="email" name="email" value="<%=rs.getString("email")%>" required>

        <label>Mobile</label>
        <input type="text" name="mobile" value="<%=rs.getString("mobile")%>" required>

        <label>Message</label>
        <textarea name="message" required><%=rs.getString("message")%></textarea>

        <input type="submit" value="Update Contact" class="update-btn">

    </form>
</div>

</body>
</html>
