<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%

String domain=request.getParameter("domain");
String extension=request.getParameter("extension");
String s1=domain+extension;
String domain_name="www."+s1;
try
{
Connection con= databasecon.getconnection();
Statement st= con.createStatement();

String sss= "select * from domain where domain_name='"+domain_name+"'";

ResultSet rs1=st.executeQuery(sss);
if(rs1.next())
{
    //out.println("<font color='red' size='+1'><blink>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Inserted Successfully !</blink></font>");
	//response.sendRedirect("user_home.jsp?msg=Sorry,The site is alredy taken");
    response.sendRedirect("user_home.jsp?msg=Sorry,The site is alredy taken");
}
else
	{%>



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
    <%
String name=(String)session.getAttribute("name");
%>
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
      <li><a href="index.jsp">Home</a></li>
      
  </div>

<div id="page" class="container">
	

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

          <p> <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">PLAN Registration</font></em></strong> 
            <br/>
          <br/>

                                <%
                                String message=request.getParameter("msg");
                                                       if(message!=null && message.equalsIgnoreCase("Success"))
                                                       {
                                                             out.println("<script>alert('Successfully Registerd Your Domain..!')</script>");
                                                              // out.println("<font color='red'><blink>Your username and password is incorrect !</blink></font>");
                                                       }
   else
        if(message!=null && message.equalsIgnoreCase("error"))
       {
                out.println("<script>alert('ERROR ..!')</script>");
            }     
                                
                                
                                                     
                                               %>    
<fieldset>
 
<br><br>
<form action="payment.jsp" method="post">
<table>
<tr>
	<td><font face="courier new" size="+1">Mail ID</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="text" value="<%=session.getAttribute("email")%>" name="customer" readonly></td>
</tr>
<tr>
	<td><font face="courier new" size="+1">Domain Name</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="text" name="domain_name" value=<%=domain_name%> readonly></td>
</tr>
<tr>
	<td><font face="courier new" size="+1">SLA Plan</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><select name="sla_plan">
	<option>3 months</option>
	<option>6 months</option>
         <option>1 year</option>
</select>
</td>
</tr>

<tr>
	<td><font face="courier new" size="+1">Renting Scheme</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><select name="rent">
	<option>Short Term </option>
	<option>Long Term </option>

</select>
</td>
</tr>

<tr>
	<td><font face="courier new" size="+1">Space (in Kb)</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><select name="memory">
	<option>100</option>
	<option>500</option>
<option>300</option>
</select>
</td>
</tr>
<tr>
	<td><font face="courier new" size="+1">Organization Name</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="text" name="company_name"></td>
</tr>
<tr>
	<td><font face="courier new" size="+1">Address</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="text" name="addr"></td>
</tr>

<tr>
	<td><font face="courier new" size="+1">City</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="text" name="city"></td>
</tr>

<tr>
	<td><font face="courier new" size="+1">Country</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="text" name="country"></td>
</tr>
<tr>
	<td><font face="courier new" size="+1">Contact No</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="text" name="phone"></td>
</tr>
<tr>
	<td align="center">&nbsp;</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="submit" value=" Continue " />	  <input type="reset" value="  Clear  "></td>
</tr>

</table>

</form>




<br><br>
</fieldset>
            </p>
        </div>
		</div>
</div>



    <%
}
}
catch(Exception e)
{
System.out.println(e);
}

%>
    </div>
  </div>
</div>

<div id="copyright" class="container">
    <div class="copyright">
    <center>
		<p>Copyright � 2015 - <a href="http://www.micansinfotech.com" target="_blank">MICANS INFOTECH</a> </p>
      </center>
</div>
</div>
</body>
</html>
