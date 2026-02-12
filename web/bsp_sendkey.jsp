
<%@page import="java.sql.ResultSet"%>
<%@page import="java.util.Random"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@ page  import="java.sql.*" import="databaseconnection.*"%>

<%
String site=request.getParameter("site");
System.out.println("in app");
try
{
       Random r = new Random();
            
            int ii = r.nextInt(100000-50000)+50000;
            String k = Integer.toString(ii);
            String ky="DK"+ii;
           // String k1 = ii+"";
            System.out.println("WEBSITE KEY: "+ky);
            
	int total=0,used=0;
        
        Connection con1= databasecon.getconnection();
Statement st1= con1.createStatement();
System.out.println(site);
String sql1="update domain set CONTROL='KEY SEND' where domain_name='"+site+"'";
st1.executeUpdate(sql1);
        
Connection con= databasecon.getconnection();
Statement st= con.createStatement();
System.out.println(site);
String nn="NULL";
String sql="insert into site values('"+site+"','"+nn+"','"+nn+"','"+nn+"','"+nn+"','"+nn+"','"+ky+"')";

//String sss1 = "select total_memory,used from server where server_name='"+server+"'";
int j=st.executeUpdate(sql);
if(j>0)
	{
    
                 
	response.sendRedirect("bsp_isp_respond.jsp?message=Success");
	}
else
       {
    response.sendRedirect("bsp_isp_respond.jsp?message=error");
       }
}
catch(Exception e)
{
	System.out.println(e);
} 
%>

