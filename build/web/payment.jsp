<%@ page  import="java.sql.*" import="databaseconnection.*"%>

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
    <%
String name=(String)session.getAttribute("name");
String domain_name=request.getParameter("domain_name");
String sla_plan=request.getParameter("sla_plan");
String rent=request.getParameter("rent");
String company_name=request.getParameter("company_name");
String addr=request.getParameter("addr");
String city=request.getParameter("city");
String country=request.getParameter("country");
String phone=request.getParameter("phone");
String memory=request.getParameter("memory");

session.setAttribute("domain_name",domain_name);
session.setAttribute("sla_plan",sla_plan);
session.setAttribute("rent",rent);
session.setAttribute("company_name",company_name);
session.setAttribute("addr",addr);
session.setAttribute("city",city);
session.setAttribute("country",country);
session.setAttribute("phone",phone);
session.setAttribute("memory",memory);


%>
<body>
<div id="header" class="container">
    <br></br>
    <br></br>
	<div>
		<h1 style="color:#F4F0F0"><center>
		  Dynamic Resource Allocation using Virtual<br />
		  Machines for Cloud Computing Environment
	  </center></h1>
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
      
  </div>
<div id="page" class="container">
	<div id="primarycontainer"> 
	   <div id="primarycontent"> 
      <!-- Primary content area start -->

<div id="main-wrap">
    <div id="sidebar"> 
	<font size="3" color="#7F8400 "><a href="user_home.jsp">Domain Register</a></font><br><br><br>
	<font size="3" color="#7F8400 "><a href="vie_profile.jsp">View Cloud User Details</a></font><br><br><br>
	<font size="3" color="#7F8400 "><a href="view_domain_details.jsp">View Domain Details</a></font><br><br><br>
	<font size="3" color="#7F8400 "><a href="create_site.jsp">Create Site</a></font><br><br><br>
	<font size="3" color="#7F8400 "><a href="view_site_status.jsp">View Site Status</a></font><br><br><br>
	<font size="3" color="#7F8400 "><a href="view_hosted_sites.jsp">view Hosted Sites</a></font><br><br><br>
	<a href="index.jsp"><font size="3" color="#7F8400 ">Logout</font><br><br><br></a>

	</div>

    <div id="content-wrap"> 

          <p> <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Make Payment for Domain Registration</font></em></strong> 
            <br/>
          <br/>
<fieldset>
  
<br><br>
<form action="payment_made.jsp" method="post">
<table>
    <tr>
	<td width="132"><font face="courier new" size="+1">Domain Name</td>
	<td width="265">&nbsp&nbsp&nbsp&nbsp
	  <input type="text" name="domain_name" value=<%=domain_name%> readonly /></td>
	<td width="226">&nbsp;</td>
</tr>
<tr>
	<td><font face="courier new" size="+1">Hosting Cost</td>
	<td>&nbsp&nbsp&nbsp&nbsp
	  <select name="web_plan">
	    <option>15000$</option>
	    <option>12000$</option>
	    <option>9000$</option>
	    </select></td>
	<td>&nbsp;</td>
</tr>

<tr>
	<td><font face="courier new" size="+1">Mode of Payment</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp
	  <select name="payment_type">
	    <option>DEBIT CARD</option>
	    <option>CREDIT CARD</option>
	    </select></td>
	<td>&nbsp;</td>
</tr>
<tr>
	<td><font face="courier new" size="+1">Card Type</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp
	  <select name="cvv">
	    <option>SBI</option>
	    <option>Master</option>
	    <option>VISA</option>
	    </select></td>
	<td>&nbsp;</td>
</tr>
<tr>
	<td><font face="courier new" size="+1">Card Number</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp
	  <input type="text" name="card_number" /></td>
	<td>&nbsp;</td>
</tr>
<tr>
	<td><font face="courier new" size="+1">Card Expiration(DD/MM/YY)</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp
	  <input type="text" name="card_exp" /></td>
	<td>&nbsp;</td>
</tr>


<tr>
	<td align="center">&nbsp;</td>
	<td>&nbsp&nbsp    
	  <input type="submit" value=" pay " />
	  <input type="reset" value="  Clear  " /></td>
	<td>&nbsp;</td>
</tr>

</table>
</form>




<br><br>
</fieldset>
            </p>
        </div>

		</div>
</div>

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
