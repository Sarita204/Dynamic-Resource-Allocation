<%-- 
    Document   : index
    Created on : 31 Jul, 2015, 6:49:51 PM
    Author     : SYSTEM6
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<!--
Design by TEMPLATED
http://templated.co
Released for free under the Creative Commons Attribution License

Name       : Briefcase 
Description: A two-column, fixed-width design with dark color scheme.
Version    : 1.0
Released   : 20132602

-->
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Profit Maximization</title>
<meta name="keywords" content="" />
<meta name="description" content="" />
<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.7.1/jquery.min.js"></script>
<script type="text/javascript" src="jquery.slidertron-1.1.js"></script>
<link href="http://fonts.googleapis.com/css?family=Open+Sans:400,300,600,700|Archivo+Narrow:400,700" rel="stylesheet" type="text/css">
<link href="default.css" rel="stylesheet" type="text/css" media="all" />
<!--[if IE 6]>
<link href="default_ie6.css" rel="stylesheet" type="text/css" />
<![endif]-->
</head>
<body>
<div id="header" class="container">
        <br></br>
	<div>
		<h1 style="color:#F4F0F0"><center>FAIR RESOURCE ALLOCATION FOR DATA-INTENSIVE COMPUTING IN THE CLOUD</center></h1>
	</div>
	
</div>
<div id="banner" class="container">
	<div id="slider">
		<div class="viewer">
			<div class="reel">
				<div class="slide"> <a class="link" href="#">Full story ...</a> <img src="images/00000.jpg" alt="" /> </div>
				<div class="slide"> <a class="link" href="#">Full story ...</a> <img src="images/02.jpg" alt="" /> </div>
				<div class="slide"> <a class="link" href="#">Full story ...</a> <img src="images/03.jpg" alt="" /> </div>
				<div class="slide"> <a class="link" href="#">Full story ...</a> <img src="images/04.jpg" alt="" /> </div>
			</div>
		</div>
		<div class="indicator">
			<ul>
				<li class="active">1</li>
				<li>2</li>
				<li>3</li>
				<li>4</li>
			</ul>
		</div>
	</div>
	<script type="text/javascript">
		$('#slider').slidertron({
			viewerSelector: '.viewer',
			reelSelector: '.viewer .reel',
			slidesSelector: '.viewer .reel .slide',
			advanceDelay: 3000,
			speed: 'slow',
			navPreviousSelector: '.previous-button',
			navNextSelector: '.next-button',
			indicatorSelector: '.indicator ul li',
			slideLinkSelector: '.link'
		});
	</script> 
</div>
    <div id="menu"> 
    <!-- HINT: Set the class of any menu link below to "active" to make it appear active -->
    <ul>
      <li><a href="isp_home.jsp" >Home</a></li>
      <li><a href="cloud_sites.jsp">Cloud Sites</a></li>
      <li><a href="server_status.jsp">Server Status</a></li>
      <li><a href="csp_allocatemem.jsp">Allocate Memory</a></li>
      
    
    </ul>
    <br />
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <font color="#FFFFFF"><strong><em>Welcome Business service provider:</em></strong></font>&nbsp;&nbsp;&nbsp;&nbsp;<font color="#99FFFF" size="+2" face="Courier New"><strong><em></em></strong></font> 
  </div>
<div id="page" class="container">
	<div id="primarycontainer"> 
	   <div id="primarycontent"> 
      <!-- Primary content area start -->

<div id="main-wrap">
    



          <p> <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Site Details</font></em></strong> 
            <br/>
          <br/>
            </p>
<%
String opt="Proccessing";
String ren=null,site_name=null,date=null,sla_plan=null,used=null,allocated=null,server=null;
try
{
Connection con = databasecon.getconnection();
Statement st = con.createStatement();
String sss = "select * from domain";
ResultSet rs=st.executeQuery(sss);
%>
 <table border=1>
	  <tr>
	  <th>Domain Name</th>
	  <th>Date</th>
          <th>Renting Scheme</th>
	  <th>SLA Agreement</th>
	  <th>Used</th>
	  <th>Allocated</th>
	  <th>ServerName</th>
          
	  </tr>
	  
<%

while(rs.next())
{

	site_name=rs.getString(1);
	date=rs.getString("reg_date");
        ren=rs.getString("renting_scheme");
	sla_plan=rs.getString("sla_plan");
	used=rs.getString("used");
	allocated=rs.getString("memory");
	server=rs.getString("Status");
        
       
%><tr>
	  <td><%=site_name%></td>
	  <td><%=date%></td>
           <td><%=ren%></td>
	  <td><%=sla_plan%></td>
	  <td><%=used%></td>
	  <td><%=allocated%></td>
	  <td><%=server%></td>
          
	  </tr>
	  <%

}
%>


</table>
<%
}
catch(Exception e)
	{
	System.out.println(e);
	}

%>
 

		</div>
</div>


<div id="copyright" class="container">
    <div class="copyright">
    <center>
		<p>Copyright © 2015 - <a href="http://www.micansinfotech.com" target="_blank">MICANS INFOTECH</a> </p>
      </center>
</div>
</body>
</html>
