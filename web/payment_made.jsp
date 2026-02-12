<%@ page  import="java.sql.*" import="databaseconnection.*,java.text.SimpleDateFormat" %>

<%

String sla_plan=(String)session.getAttribute("sla_plan");
String rent=request.getParameter("rent");
String company_name=(String)session.getAttribute("company_name");
String addr=(String)session.getAttribute("addr");
String city=(String)session.getAttribute("city");
String country=(String)session.getAttribute("country");
String phone=(String)session.getAttribute("phone");
String memory=(String)session.getAttribute("memory");
String customer=(String)session.getAttribute("email");
String status="Proccessing";
String control="REGISTERED";
String web_plan=request.getParameter("web_plan");
String domain_name=request.getParameter("domain_name");
String payment_type=request.getParameter("payment_type");
String card_number=request.getParameter("card_number");
String card_exp=request.getParameter("card_exp");
String cvv=request.getParameter("cvv");
java.util.Date now = new java.util.Date();
	 String DATE_FORMAT1 = "dd/MM/yyyy";
	 SimpleDateFormat sdf1 = new SimpleDateFormat(DATE_FORMAT1);
     String strDateNew1 = sdf1.format(now);
try
{
Connection con1 = databasecon.getconnection();
Statement st1 = con1.createStatement();

String sss1 = "insert into domain( domain_name,customer_mail,sla_plan,rent,memory,company_name,address,city,country,phone,web_hosting_plan,payment_type,card_no,card_exp,cvv,Status,reg_date,used,CONTROL) values('"+domain_name+"','"+customer+"','"+sla_plan+"','Short Term','"+memory+"','"+company_name+"','"+addr+"','"+city+"','"+country+"','"+phone+"','"+web_plan+"','"+payment_type+"','"+card_number+"','"+card_exp+"','"+cvv+"','"+status+"','"+strDateNew1+"','0 kb','"+control+"')";

int i=st1.executeUpdate(sss1);
if(i>0)
	{
	response.sendRedirect("search_domain.jsp?msg=Success");
	}
	else
	{
			response.sendRedirect("search_domain.jsp?msg=error");

	}
}
catch(Exception e)
{
	System.out.println(e);
}
%>