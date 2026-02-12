<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%
String site=request.getParameter("site");
System.out.println("in app");
try
{
	int total=0,used=0;
Connection con= databasecon.getconnection();
Statement st= con.createStatement();
System.out.println(site);
String sql="update domain set CONTROL='ISP' where domain_name='"+site+"'";

//String sss1 = "select total_memory,used from server where server_name='"+server+"'";
int j=st.executeUpdate(sql);
if(j>0)
	{
	response.sendRedirect("bsp_domain_status.jsp?message=Success");
	}
else
       {
    response.sendRedirect("bsp_domain_status.jsp?message=error");
       }
}
catch(Exception e)
{
	System.out.println(e);
} 
%>

