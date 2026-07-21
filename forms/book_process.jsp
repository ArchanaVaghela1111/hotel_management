<%@ page contentType="text/html;charset=UTF-8" %>

<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.io.*" %>
<%@ page import="javax.mail.*" %>
<%@ page import="javax.mail.internet.*" %>
<%@ page import="javax.servlet.http.Part" %>

<%@ page import="org.apache.commons.fileupload.*" %>
<%@ page import="org.apache.commons.fileupload.disk.*" %>
<%@ page import="org.apache.commons.fileupload.servlet.*" %>

<%

if (session.getAttribute("user") == null) {
    response.sendRedirect("../login.jsp?msg=login_required");
    return;
}

String name = null;
String mobile = null;
String email = null;
String check_in = null;
String check_out = null;
String room_type = null;
String payment_method = null;
String upi_screenshot = null;

int adults = 0;
int children = 0;


DiskFileItemFactory factory = new DiskFileItemFactory();
ServletFileUpload upload = new ServletFileUpload(factory);
List<FileItem> items = new ArrayList<>();

boolean isMultipart = ServletFileUpload.isMultipartContent(request);

if (isMultipart) {
    items = upload.parseRequest(request);
}
/* ================= HANDLE NON-MULTIPART (FROM RECOMMENDATION) ================= */

if (!isMultipart) {

    name = request.getParameter("name");
    mobile = request.getParameter("mobile");
    email = request.getParameter("email");
    check_in = request.getParameter("check_in");
    check_out = request.getParameter("check_out");
    room_type = request.getParameter("room_type");
    payment_method = request.getParameter("payment_method");

    try {
        adults = Integer.parseInt(request.getParameter("adults"));
    } catch(Exception e){ adults = 0; }

    try {
        children = Integer.parseInt(request.getParameter("children"));
    } catch(Exception e){ children = 0; }
}


for (FileItem item : items) {

    if (item.isFormField()) {

        String field = item.getFieldName();
        String value = item.getString("UTF-8");

        if ("name".equals(field)) name = value;
        else if ("mobile".equals(field)) mobile = value;
        else if ("email".equals(field)) email = value;


        else if ("check_in".equals(field)) {
            if (value != null && value.contains("T"))
                check_in = value.replace("T", " ") + ":00";
            else
                check_in = value;
        }
        else if ("check_out".equals(field)) {
            if (value != null && value.contains("T"))
                check_out = value.replace("T", " ") + ":00";
            else
                check_out = value;
        }

        else if ("room_type".equals(field)) room_type = value;


        else if ("adults".equals(field)) {
            try { adults = Integer.parseInt(value); } catch(Exception ex){ adults = 0; }
        }
        else if ("children".equals(field)) {
            try { children = Integer.parseInt(value); } catch(Exception ex){ children = 0; }
        }

        else if ("payment_method".equals(field)) payment_method = value;

    } else {

        if ("upi_screenshot".equals(item.getFieldName()) && item.getSize() > 0) {

            upi_screenshot = new File(item.getName()).getName();

            String uploadPath = application.getRealPath("/") + "payment_screenshots";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            item.write(new File(uploadPath + File.separator + upi_screenshot));
        }
    }
}


int totalGuests = adults + children;


String suggestedRoom = "";

if (totalGuests <= 2) {
    suggestedRoom = "Couple Room";
} else if (totalGuests <= 4) {
    suggestedRoom = "Deluxe Room";
} else {
    suggestedRoom = "Connecting Room";
}


boolean showSuggestion = false;

if (room_type != null && !room_type.equalsIgnoreCase(suggestedRoom)) {
    showSuggestion = true;
}


if (showSuggestion && request.getParameter("confirm") == null) {
%>

<!DOCTYPE html>
<html>
<head>
<title>Room Recommendation</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
  <div class="card shadow p-4 text-center">

    <h3 class="text-success">💡 Better Room Available</h3>

    <p class="mt-3">
      Based on your guests (<b><%= totalGuests %></b>),
      we recommend:
    </p>

    <h4 class="text-primary"><%= suggestedRoom %></h4>

    <p class="text-muted">
      You selected: <b><%= room_type %></b>
    </p>

    <hr>

    <!-- Continue with selected -->
<form method="post">
  <input type="hidden" name="confirm" value="yes">

<%
if (isMultipart) {
    for (FileItem item : items) {
        if (item.isFormField()) {
%>
<input type="hidden" name="<%= item.getFieldName() %>"
       value="<%= item.getString("UTF-8") %>">
<%
        }
    }
} else {
%>
<input type="hidden" name="name" value="<%= name %>">
<input type="hidden" name="mobile" value="<%= mobile %>">
<input type="hidden" name="email" value="<%= email %>">
<input type="hidden" name="check_in" value="<%= check_in %>">
<input type="hidden" name="check_out" value="<%= check_out %>">
<input type="hidden" name="room_type" value="<%= room_type %>">
<input type="hidden" name="adults" value="<%= adults %>">
<input type="hidden" name="children" value="<%= children %>">
<input type="hidden" name="payment_method" value="<%= payment_method %>">
<%
}
%>

  <button class="btn btn-success">
    Continue with My Selection
  </button>
</form>

    <br>

    <!-- Switch to recommended -->
    <form method="post">
      <input type="hidden" name="confirm" value="yes">
      <input type="hidden" name="room_type" value="<%= suggestedRoom %>">
<%
for (FileItem item : items) {
    if (item.isFormField() && !"room_type".equals(item.getFieldName())) {
%>
<input type="hidden" name="<%= item.getFieldName() %>"
       value="<%= item.getString("UTF-8") %>">
<%
}}
%>
      <button class="btn btn-primary">
        Switch to Recommended Room
      </button>
    </form>

  </div>
</div>

</body>
</html>

<%
return;
}

/* ⭐⭐⭐⭐⭐ SMART RECOMMENDATION END ⭐⭐⭐⭐⭐ */
/* ================= NORMALIZE DATETIME (CRITICAL FIX) ================= */

// convert datetime-local to MySQL timestamp format
if (check_in != null) {
    check_in = check_in.trim();
    if (check_in.contains("T")) {
        check_in = check_in.replace("T", " ");
    }
    if (check_in.length() == 16) { // yyyy-MM-dd HH:mm
        check_in = check_in + ":00";
    }
}

if (check_out != null) {
    check_out = check_out.trim();
    if (check_out.contains("T")) {
        check_out = check_out.replace("T", " ");
    }
    if (check_out.length() == 16) {
        check_out = check_out + ":00";
    }
}


/* ================= TIME VALIDATION (NEW SAFE) ================= */

if(check_in == null || check_out == null){
%>
<script>
alert("Check-in and Check-out required!");
history.back();
</script>
<%
return;
}

if(check_out.compareTo(check_in) <= 0){
%>
<script>
alert("❌ Check-out must be after Check-in!");
history.back();
</script>
<%
return;
}

/* ================= PAYMENT STATUS ================= */

String paymentStatus = "PENDING";
if ("CARD".equals(payment_method) || "UPI".equals(payment_method)) {
    paymentStatus = "PAID";
}

/* ================= DATABASE ================= */

Connection con = null;
PreparedStatement ps = null;
PreparedStatement checkStmt = null;
ResultSet rs = null;
ResultSet checkRs = null;
int booking_id = 0;

try {

    Class.forName("com.mysql.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

    /* ================= OVERLAP CHECK (IMPROVED) ================= */

    checkStmt = con.prepareStatement(
        "SELECT booking_id FROM booking " +
        "WHERE room_type = ? AND (? < check_out AND ? > check_in)"
    );

    checkStmt.setString(1, room_type);
    checkStmt.setString(2, check_in);
    checkStmt.setString(3, check_out);

    checkRs = checkStmt.executeQuery();

    if (checkRs.next()) {
%>
<script>
alert("❌ This room is already booked for selected dates!");
window.history.back();
</script>
<%
        return;
    }

    /* ================= INSERT ================= */

    ps = con.prepareStatement(
        "INSERT INTO booking " +
        "(name, mobile, check_in, check_out, room_type, adults, children, email, payment_method, upi_screenshot, payment_status) " +
        "VALUES (?,?,?,?,?,?,?,?,?,?,?)",
        Statement.RETURN_GENERATED_KEYS
    );

    ps.setString(1, name);
    ps.setString(2, mobile);
    ps.setTimestamp(3, Timestamp.valueOf(check_in)); // ✅ professional
    ps.setTimestamp(4, Timestamp.valueOf(check_out)); // ✅ professional
    ps.setString(5, room_type);
    ps.setInt(6, adults);
    ps.setInt(7, children);
    ps.setString(8, email);
    ps.setString(9, payment_method);

    if (upi_screenshot != null && !upi_screenshot.isEmpty())
        ps.setString(10, upi_screenshot);
    else
        ps.setNull(10, java.sql.Types.VARCHAR);

    ps.setString(11, paymentStatus);

    ps.executeUpdate();

    rs = ps.getGeneratedKeys();
    if (rs.next()) booking_id = rs.getInt(1);

    /* ================= STAY CALCULATION (FOR BILL USE) ================= */

    long diffMillis =
        Timestamp.valueOf(check_out).getTime() -
        Timestamp.valueOf(check_in).getTime();

    double totalHours = diffMillis / (1000.0 * 60 * 60);
    totalHours = Math.ceil(totalHours);

    long nights = (long)Math.ceil(totalHours / 24.0);

    request.setAttribute("stay_hours", totalHours);
    request.setAttribute("stay_nights", nights);

    /* ================= EMAIL FORMAT (UNCHANGED) ================= */

java.text.SimpleDateFormat displayFormat =
    new java.text.SimpleDateFormat("dd MMM yyyy, hh:mm a");

String checkInPretty;
String checkOutPretty;

try {
    if (check_in != null && check_in.trim().length() >= 16) {
        java.sql.Timestamp inTs =
            java.sql.Timestamp.valueOf(check_in.replace("T"," "));
        checkInPretty = displayFormat.format(inTs);
    } else {
        checkInPretty = check_in;
    }

    if (check_out != null && check_out.trim().length() >= 16) {
        java.sql.Timestamp outTs =
            java.sql.Timestamp.valueOf(check_out.replace("T"," "));
        checkOutPretty = displayFormat.format(outTs);
    } else {
        checkOutPretty = check_out;
    }

} catch (Exception ex) {
    checkInPretty = check_in;
    checkOutPretty = check_out;
}

String subject;
String message;

if ("CASH".equals(payment_method)) {

    subject = "Tejasvi Hotel - Room Booking (Pay at Counter)";

    message =
    "<html><body style='margin:0;padding:0;background:#f4f6f9;font-family:Arial,Helvetica,sans-serif;'>"
  + "<div style='max-width:650px;margin:30px auto;background:#ffffff;border-radius:14px;box-shadow:0 8px 25px rgba(0,0,0,0.08);overflow:hidden;'>"
  + "<div style='background:linear-gradient(135deg,#198754,#20c997);padding:22px;text-align:center;color:#fff;'>"
  + "<h2 style='margin:0;'>🏨 Tejasvi Hotel</h2>"
  + "<p style='margin:6px 0 0;'>Room Booking Confirmation</p>"
  + "</div>"
  + "<div style='padding:28px;color:#333;font-size:14px;line-height:1.6;'>"
  + "<p>Dear <b>" + name + "</b>,</p>"
  + "<p>Your hotel room booking has been successfully confirmed.</p>"
  + "<div style='background:#f8f9fa;border-radius:10px;padding:18px;margin:18px 0;'>"
  + "<b>Booking ID :</b> THB" + booking_id + "<br>"
  + "<b>Room Type :</b> " + room_type + "<br>"
  + "<b>Check-In :</b> " + checkInPretty + "<br>"
  + "<b>Check-Out :</b> " + checkOutPretty + "<br><br>"
  + "<b>Payment Mode :</b> CASH<br>"
  + "<b>Payment Status :</b> <span style='color:#ff0000;font-weight:bold;'>PENDING</span>"
  + "</div>"
  + "<p>Please complete the payment at the hotel reception during check-in.</p>"
  + "<p>Thank you for choosing Tejasvi Hotel.</p>"
  + "<p>Warm regards,<br><b>Tejasvi Hotel Team</b></p>"
  + "</div>"
  + "<div style='background:#f1f3f5;padding:14px;text-align:center;font-size:12px;color:#777;'>"
  + "© 2026 Tejasvi Hotel. All rights reserved."
  + "</div>"
  + "</div></body></html>";

} else {

    subject = "Tejasvi Hotel - Room Booking Confirmation";

    message =
    "<html><body style='margin:0;padding:0;background:#f4f6f9;font-family:Arial,Helvetica,sans-serif;'>"
  + "<div style='max-width:650px;margin:30px auto;background:#ffffff;border-radius:14px;box-shadow:0 8px 25px rgba(0,0,0,0.08);overflow:hidden;'>"
  + "<div style='background:linear-gradient(135deg,#198754,#20c997);padding:22px;text-align:center;color:#fff;'>"
  + "<h2 style='margin:0;'>🏨 Tejasvi Hotel</h2>"
  + "<p style='margin:6px 0 0;'>Booking & Payment Successful</p>"
  + "</div>"
  + "<div style='padding:28px;color:#333;font-size:14px;line-height:1.6;'>"
  + "<p>Dear <b>" + name + "</b>,</p>"
  + "<p>Your hotel room booking and payment have been successfully completed.</p>"
  + "<div style='background:#f8f9fa;border-radius:10px;padding:18px;margin:18px 0;'>"
  + "<b>Booking ID :</b> THB" + booking_id + "<br>"
  + "<b>Room Type :</b> " + room_type + "<br>"
  + "<b>Check-In :</b> " + checkInPretty + "<br>"
  + "<b>Check-Out :</b> " + checkOutPretty + "<br><br>"
  + "<b>Payment Mode :</b> " + payment_method + "<br>"
  + "<b>Payment Status :</b> <span style='color:#198754;font-weight:bold;'>PAID</span>"
  + "</div>"
  + "<p>Please show this confirmation email at the hotel reception during check-in.</p>"
  + "<p>We look forward to hosting you.</p>"
  + "<p>Warm regards,<br><b>Tejasvi Hotel Team</b></p>"
  + "</div>"
  + "<div style='background:#f1f3f5;padding:14px;text-align:center;font-size:12px;color:#777;'>"
  + "© 2026 Tejasvi Hotel. All rights reserved."
  + "</div>"
  + "</div></body></html>";
}

/* =====================================================
   6. SEND EMAIL
   ===================================================== */

final String fromEmail = "archanavaghela52@gmail.com";
final String password  = "gftl qmsg xvnf ambq";

Properties props = new Properties();
    props.put("mail.smtp.host", "smtp.gmail.com");
    props.put("mail.smtp.port", "587");
    props.put("mail.smtp.auth", "true");
    props.put("mail.smtp.starttls.enable", "true");
    props.put("mail.smtp.ssl.protocols", "TLSv1.2");
    props.put("mail.smtp.ssl.trust", "smtp.gmail.com");


Session mailSession = Session.getInstance(
    props,
    new Authenticator() {
        protected PasswordAuthentication getPasswordAuthentication() {
            return new PasswordAuthentication(fromEmail, password);
        }
    }
);

MimeMessage msg = new MimeMessage(mailSession);
msg.setFrom(new InternetAddress(fromEmail));
msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(email));
msg.setSubject(subject);

Multipart multipart = new MimeMultipart();
MimeBodyPart textPart = new MimeBodyPart();
textPart.setContent(message, "text/html; charset=UTF-8");
multipart.addBodyPart(textPart);

msg.setContent(multipart);
Transport.send(msg);
%>

<!DOCTYPE html>
<html>
<head>
<title>Booking Successful</title>
</head>
<body>
<script>
alert(
"✓ BOOKING SUCCESSFUL!\n\n" +
"Booking ID: THB<%= booking_id %>\n\n" +
"Thank you for booking!"
);
window.location.href = "../index.jsp";
</script>
</body>
</html>

<%
} catch (Exception e) {
    e.printStackTrace();
        out.println("<h3 style='color:red'>" + e.getMessage() + "</h3>");
} finally {
    try { if (rs != null) rs.close(); } catch(Exception e){}
    try { if (ps != null) ps.close(); } catch(Exception e){}
    try { if (con != null) con.close(); } catch(Exception e){}
}
%>