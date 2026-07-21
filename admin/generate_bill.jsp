<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Properties" %>
<%@ page import="com.itextpdf.text.*" %>
<%@ page import="com.itextpdf.text.pdf.*" %>
<%@ page import="com.itextpdf.text.pdf.draw.LineSeparator" %>
<%@ page import="javax.mail.*" %>
<%@ page import="javax.mail.internet.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
String id = request.getParameter("id");

if(id == null || id.trim().equals("")){
    throw new Exception("Booking ID is missing");
}
%>
<%

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {

Class.forName("com.mysql.jdbc.Driver");
con = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

/* ================= JOIN ================= */

ps = con.prepareStatement(
"SELECT b.*, r.price FROM booking b " +
"JOIN rooms r ON b.room_type=r.room_type " +
"WHERE b.booking_id=?"
);
ps.setInt(1, Integer.parseInt(id));
rs = ps.executeQuery();

if(rs.next()){

/* ================= FILE ================= */

        String fileName = "THB-" + id + ".pdf";
        String billsFolder = application.getRealPath("/") + "bills";

        File dir = new File(billsFolder);
        if (!dir.exists()) dir.mkdirs();

        String fullPath = billsFolder + File.separator + fileName;
/* ================= SMART STAY ================= */

Timestamp checkInTS = rs.getTimestamp("check_in");
Timestamp checkOutTS = rs.getTimestamp("check_out");

if(checkInTS == null || checkOutTS == null){
    throw new Exception("Check-in/out missing");
}

long diffMillis = checkOutTS.getTime() - checkInTS.getTime();
if(diffMillis <= 0){
    diffMillis = 60L * 60L * 1000L; // minimum 1 hour
}

double totalHours = diffMillis / (1000.0 * 60 * 60);
totalHours = Math.ceil(totalHours);

long nights = (long)Math.ceil(totalHours / 24.0);

/* ================= PRICE ================= */

double pricePerNight = rs.getDouble("price");
double pricePerHour = pricePerNight / 24.0;

double subTotal;

if(totalHours < 24){
    subTotal = totalHours * pricePerHour;
}else{
    subTotal = nights * pricePerNight;
}

double gstAmount = subTotal * 0.18;
double grandTotal = subTotal + gstAmount;

/* ================= FORMAT DATE ================= */

SimpleDateFormat pdfDateFmt =
    new SimpleDateFormat("dd MMM yyyy, hh:mm a");

String checkInPdf = pdfDateFmt.format(checkInTS);
String checkOutPdf = pdfDateFmt.format(checkOutTS);

/* ================= STAY LABEL ================= */

String stayLabelPdf;
String stayValuePdf;

if(totalHours < 24){
    stayLabelPdf = "Hours Stayed";
    stayValuePdf = String.valueOf((long)totalHours);
}else{
    stayLabelPdf = "Total Nights";
    stayValuePdf = String.valueOf(nights);
}

/* ================= PDF ================= */

Document document = new Document(PageSize.A4,40,40,50,40);
PdfWriter.getInstance(document,new FileOutputStream(fullPath));
document.open();

/* ================= COLORS ================= */

BaseColor gold = new BaseColor(200,161,101);
BaseColor borderGray = new BaseColor(210,210,210);
BaseColor lightFill = new BaseColor(248,248,248);

/* ================= FONTS ================= */

Font titleFont = new Font(Font.FontFamily.HELVETICA, 32, Font.BOLD, gold); // 🔥 bigger hotel name
Font headerFont = new Font(Font.FontFamily.HELVETICA, 13, Font.BOLD);

Font normalFont = new Font(
    Font.FontFamily.HELVETICA,
    13,                          // 🔥 increased from 11 → 13
    Font.NORMAL,
    new BaseColor(80,80,80)
);

Font totalFont = new Font(Font.FontFamily.HELVETICA, 16, Font.BOLD);
Font footerFont = new Font(
    Font.FontFamily.HELVETICA,
    11,                          // 🔥 slightly bigger footer
    Font.NORMAL,
    new BaseColor(120,120,120)
);
/* ================= GOLD TOP BAR ================= */

PdfPTable topBar = new PdfPTable(1);
topBar.setWidthPercentage(100);

PdfPCell topCell = new PdfPCell(new Phrase(" "));
topCell.setBackgroundColor(gold);
topCell.setFixedHeight(8f);
topCell.setBorder(Rectangle.NO_BORDER);

topBar.addCell(topCell);
document.add(topBar);
document.add(new Paragraph(" "));

/* ================= HEADER ================= */

/* ================= HEADER ================= */

PdfPTable headerTable = new PdfPTable(2);
headerTable.setWidthPercentage(100);
headerTable.setWidths(new float[]{1.2f, 3f});
headerTable.setSpacingAfter(10f);

/* ===== LOGO ===== */

PdfPCell logoCell;

try{
    String logoPath = application.getRealPath("/") + "admin/images/A6.png";
    Image logo = Image.getInstance(logoPath);

    logo.scaleToFit(95, 95);

    logoCell = new PdfPCell(logo);
}catch(Exception ex){
    logoCell = new PdfPCell(new Phrase(" "));
}

/* ⭐ THIS CONTROLS LOGO POSITION */

logoCell.setBorder(Rectangle.NO_BORDER);
logoCell.setHorizontalAlignment(Element.ALIGN_LEFT);
logoCell.setVerticalAlignment(Element.ALIGN_MIDDLE);
logoCell.setPaddingTop(30f);     // 🔥 MOVE DOWN (adjust here)
logoCell.setPaddingBottom(5f);

headerTable.addCell(logoCell);

/* ===== HOTEL INFO ===== */

PdfPCell infoCell = new PdfPCell();
infoCell.setBorder(Rectangle.NO_BORDER);
infoCell.setVerticalAlignment(Element.ALIGN_MIDDLE);
infoCell.setPaddingLeft(10f);

infoCell.addElement(new Paragraph("TEJASVI HOTEL", titleFont));
infoCell.addElement(new Paragraph("Luxury Stay | Vadodara, Gujarat", normalFont));
infoCell.addElement(new Paragraph("Phone: +91 98099 99099", normalFont));

headerTable.addCell(infoCell);

document.add(headerTable);
document.add(new Paragraph(" "));
/* ================= INVOICE TITLE ================= */

Font invoiceFont = new Font(Font.FontFamily.HELVETICA,16,Font.BOLD,new BaseColor(70,70,70));
Paragraph invoice = new Paragraph("BOOKING INVOICE", invoiceFont);
invoice.setAlignment(Element.ALIGN_CENTER);
invoice.setSpacingBefore(5f);
invoice.setSpacingAfter(18f);
document.add(invoice);

/* ================= TABLE ================= */

PdfPTable table = new PdfPTable(2);
table.setWidthPercentage(100);
table.setSpacingBefore(10f);
table.setSpacingAfter(15f);
table.setWidths(new float[]{1.2f,2f});

PdfPCell leftCell;
PdfPCell rightCell;

/* Guest Name */

leftCell = new PdfPCell(new Phrase("Guest Name", headerFont));
leftCell.setBackgroundColor(lightFill);
leftCell.setPadding(10f);
leftCell.setBorderColor(borderGray);
table.addCell(leftCell);

rightCell = new PdfPCell(new Phrase(rs.getString("name"), normalFont));
rightCell.setPadding(10f);
rightCell.setBorderColor(borderGray);
table.addCell(rightCell);

/* Room Type */

leftCell = new PdfPCell(new Phrase("Room Type", headerFont));
leftCell.setBackgroundColor(lightFill);
leftCell.setPadding(10f);
leftCell.setBorderColor(borderGray);
table.addCell(leftCell);

rightCell = new PdfPCell(new Phrase(rs.getString("room_type"), normalFont));
rightCell.setPadding(10f);
rightCell.setBorderColor(borderGray);
table.addCell(rightCell);

/* Check In */

leftCell = new PdfPCell(new Phrase("Check In", headerFont));
leftCell.setBackgroundColor(lightFill);
leftCell.setPadding(10f);
leftCell.setBorderColor(borderGray);
table.addCell(leftCell);

rightCell = new PdfPCell(new Phrase(checkInPdf, normalFont));
rightCell.setPadding(10f);
rightCell.setBorderColor(borderGray);
table.addCell(rightCell);

/* Check Out */

leftCell = new PdfPCell(new Phrase("Check Out", headerFont));
leftCell.setBackgroundColor(lightFill);
leftCell.setPadding(10f);
leftCell.setBorderColor(borderGray);
table.addCell(leftCell);

rightCell = new PdfPCell(new Phrase(checkOutPdf, normalFont));
rightCell.setPadding(10f);
rightCell.setBorderColor(borderGray);
table.addCell(rightCell);

/* Dynamic Stay */

leftCell = new PdfPCell(new Phrase(stayLabelPdf, headerFont));
leftCell.setBackgroundColor(lightFill);
leftCell.setPadding(10f);
leftCell.setBorderColor(borderGray);
table.addCell(leftCell);

rightCell = new PdfPCell(new Phrase(stayValuePdf, normalFont));
rightCell.setPadding(10f);
rightCell.setBorderColor(borderGray);
table.addCell(rightCell);

/* Price / Night */

leftCell = new PdfPCell(new Phrase("Price / Night", headerFont));
leftCell.setBackgroundColor(lightFill);
leftCell.setPadding(10f);
leftCell.setBorderColor(borderGray);
table.addCell(leftCell);

rightCell = new PdfPCell(new Phrase("Rs. "+pricePerNight, normalFont));
rightCell.setPadding(10f);
rightCell.setBorderColor(borderGray);
table.addCell(rightCell);

/* Subtotal */

leftCell = new PdfPCell(new Phrase("Subtotal", headerFont));
leftCell.setBackgroundColor(lightFill);
leftCell.setPadding(10f);
leftCell.setBorderColor(borderGray);
table.addCell(leftCell);

rightCell = new PdfPCell(new Phrase("Rs. "+String.format("%.2f",subTotal), normalFont));
rightCell.setPadding(10f);
rightCell.setBorderColor(borderGray);
table.addCell(rightCell);

/* GST */

leftCell = new PdfPCell(new Phrase("GST (18%)", headerFont));
leftCell.setBackgroundColor(lightFill);
leftCell.setPadding(10f);
leftCell.setBorderColor(borderGray);
table.addCell(leftCell);

rightCell = new PdfPCell(new Phrase("Rs. "+String.format("%.2f",gstAmount), normalFont));
rightCell.setPadding(10f);
rightCell.setBorderColor(borderGray);
table.addCell(rightCell);

/* GRAND TOTAL */

PdfPCell totalLabel = new PdfPCell(new Phrase("GRAND TOTAL", headerFont));
totalLabel.setPadding(12f);
totalLabel.setBorder(Rectangle.NO_BORDER);
table.addCell(totalLabel);

PdfPCell totalCell = new PdfPCell(
    new Phrase("Rs. "+String.format("%.2f",grandTotal), totalFont)
);
totalCell.setBackgroundColor(new BaseColor(192,154,63));
totalCell.setHorizontalAlignment(Element.ALIGN_CENTER);
totalCell.setPadding(14f);
totalCell.setBorder(Rectangle.NO_BORDER);
table.addCell(totalCell);

document.add(table);

/* ================= FOOTER ================= */

Paragraph thanks = new Paragraph(
"Thank you for choosing Tejasvi Hotel.\nWe look forward to welcoming you again for another luxury experience.",
footerFont
);
thanks.setAlignment(Element.ALIGN_CENTER);
thanks.setSpacingBefore(10f);
document.add(thanks);

document.close();

/* ================= EMAIL SEND ================= */

try{
String toEmail = rs.getString("email");

if(toEmail != null && !toEmail.trim().equals("")){

final String fromEmail = "archanavaghela52@gmail.com";
final String password = "gftl qmsg xvnf ambq";

/* SMTP */
Properties props = new Properties();
    props.put("mail.smtp.host", "smtp.gmail.com");
    props.put("mail.smtp.port", "587");
    props.put("mail.smtp.auth", "true");
    props.put("mail.smtp.starttls.enable", "true");
    props.put("mail.smtp.ssl.protocols", "TLSv1.2");
    props.put("mail.smtp.ssl.trust", "smtp.gmail.com");

Session mailSession = Session.getInstance(
props,
new Authenticator(){
protected PasswordAuthentication getPasswordAuthentication(){
return new PasswordAuthentication(fromEmail,password);
}
});

/* FORMAT TIME FOR MAIL */

SimpleDateFormat mailFmt =
    new SimpleDateFormat("dd MMM yyyy, hh:mm a");

String checkInMail = mailFmt.format(checkInTS);
String checkOutMail = mailFmt.format(checkOutTS);

/* STAY LABEL FOR MAIL */

String stayLabelMail;
String stayValueMail;

if(totalHours < 24){
    stayLabelMail = "Hours Stayed";
    stayValueMail = String.valueOf((long)totalHours);
}else{
    stayLabelMail = "Nights";
    stayValueMail = String.valueOf(nights);
}

/* MESSAGE */

MimeMessage message = new MimeMessage(mailSession);
message.setFrom(new InternetAddress(fromEmail));
message.addRecipient(Message.RecipientType.TO,new InternetAddress(toEmail));
message.setSubject("Your Luxury Stay Confirmation - Tejasvi Hotel");

MimeBodyPart textPart = new MimeBodyPart();

String emailHtml =
"<div style='font-family:Segoe UI,Arial,sans-serif;background:#f4f6f8;padding:30px'>" +
"<div style='max-width:600px;margin:auto;background:#ffffff;border-radius:14px;" +
"box-shadow:0 10px 30px rgba(0,0,0,0.08);overflow:hidden'>" +

"<div style='background:linear-gradient(135deg,#c8a165,#b99365);" +
"color:#fff;padding:28px;text-align:center'>" +
"<h2 style='margin:0;font-weight:600;'>TEJASVI HOTEL</h2>" +
"</div>" +

"<div style='padding:32px;color:#333'>" +
"Dear <b>" + rs.getString("name") + "</b><br><br>" +

"Room Type: <b>" + rs.getString("room_type") + "</b><br>" +
"Check-In: <b>" + checkInMail + "</b><br>" +
"Check-Out: <b>" + checkOutMail + "</b><br>" +
stayLabelMail + ": <b>" + stayValueMail + "</b><br><br>" +

"<b style='font-size:18px;color:#b99365'>" +
"Grand Total: Rs. " + String.format("%.2f", grandTotal) + "</b>" +

"<p>Your detailed invoice is attached.</p>" +
"</div></div></div>";

textPart.setContent(emailHtml, "text/html; charset=UTF-8");

/* ATTACH PDF */

MimeBodyPart filePart = new MimeBodyPart();
filePart.attachFile(fullPath);

Multipart multipart = new MimeMultipart();
multipart.addBodyPart(textPart);
multipart.addBodyPart(filePart);

message.setContent(multipart);
Transport.send(message);
}
}catch(Exception mailEx){
mailEx.printStackTrace();
}

/* ================= OPEN ================= */

response.sendRedirect("../bills/" + fileName);
return;
}

}catch(Exception e){
}
%>