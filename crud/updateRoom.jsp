<%@ page import="java.sql.*,java.io.*,java.util.*" %>
<%@ page import="org.apache.commons.fileupload.*,org.apache.commons.fileupload.disk.*,org.apache.commons.fileupload.servlet.*" %>

<%
if(ServletFileUpload.isMultipartContent(request)){

    DiskFileItemFactory factory = new DiskFileItemFactory();
    ServletFileUpload upload = new ServletFileUpload(factory);

    int id = 0;
    String room_type = "";
    String description = "";
    String price = "";
    String guest = "";
    String newImage = "", oldImage = "";

    Connection con = null;
    PreparedStatement ps = null;

    try{
        List<FileItem> items = upload.parseRequest(request);

        for(FileItem item : items){

            if(item.isFormField()){
                if("id".equals(item.getFieldName()))
                    id = Integer.parseInt(item.getString());

                if("room_type".equals(item.getFieldName()))
                    room_type = item.getString("UTF-8");

                if("description".equals(item.getFieldName()))
                    description = item.getString("UTF-8");

                if("price".equals(item.getFieldName()))
                    price = item.getString("UTF-8");

                if("guest".equals(item.getFieldName()))
                    guest = item.getString("UTF-8");

                if("oldImage".equals(item.getFieldName()))
                    oldImage = item.getString("UTF-8");
            }
            else if("image".equals(item.getFieldName()) && item.getSize() > 0){

                // delete old image
                File oldFile = new File(application.getRealPath("/") + oldImage);
                if(oldFile.exists()) oldFile.delete();

                // save new image
                String fileName = System.currentTimeMillis() + "_" + item.getName();
                String uploadPath = application.getRealPath("/") + "img";

                new File(uploadPath).mkdirs();
                item.write(new File(uploadPath + "/" + fileName));

                newImage = "img/" + fileName;
            }
        }

        if(newImage.equals("")) newImage = oldImage;

        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/luxury","root","");

        ps = con.prepareStatement("UPDATE rooms SET room_type=?, description=?, price=?, guest=?, image=? WHERE id=?");
        ps.setString(1, room_type);
        ps.setString(2, description);
        ps.setString(3, price);
        ps.setString(4, guest);
        ps.setString(5, newImage);
        ps.setInt(6, id);

        ps.executeUpdate();

        response.sendRedirect("../admin/rooms_data.jsp");
        return;

    }catch(Exception e){
        out.println("ERROR: " + e);
    }
    finally{
        if(ps != null) ps.close();
        if(con != null) con.close();
    }
}
%>