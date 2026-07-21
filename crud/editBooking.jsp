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
int booking_id = Integer.parseInt(request.getParameter("id"));

String name="";
String mobile="";
String check_in="";
String check_out="";
String room_type="";
String adults="";
String children="";
String email="";
String payment_method="";
String payment_status="";
String upi_screenshot="";

try{
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

    PreparedStatement ps = con.prepareStatement("SELECT * FROM booking WHERE booking_id=?");
    ps.setInt(1, booking_id);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){
        name = rs.getString("name");
        mobile = rs.getString("mobile");
        check_in = rs.getString("check_in");
        check_out = rs.getString("check_out");
        room_type = rs.getString("room_type");
        adults = rs.getString("adults");
        children = rs.getString("children");
        email = rs.getString("email");
        payment_method = rs.getString("payment_method");
        payment_status = rs.getString("payment_status");
        upi_screenshot = rs.getString("upi_screenshot");
    }

    con.close();
}catch(Exception e){
    out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Booking</title>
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
    <h2>Update booking</h2>

    <form action="updateBooking.jsp" method="post">

<input type="hidden" name="booking_id" value="<%=booking_id%>">

<label>Name</label>
<input type="text" name="name" value="<%=name%>" required>

<label>Mobile</label>
<input type="text" name="mobile" value="<%=mobile%>" required>

<label>Check In</label>
<input type="date" name="check_in" value="<%=check_in%>" required>

<label>Check Out</label>
<input type="date" name="check_out" value="<%=check_out%>" required>

<label>Room Type</label>
<input type="text" name="room_type" value="<%=room_type%>" required>

<label>Adults</label>
<input type="number" name="adults" value="<%=adults%>" required>

<label>Children</label>
<input type="number" name="children" value="<%=children%>" required>

<label>Email</label>
<input type="email" name="email" value="<%=email%>" required>

<label>Payment Method</label>
<select name="payment_method">
    <option <%=payment_method.equals("CARD")?"selected":""%>>CARD</option>
    <option <%=payment_method.equals("CASH")?"selected":""%>>CASH</option>
    <option <%=payment_method.equals("UPI")?"selected":""%>>UPI</option>
</select>

<label>Payment Status</label>
<select name="payment_status">
    <option <%=payment_status.equals("PAID")?"selected":""%>>PAID</option>
    <option <%=payment_status.equals("PENDING")?"selected":""%>>PENDING</option>
</select>

<label>Current UPI Screenshot</label><br>
<img src="../payment_screenshots/<%=upi_screenshot%>" width="120"><br><br>

<input type="submit" value="Update Booking" class="update-btn">

</form>
</div>
</body>
</html>
