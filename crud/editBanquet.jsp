<%@ page import="java.sql.*,java.io.*,java.util.*" %>
<%@ page import="org.apache.commons.fileupload.*,org.apache.commons.fileupload.disk.*,org.apache.commons.fileupload.servlet.*" %>

<%
String admin = (String) session.getAttribute("admin");
if(admin == null){
    response.sendRedirect("admin_login.jsp");
    return;
}
%>

<%
int id = 0;
String banquet_name = "";
String person = "";
String description = "";
String price = "";
String image = "";

if(!ServletFileUpload.isMultipartContent(request)){
    id = Integer.parseInt(request.getParameter("id"));

    try{
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

        PreparedStatement ps = con.prepareStatement("SELECT * FROM banquet WHERE id=?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            banquet_name = rs.getString("banquet_name");
            person = rs.getString("person");
            description = rs.getString("description");
            price = rs.getString("price");
            image = rs.getString("image");
        }
        con.close();
    }catch(Exception e){
        out.println(e);
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Banquet Hall</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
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
    <h2>Update Banquet Hall</h2>

    <form action="updateBanquet.jsp" method="post" enctype="multipart/form-data">

	    <input type="hidden" name="id" value="<%=id%>">
	    <input type="hidden" name="oldImage" value="<%=image%>">


        <label>Banquet Name</label>
        <input type="text" name="banquet_name" value="<%=banquet_name%>" required>

        <label>Description</label>
        <textarea name="description" required><%=description%></textarea>

        <label>Person</label>
        <input type="text" name="person" value="<%=person%>" required>

        <label>Price</label>
        <input type="text" name="price" value="<%=price%>" required>

	    <label>Current Image</label>
	    <img src="../<%=image%>" width="120">

	    <label>Change Image</label>
        <input type="file" name="image">

        <input type="submit" value="Update Banquet" class="update-btn">

    </form>
</div>
</body>
</html>
