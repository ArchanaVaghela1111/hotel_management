<%@ page import="java.sql.*,java.io.*,java.util.*" %>
<%@ page import="org.apache.commons.fileupload.*" %>
<%@ page import="org.apache.commons.fileupload.disk.*" %>
<%@ page import="org.apache.commons.fileupload.servlet.*" %>

<%
/* ================= INSERT WITH FILE UPLOAD ================= */

if(session.getAttribute("admin") == null){
    response.sendRedirect("admin_login.jsp");
    return;
}

if(ServletFileUpload.isMultipartContent(request)){

    String room_type = "";
    String description = "";
    String price = "";
    String guest = "";
    String imgPath = "";

    DiskFileItemFactory factory = new DiskFileItemFactory();
    ServletFileUpload upload = new ServletFileUpload(factory);

    try{   
        List<FileItem> items = upload.parseRequest(request);

        for(FileItem item : items){

            if(item.isFormField()){
                if(item.getFieldName().equals("room_type"))
                    room_type = item.getString("UTF-8");

                if(item.getFieldName().equals("description"))
                    description = item.getString("UTF-8");

                if(item.getFieldName().equals("price"))
                    price = item.getString("UTF-8");

                if(item.getFieldName().equals("guest"))
                    guest = item.getString("UTF-8");

            }else{
                if(item.getSize() > 0){
                    String fileName = System.currentTimeMillis()+"_"+item.getName();
                    String uploadPath = application.getRealPath("/")+"img/rooms_uploads";
                    File dir = new File(uploadPath);
                    if(!dir.exists())
                    {
                        dir.mkdirs();
                    }

                    item.write(new File(uploadPath + "/" + fileName));
                    imgPath = "img/rooms_uploads/" + fileName;
                }
            }
        }

        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

        PreparedStatement ps = con.prepareStatement("INSERT INTO rooms(room_type,description,price,guest,image) VALUES(?,?,?,?,?)");
        ps.setString(1,room_type);
        ps.setString(2,description);
        ps.setString(3,price);
        ps.setString(4,guest);
        ps.setString(5,imgPath);
        ps.executeUpdate();

        con.close();
        response.sendRedirect("rooms_data.jsp?success=1");

    }catch(Exception e){
        out.println(e);
    }
}
%>