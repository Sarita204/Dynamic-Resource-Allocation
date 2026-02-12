<%@ page  import="java.sql.*" import="databaseconnection.*,java.util.*,java.awt.*,java.io.*"%>

<%
try{
System.out.println("in");
String site_name=request.getParameter("Site_Name");
Vector v=new Vector();
int i=0;
StringTokenizer st = new StringTokenizer(site_name,".");
while(st.hasMoreElements()) 
	{

			v.add(st.nextElement());
			
		}
String o=v.get(1).toString();
String filename=o+".html";
String status=null;
String fnm=null;
String email=(String)session.getAttribute("email");

try
{
    System.out.println("in try");
    System.out.println(email);
    System.out.println(filename);
Connection con = databasecon.getconnection();
Statement st1 = con.createStatement();
String sss = "select status,file from site where email='"+email+"' and sitename='"+site_name+"' ";
ResultSet rs=st1.executeQuery(sss);
if(rs.next())
{
	status=rs.getString(1);
        fnm=rs.getString(2);
        System.out.println(status);
	}
}
catch(Exception e)
	{
System.out.println(e);
}
File path = new File("D://PROJECTS-2015-2016//profit_netbeans//source_code//profit_net//web//uploads");
String htmlFilePath=path + "/" +fnm;

//String htmlFilePath="D://Suganthi Completed Project/COMPLETED/A Profit Maximization Scheme/SOURCE CODE FINAL/profitmax/web/uploads/"+fnm;
//String htmlFilePath=path + "/" +fnm;
//String htmlFilePath="D://"+fnm;
//String htmlFilePath="D://ssss.html";
//String htmlFilePath = "webapps/Dynamic resource allocation/index.jsp"; // path to your new file
File htmlFile = new File(htmlFilePath);
System.out.println(htmlFilePath);

if(htmlFile.exists())
//if((!status.equals("Proccessing")))
	{
// open the default web browser for the HTML page
//Desktop.getDesktop().browse(htmlFile.toURI());
// if a web browser is the default HTML handler, this might work too
Desktop.getDesktop().open(htmlFile);
	}
	else
	{
%>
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
		  Dynamic Resource Allocation using Virtual<br>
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
      <li><a href="user_home.jsp">Home</a></li>
     
    </ul>
    <br />
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <font color="#FFFFFF"><strong><em>Welcome Cloud User:</em></strong></font>&nbsp;&nbsp;&nbsp;&nbsp;<font color="#99FFFF" size="+2" face="Courier New"><strong><em><%=name%></em></strong></font> 
  </div>
<div id="menu"> 
    <!-- HINT: Set the class of any menu link below to "active" to make it appear active -->
    <ul>
      <li><a href="isp_home.jsp" class="active">Home</a></li>
      <li><a href="user_log.jsp" >Cloud User Login</a></li>
      <li><a href="bsp_login.jsp">Business service provider</a></li>
      <li><a href="isp_login.jsp">Infrastructure service provider</a></li>
     
    </ul>
  </div>
<div id="page" class="container">
	

<div id="main-wrap">
    <div id="sidebar"> 
	<font size="3" color="#7F8400 "><a href="user_domain_reg.jsp">Register Domain</a></font><br><br><br>
	<font size="3" color="#7F8400 "><a href="vie_profile.jsp">User Details</a></font><br><br><br>
	<font size="3" color="#7F8400 "><a href="view_domain_details.jsp">View Domain Details</a></font><br><br><br>
	<font size="3" color="#7F8400 "><a href="view_site_status.jsp">Site Status</a></font><br><br><br>
	<font size="3" color="#7F8400 "><a href="view_hosted_sites.jsp">view Hosted Sites</a></font><br><br><br>
        <font size="3" color="#7F8400 "><a href="user_upgrade_site.jsp">Upgrade Site</a></font><br><br><br>
	<a href="index.jsp"><font size="3" color="#7F8400 ">Logout</font><br><br><br></a>

	</div>

    <div id="content-wrap"> 
 <br>
<br>
<img src="./images/images.jpg">
    <br>
	<br>
	<strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Site Not Yet Hosted By Admin!</font></em></strong>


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


      <!-- Primary content area end -->
    </div>
    <!-- Secondary content: Stuff that goes in the secondary content column (by default, the narrower right column) -->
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
