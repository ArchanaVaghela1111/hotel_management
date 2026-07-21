<%@page import ="java.io.*" %>
<%@page import ="java.sql.*" %>

<html>
<head>
    <title>Booking</title>
    <link rel="stylesheet" href="css/main.css">
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/main.css">

    <style>
/* ===== BODY ===== */
body {
    font-family: 'Poppins', sans-serif;
    color: #4a3b2c;
    background: #f6f2ea;
}

/* ===== CONTAINER ===== */
.container {
    max-width: 100%;
    margin: 40px auto;
    background: rgba(255, 255, 255, 0.97);
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 10px 35px rgba(0, 0, 0, 0.25);
    border-top: 5px solid #c8a165;
}

/* ===== HEADING ===== */
h3 {
    text-align: center;
    margin-bottom: 25px;
    color: #8b6b34;
    font-weight: 800;
    text-transform: uppercase;
    letter-spacing: 3px;
}

/* ===== TABLE HEADER ===== */
.table th {
    background: linear-gradient(135deg, #c8a165, #a67c3d);
    color: white;
    text-align: center;
    font-size: 16px;
    padding: 14px;
    font-weight: bold;
    border: none;
}

/* ===== TABLE BODY ===== */
.table td {
    text-align: center;
    padding: 12px;
    font-size: 14px;
    border: none;
}

/* ===== ZEBRA ===== */
.table-striped tbody tr:nth-of-type(odd) {
    background-color: rgba(200, 161, 101, 0.08);
}

/* ===== HOVER ===== */
.table tbody tr:hover {
    background-color: rgba(200, 161, 101, 0.25);
    transition: 0.3s;
}

/* ===== PAYMENT STATUS ===== */
.status-paid{
    background:#4cd964;
    color:#fff;
    padding:6px 16px;
    border-radius:20px;
    font-weight:600;
}

.status-pending{
    background:#ff3b30;
    color:#fff;
    padding:6px 16px;
    border-radius:20px;
    font-weight:600;
}

/* ===== ACTION BUTTONS ===== */
.action-buttons{
    display:flex;
    justify-content:center;
    align-items:center;
    gap:6px;
    white-space:nowrap;
}

.action-buttons .btn{
    padding:5px 12px;
    font-size:13px;
}

/* ===== RESPONSIVE TABLE ===== */
.booking-wrapper{
    overflow-x:auto;
    border-radius:12px;
}

.booking-wrapper .table{
    width:100%;
    min-width:1300px;
    background:#faf7f1;
}

.booking-wrapper th,
.booking-wrapper td{
    white-space:nowrap;
    vertical-align:middle;
}

/* ===== PREMIUM SCROLLBAR ===== */
.booking-wrapper::-webkit-scrollbar{
    height:8px;
}
.booking-wrapper::-webkit-scrollbar-thumb{
    background:#c8a165;
    border-radius:10px;
}
.gold-btn_toggle {
    background: linear-gradient(135deg, #c8a165, #a67c3d);
    color: white;
    padding: 8px 24px;
    border-radius: 8px;
    transition: 0.3s;
    border: none;
}

.gold-btn_toggle:hover {
    background: linear-gradient(135deg, #a67c3d, #8b6b34);
}
.nav-link {
    color: #4a3b2c;
    text-decoration: none;
    font-weight: 500;
    padding-bottom: 4px;
}

.nav-link:hover {
    color: #4a3b2c;
    text-decoration: none;
}

.nav-link.active {
    color: #c8a165;         
    font-weight: 600;
    border-bottom: 2px solid #c8a165;
}
    </style>
</head>

<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("admin_login.jsp");
    return;
}
%>

<body>

    <jsp:include page="admin_panel_navbar.jsp"/>

<div class="container">

    <h3>Booking</h3>

    <%
    try {
        Connection cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

        Statement st = cn.createStatement();
        ResultSet rs = st.executeQuery("select * from booking");
    %>

    <div class="booking-wrapper mt-3">
    <table class="table table-bordered table-striped">

        <thead>
            <tr>
                <th>Booking Id</th>
                <th>Name</th>
                <th>Mobile</th>
                <th>Check In</th>
                <th>Check Out</th>
                <th>Room</th>
                <th>Adults</th>
                <th>Children</th>
                <th>Email</th>
                <th>Payment Method</th>
                <th>Payment Status</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>
        <%
        while(rs.next()){
        %>
            <tr>
                <td><%=rs.getInt("booking_id")%></td>
                <td><%=rs.getString("name")%></td>
                <td><%=rs.getString("mobile")%></td>
                <td><%=rs.getString("check_in")%></td>
                <td><%=rs.getString("check_out")%></td>
                <td><%=rs.getString("room_type")%></td>
                <td><%=rs.getInt("adults")%></td>
                <td><%=rs.getInt("children")%></td>
                <td><%=rs.getString("email")%></td>
                <td><%=rs.getString("payment_method")%></td>

                <td>
                    <% if ("PAID".equalsIgnoreCase(rs.getString("payment_status"))) { %>
                        <span class="status-paid">PAID</span>
                    <% } else { %>
                        <span class="status-pending">PENDING</span>
                    <% } %>
                </td>

                <td>
                    <div class="action-buttons">

                        <a href="../crud/editBooking.jsp?id=<%=rs.getInt("booking_id")%>"
                           class="btn btn-success btn-sm">Edit</a>

                        <a href="../crud/deleteBooking.jsp?id=<%=rs.getInt("booking_id")%>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Delete this booking?')">
                           Delete
                        </a>

                        <a href="generate_bill.jsp?id=<%=rs.getInt("booking_id")%>"
                           class="btn btn-primary btn-sm"
                           target="_blank">
                           PDF
                        </a>

                    </div>
                </td>
            </tr>
        <%
        }
        %>
        </tbody>
    </table>
    </div>

    <%
    } catch(Exception e){
        out.println("<div class='alert alert-danger text-center'>Error: "+e+"</div>");
    }
    %>

</div>

<!-- JS -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>
