<%-- 
    Document   : add_song
    Created on : May 12, 2025, 1:07:01 PM
    Author     : ASUS
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
         
         <form action="Upload" method="post" enctype="multipart/form-data">
            <pre>
                
<input type="text" name="name" placeholder="Enter Song name">
<input type="text" name="singer" placeholder="Enter Singer">
<input type="text" name="movie_album" placeholder="Enter movie/album name">
<input type="text" name="language" placeholder="Enter Language"> 
<input type="text" name="writer" placeholder="Enter Song writer">
Choose file<input type="file" name="song">
<select name="song_type">
    <option>Choose Song Type</option><option>Romantic Song</option><option>Item Song</option><option>Sad Song</option><option>Old Song</option><option>Lofi Song</option><option>Pop Song</option><option>Remix Song</option><option>Bhajan Keertan</option>
</select>  
       <input type="submit" value="Upload">      
            </pre>
        </form> 
         
         
         <%
         
         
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