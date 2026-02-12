<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%
String pass=null,uid=null;
try
{
String a = request.getParameter("uid");
String b= request.getParameter("pass");
String name=null,u=null,email=null;

if(a.equals("bsp") && b.equals("bsp"))
	{
	session.setAttribute("name",a);
response.sendRedirect("bsp_home.jsp");
}
else
   if(a.equals("isp") && b.equals("isp"))
	{
	session.setAttribute("name",a);
response.sendRedirect("isp_home.jsp");
} 
else
{
response.sendRedirect("bsp_login.jsp?message=fail");
}
}
catch(Exception e1)
{
System.out.println(e1.getMessage());
}

%>