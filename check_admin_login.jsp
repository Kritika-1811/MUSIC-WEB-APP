<%-- 
    Document   : check_admin_login
    Created on : May 12, 2025, 1:03:08?PM
    Author     : ASUS
--%>

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
            String email = request.getParameter("mail");
            String pwd = request.getParameter("pwd");

            if (email.equalsIgnoreCase("ram@gmail.com") && pwd.equals("Ram@123")) 
            {
                
            session.setAttribute("email", email);
                response.sendRedirect("admin_home.jsp");
            } else {
        %>
                <h2>Email or password not match</h2>
                <%@ include file="admin_login.html" %>
        <%
            }
        %>
    </body>
</html>