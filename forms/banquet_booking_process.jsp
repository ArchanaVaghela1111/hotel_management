<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.io.*" %>
<%@ page import="javax.mail.*" %>
<%@ page import="javax.mail.internet.*" %>
<%@ page import="org.apache.commons.fileupload.*" %>
<%@ page import="org.apache.commons.fileupload.disk.*" %>
<%@ page import="org.apache.commons.fileupload.servlet.*" %>

<%
/* ================= LOGIN CHECK ================= */
if (session.getAttribute("user") == null) {
    response.sendRedirect("../login.jsp?msg=login_required");
    return;
}

/* ================= VARIABLES ================= */
String name = null;
String email = null;
String mobile = null;
String event_date = null;
String banquet_type = null;
String guest_count = null;
String food_type = null;
String event_type = null;
String decoration = null;
String payment_method = null;
String card_type = null;
String upi_screenshot = null;
String total_amount = null;

/* ================= FORM + FILE PARSE ================= */
DiskFileItemFactory factory = new DiskFileItemFactory();
ServletFileUpload upload = new ServletFileUpload(factory);
List<FileItem> items = upload.parseRequest(request);

for (FileItem item : items) {

    if (item.isFormField()) {

        String field = item.getFieldName();
        String value = item.getString("UTF-8");

        if ("name".equals(field)) name = value;
        else if ("email".equals(field)) email = value;
        else if ("mobile".equals(field)) mobile = value;
        else if ("event_date".equals(field)) event_date = value;
        else if ("banquet_type".equals(field)) banquet_type = value;
        else if ("guest_count".equals(field)) guest_count = value;
        else if ("food_type".equals(field)) food_type = value;
        else if ("event_type".equals(field)) event_type = value;
        else if ("decoration".equals(field)) decoration = value;
        else if ("payment_method".equals(field)) payment_method = value;
        else if ("card_type".equals(field)) card_type = value;
        else if ("total_amount".equals(field)) total_amount = value;

    } else {

        if ("upi_screenshot".equals(item.getFieldName()) && item.getSize() > 0) {

            upi_screenshot = new File(item.getName()).getName();
            String uploadPath = application.getRealPath("/") + "payment_screenshots";
            File dir = new File(uploadPath);
            if (!dir.exists()) dir.mkdirs();

            item.write(new File(uploadPath + File.separator + upi_screenshot));
        }
    }
}

/* ================= PAYMENT STATUS ================= */
String payment_status = "PENDING";
if ("CARD".equals(payment_method) || "UPI".equals(payment_method)) {
    payment_status = "PAID";
}
int totalAmountInt = 0;

if (total_amount != null && !total_amount.trim().isEmpty()) {

    // Remove Rs, ₹, commas, spaces
    total_amount = total_amount.replaceAll("[^0-9]", "");

    if (!total_amount.isEmpty()) {
        totalAmountInt = Integer.parseInt(total_amount);
    }
}

/* ================= DATABASE INSERT ================= */
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;
int booking_id = 0;

try {

    Class.forName("com.mysql.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/luxury", "root", ""
    );

    ps = con.prepareStatement(
        "INSERT INTO banquet_booking " +
        "(name, email, mobile, event_date, banquet_type, guest_count, food_type, event_type, decoration, payment_method, card_type, upi_screenshot, total_amount, payment_status) " +
        "VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
        Statement.RETURN_GENERATED_KEYS
    );

    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, mobile);
    ps.setString(4, event_date);
    ps.setString(5, banquet_type);
    ps.setString(6, guest_count);
    ps.setString(7, food_type);
    ps.setString(8, event_type);
    ps.setString(9, decoration);
    ps.setString(10, payment_method);

    if (card_type != null && !card_type.isEmpty())
        ps.setString(11, card_type);
    else
        ps.setNull(11, java.sql.Types.VARCHAR);

    if (upi_screenshot != null && !upi_screenshot.isEmpty())
        ps.setString(12, upi_screenshot);
    else
        ps.setNull(12, java.sql.Types.VARCHAR);

    ps.setInt(13, totalAmountInt);
    ps.setString(14, payment_status);

    ps.executeUpdate();

    rs = ps.getGeneratedKeys();
    if (rs.next()) booking_id = rs.getInt(1);

/* ================= EMAIL ================= */
String subject = "Tejasvi Hotel - Banquet Booking Confirmation";

String message =
    "Dear " + name + ",\n\n" +
    "Your banquet booking has been successfully confirmed.\n\n" +
    "Booking ID : THB" + booking_id + "\n" +
    "Banquet Hall : " + banquet_type + "\n" +
    "Event Date : " + event_date + "\n" +
    "Event Type : " + event_type + "\n" +
    "Guest Count : " + guest_count + "\n" +
    "Food Type : " + food_type + "\n" +
    "Decoration : " + decoration + "\n" +
    "Total Amount : Rs." + total_amount + "\n\n" +
    "Payment Mode : " + payment_method + "\n" +
    "Payment Status : " + payment_status + "\n\n" +
    "Thank you for choosing Tejasvi Hotel.\n\n" +
    "Warm Regards,\nTejasvi Hotel Team";

    final String fromEmail = "archanavaghela52@gmail.com";
    final String password = "gftl qmsg xvnf ambq";

    Properties props = new Properties();

    props.put("mail.smtp.host", "smtp.gmail.com");
    props.put("mail.smtp.port", "587");

    props.put("mail.smtp.auth", "true");
    props.put("mail.smtp.starttls.enable", "true");
    props.put("mail.smtp.starttls.required", "true");

    props.put("mail.smtp.ssl.protocols", "TLSv1.2");
    props.put("mail.smtp.ssl.trust", "smtp.gmail.com");

    Session mailSession = Session.getInstance(props,
        new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        });

    Message msg = new MimeMessage(mailSession);
    msg.setFrom(new InternetAddress(fromEmail));
    msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(email));
    msg.setSubject(subject);
    msg.setText(message);

    Transport.send(msg);
%>

<!DOCTYPE html>
<html>
<body>
<script>
alert("✓ BOOKING SUCCESSFUL!\nBooking ID: THB<%= booking_id %>");
window.location.href = "../index.jsp";
</script>
</body>
</html>

<%
} catch (Exception e) {
    e.printStackTrace();
    out.println("<h3 style='color:red'>Error occurred while booking.</h3>");
    out.println(e.getMessage());
} finally {
    if (rs != null) rs.close();
    if (ps != null) ps.close();
    if (con != null) con.close();
}
%>
