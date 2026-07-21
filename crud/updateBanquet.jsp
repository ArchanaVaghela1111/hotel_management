<%@ page import="java.sql.*,java.io.*,java.util.*" %>
<%@ page import="org.apache.commons.fileupload.*,org.apache.commons.fileupload.disk.*,org.apache.commons.fileupload.servlet.*" %>

<%
if(ServletFileUpload.isMultipartContent(request)){

    DiskFileItemFactory factory = new DiskFileItemFactory();
    ServletFileUpload upload = new ServletFileUpload(factory);

    int id = 0;
    String banquet_name = "";
    String person = "";
    String description = "";
    String price = "";
    String newImage = "", oldImage = "";

    Connection con = null;
    PreparedStatement ps = null;

    try{
        List<FileItem> items = upload.parseRequest(request);

        for(FileItem item : items){

            if(item.isFormField()){
                if("id".equals(item.getFieldName()))
                    id = Integer.parseInt(item.getString());

                if("banquet_name".equals(item.getFieldName()))
                    banquet_name = item.getString("UTF-8");

                if("person".equals(item.getFieldName()))
                    person = item.getString("UTF-8");

                if("description".equals(item.getFieldName()))
                    description = item.getString("UTF-8");

                if("price".equals(item.getFieldName()))
                    price = item.getString("UTF-8");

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

        ps = con.prepareStatement("UPDATE banquet SET banquet_name=?, person=?, description=?, price=?, image=? WHERE id=?");
        ps.setString(1, banquet_name);
        ps.setString(2, person);
        ps.setString(3, description);
        ps.setString(4, price);
        ps.setString(5, newImage);
        ps.setInt(6, id);

        ps.executeUpdate();

        response.sendRedirect("../admin/banquet_data.jsp");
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