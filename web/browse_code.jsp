
<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%@ page import="java.io.*,java.util.*, javax.servlet.*" %>
<%
String email=(String)session.getAttribute("email");
String domain_key=request.getParameter("domain_key");
String domain_name=request.getParameter("Site");


Connection con2 = databasecon.getconnection();
Statement st2 = con2.createStatement();


String sss = "select * from site where sitename='"+domain_name+"' and DOMAINKEY='"+domain_key+"'";
ResultSet rs=st2.executeQuery(sss);
if(rs.next())
{

                                                             // out.println("<font color='red'><blink>Your username and password is incorrect !</blink></font>");

response.sendRedirect("browse_file.jsp?msg=Upload ur file now..!");                                                    
}
else
       {
    
response.sendRedirect("create_site.jsp?msg=Domain Key doesnt match..!");     
       }


 %>