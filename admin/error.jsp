<%@ page isErrorPage="true" %>

<h2 style="color:red;">Something went wrong!</h2>

<b>Error Message:</b>
<pre>
<%= exception %>
</pre>

<b>Stack Trace:</b>
<pre>
<%
exception.printStackTrace(new java.io.PrintWriter(out));
%>
</pre>