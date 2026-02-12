<%@ page  import="java.sql.*" import="databaseconnection.*"%>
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
      <li><a href="user_home.jsp">Home</a></li>

     
    </ul>
      </div>
<div id="page" class="container">
	
    <div id="sidebar"> 
	<font size="3" color="#990000 "><a href="user_domain_reg.jsp">Register Domain</a></font><br><br><br>
	<font size="3" color="#990000 "><a href="vie_profile.jsp">User Details</a></font><br><br><br>
	<font size="3" color="#990000 "><a href="view_domain_details.jsp">View Domain Details</a></font><br><br><br>
	<font size="3" color="#990000 "><a href="view_site_status.jsp">Site Status</a></font><br><br><br>
	<font size="3" color="#990000 "><a href="view_hosted_sites.jsp">view Hosted Sites</a></font><br><br><br>
                    <font size="3" color="#990000 "><a href="user_upgrade_site.jsp">Upgrade Site</a></font><br><br><br>
	<a href="index.jsp"><font size="3" color="#990000 ">Logout</font><br><br><br></a>

	</div>
 
           
       <%
String opt=null,emailid=null,key=null,site=null;
String email=(String)session.getAttribute("email");
try
{
Connection con = databasecon.getconnection();
Statement st = con.createStatement();
String sss = "select * from domain where customer_mail='"+email+"' and CONTROL='KEY SEND'";
ResultSet rs=st.executeQuery(sss);
if(rs.next())
        

                                                       {
                                                            site=rs.getString("domain_name");
                                                             out.println("<script>alert('Got A Message From BSP..!')</script>");
                                                              // out.println("<font color='red'><blink>Your username and password is incorrect !</blink></font>");
                                                             %>
                                                             
   <div id="content-wrap"> 

          <p> <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Domain Key</font></em></strong> 
            <br/>
          <br/>
<fieldset>
  <legend>DOMAINKEY From BSP:</legend>
<br><br><br>

<div id="webform">
<fieldset bgcolor="#990000">
<br><br><br>
 <form> 
       <%
     Connection con1 = databasecon.getconnection();
Statement st1 = con1.createStatement();
String sss1 = "select * from site where sitename='"+site+"'";
ResultSet rs1=st1.executeQuery(sss1);
     %>
 <table border=1>
	  <tr>
	  <th>Customer Mail ID</th>
          <th>DOMAINKEY</th>

          <th>Option</th>
	  </tr>
	  
<%

while(rs1.next())
{

	
	site=rs1.getString("sitename");
        key=rs1.getString("DOMAINKEY");
	
	
            opt="Create Site";

     
        
%><tr>
	  <td><%=site%></td>
	  <td><%=key%></td>
	 
          <td><a href="create_site.jsp?site=<%=site%>"><strong><em><font color="#0ff" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Create Site</font></em></strong></a></td>
          
	  </tr>
	  <%

}
%>
</table>


<%


%>
<br><br>
<br><br><br><br>
                </form>
</fieldset>
</div>




<br><br><br>
</fieldset>
            </p>
        </div>
                                                             
                                                             
                                                             <%
                                                       }

   else

       {
                                                            
                                               %>   
    

    <div id="content-wrap"> 

          <p> <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Domain Key</font></em></strong> 
            <br/>
          <br/>
<fieldset>
  <legend>WELCOME USER</legend>
<br><br><br>

<div id="webform">
<fieldset bgcolor="#669900">
<br><br><br>
 <form> 

<img src="images/wel.jpg" width="500" height="150" > <br><br><br>
 </form>
</fieldset>
</div>




<br><br><br>
</fieldset>
            </p>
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
        </div>
</div>

      <!-- Primary content area end -->

<div id="copyright" class="container">
    <div class="copyright">
    <center>
		<p>Copyright � 2015 - <a href="http://www.micansinfotech.com" target="_blank">MICANS INFOTECH</a> </p>
      </center>
</div>
</body>
</html>