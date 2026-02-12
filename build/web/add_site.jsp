<%@ page  import="java.sql.*" import="databaseconnection.*,databaseconnection1.*,databaseconnection2.*,databaseconnection3.*"%>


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
      <li><a href="isp_home.jsp">Home</a></li>
      <li><a href="isp_cloudsites.jsp">Cloud Sites</a></li>
      <li><a href="server_status.jsp">Server Status</a></li>
      <li><a href="isp_allocatemem.jsp">Allocate Memory</a></li>
      <li><a href="index.jsp">Logout</a></li>
     
    </ul>
    
  </div>
<div id="page" class="container">
	<div id="content-wrap">
            <center>
        <p> <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">SERVER STATUS</font></em></strong> 
            <br/>
          <br/>
            </p>
        <%
String server_name=null;
int total=0,used=0;
try
{
Connection con = databasecon.getconnection();
Statement st = con.createStatement();
String sss = "select * from server";
ResultSet rs=st.executeQuery(sss);
%>
 <table border=1>
	  <tr>
	  <th>ServerName</th>
	  <th>TotalMemory</th>
	  <th>ResourceUsed</th>
	  	  </tr>
	  
<%

while(rs.next())
{

	server_name=rs.getString(1);
	total=rs.getInt(2);
	used=rs.getInt(3);
	
%><tr>
	  <td><%=server_name%></td>
	  <td><%=total%></td>
	  <td><%=used%></td>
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
    </br>
</br>
          <p> <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Add A Site To Host</font></em></strong> 
            <br/>
          <br/>
            </p>
<%
String site=request.getParameter("site");
String memory=request.getParameter("memory");
System.out.println(memory);

%>
 
<form action="server.jsp" method="post">
<table>
<tr>
	<td>Site Name</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="text" name="site" value=<%=site%> readonly></td>
</tr>
<tr>
	<td>Memory</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="text" name="memory" value=<%=memory%> readonly></td>
</tr>
<tr>
	<td>Server Name</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><select name="server">
	<option>ServerA</option>
	<option>ServerB</option>
	<option>ServerC</option>
</select>
</td>
<tr>
	<td align="center"><input type="submit" value=" add "></td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
	<td><input type="reset" value="  Clear  "></td>
</tr>


</table>

</form></center>

      </div>
		</div>
</div>


    
<div id="copyright" class="container">
    <div class="copyright">
    <center>
		<p>Copyright � 2015 - <a href="http://www.micansinfotech.com" target="_blank">MICANS INFOTECH</a> </p>
      </center>
</div>
</body>
</html>
