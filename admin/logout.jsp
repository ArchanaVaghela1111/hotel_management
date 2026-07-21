<%
session.invalidate();
response.sendRedirect(request.getContextPath()+"/admin/admin_login.jsp");
%>
