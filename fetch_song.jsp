<%-- 
    Document   : fetch_song
    Created on : May 12, 2025, 1:35:40 PM
    Author     : ASUS
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <%
           try {
           
       
//load the driver
    Class.forName("com.mysql.cj.jdbc.Driver");
           
     //make the connection object
 Connection cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/project_7pm", "root", "root");
       
            //make preparedstatement object
            PreparedStatement ps=cn.prepareStatement("select * from song");
  
  

//execute the query
           
            ResultSet rs=ps.executeQuery();
            
            %>
            <table border="2"> 
                <caption><h2>Songs</h2></caption>
                <tr><th>ID</th><th>Name</th><th>Singer</th><th>Movie</th><th>Language</th><th>Song Type</th><th>writer</th><th>Song</th></tr>          
            <%
           while(rs.next())
           {
               String id=rs.getString("song_id");
               String name=rs.getString("name");
               String singer=rs.getString("singer");
               String movie_album=rs.getString("movie_album");
               String language=rs.getString("language");
              
               String s_type=rs.getString("song_type");
               String writer=rs.getString("writer");
               String fileName=rs.getString("filename");
         
               
           %>    
               
                <tr><td><%=id%></td><td><%=name%></td><td><%=singer%></td><td><%=movie_album%></td><td><%=language%></td><td><%=s_type%></td><td><%=writer%></td><td>
                     <audio controls>
  
  <source src="song/<%=fileName%>" type="audio/mpeg">
  Your browser does not support the audio tag.
</audio> 
                    </td></tr>        
               
             <%  
           }
           out.println("</table>");
        cn.close();
        } catch (Exception ex) {
            out.println(ex.toString());
        }      
            
            %>
    </body>
</html>