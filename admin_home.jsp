<%-- 
    Document   : admin_home
    Created on : May 12, 2025, 1:01:51 PM
    Author     : ASUS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="jakarta.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        
        
        <%
          String email=(String)session.getAttribute("email");
         if(email!=null)
         {
         %>
         <%@ include file="admin_logout.html" %>
         <%
         out.println("<h2>welcome Home</h2>");
         out.println("<a href='add_song.jsp'>Add Song</a>");
         
         
         
        }
else
{
%>
<h2>Please login first</h2>
<%@ include file="admin_login.html" %>
<%
        }
            
            %>
    </body>
</html>