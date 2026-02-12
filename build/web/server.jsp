<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%
String site=request.getParameter("site");
String server=request.getParameter("server");
String memory=request.getParameter("memory");
System.out.println("in server");
try
{
	int total=0,used=0;
Connection con= databasecon.getconnection();
Statement st= con.createStatement();
String sss1 = "select total_memory,used from server where server_name='"+server+"'";
//String sss1 = "select total_memory,used from server where server_name='"+server+"'";
ResultSet rs=st.executeQuery(sss1);
while(rs.next())
{

	total=rs.getInt(1);
	used=rs.getInt(2);
}
used=used+Integer.parseInt(memory);

	String sql="update server set used="+used+" where server_name='"+server+"'";

int i=st.executeUpdate(sql);
String sql1="update domain set Status='"+server+"',CONTROL='BSP' where domain_name='"+site+"'";
int j=st.executeUpdate(sql1);
if(i>0 && j>0)
	{

	response.sendRedirect("isp_home.jsp?message=Success");
	}
else
       {
    response.sendRedirect("isp_home.jsp?message=error");
       }
}
catch(Exception e)
{
	System.out.println(e);
} 
%>

