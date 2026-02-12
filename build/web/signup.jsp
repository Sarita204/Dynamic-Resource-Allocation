<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%@ page import="java.text.ParseException.*"%>

<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import = "java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>	 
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
<script type="text/javascript">

function valid()
{
var aa=document.s.un.value;
if(aa=="")
{
alert("Enter Name");
document.s.un.focus();
return false;
}

var a=document.s.uid.value;
if(a=="")
{
alert("Enter User ID");
document.s.uid.focus();
return false;
}
var b=document.s.pass.value;
if(b=="")
{
alert("Enter Password");
document.s.pass.focus();
return false;
}


var k = document.s.mob.value;
if(k=="")
{
alert("Enter mobile number");
document.s.mob.focus();
return false;
}
if(isNaN(k))
{
alert("Enter mobile number in numbers");
document.s.mob.focus();
return false;
}
if(k.charAt(0)!=9)
{
alert("Enter the correct mobile no");
document.s.mob.focus();
return false;
}
if(k.length!=10)
{
alert("Enter 10 digits");
document.s.mob.focus();
return false;
}

var emailfilter=/^\w+[\+\.\w-]*@([\w-]+\.)*\w+[\w-]*\.([a-z]{2,4}|\d+)$/i;
var m=emailfilter.test(document.s.eid.value);
if(m==false)
{
alert("Please enter a valid Email Id");
document.s.eid.focus();
return false;
}

}

</script>
<link href="http://fonts.googleapis.com/css?family=Open+Sans:400,300,600,700|Archivo+Narrow:400,700" rel="stylesheet" type="text/css">
<link href="default.css" rel="stylesheet" type="text/css" media="all" />
<!--[if IE 6]>
<link href="default_ie6.css" rel="stylesheet" type="text/css" />
<![endif]-->
</head>
<body>
   <%
 java.util.Date now = new java.util.Date();
	 String DATE_FORMAT1 = "dd/MM/yyyy";
	 SimpleDateFormat sdf1 = new SimpleDateFormat(DATE_FORMAT1);
     String strDateNew1 = sdf1.format(now);
String u=null;int u2=0,u1=0;
try
{
Connection con=databasecon.getconnection();
PreparedStatement ps=con.prepareStatement("select * from user");
ResultSet rs=ps.executeQuery();
while(rs.next())
{
u=rs.getString("uid");
}
if(u==null)
{
 u2=u1+1;
}
else
{
u1=Integer.parseInt(u);
u2=u1+1;
}
String u3=Integer.toString(u2);
session.setAttribute("u3",u3);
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
      <!-- <li><a href="index.jsp" >Home</a></li>
      <li><a href="user_log.jsp">User</a></li>-->
      <li><a href="signup.jsp" >Sign up</a></li>
      <li><a href="user_log.jsp">Back</a></li>
      <!-- <li><a href="index.jsp">Admin</a></li>
      <li><a href="#">Contact</a></li>-->
    </ul>
  </div>
<div id="page" class="container">
	<div id="content">
		<div id="onecolumn">
			<p> <strong><em><font color="#990000" size="+1" face="Cambria, 'Hoefler Text', 'Liberation Serif', Times, 'Times New Roman', serif;" >Cloud User 
      Register</font></em></strong> <br/>
			
			
		</div>
		
        <fieldset style="border: 5px #990000 solid;">
            <legend><strong><h1 style="color:blue" face="Cambria" >Registration</h1></strong></legend>	
		
        <div class="box"> 
          <form name="s" action="signup1.jsp" method="get" onsubmit="return valid()">
            <table width="900" height="300">
                <center>
              <tr> 
                <td colspan="2" align="center"><font size="2"><b> 
                  <%
                                                       String message=request.getParameter("message");
                                                       if(message!=null && message.equalsIgnoreCase("success"))
                                                       {
                                                               out.println("<font color='red'><blink>Registered Successfully !</blink></font>");
                                                       }
                                               %>
                  </b></font></td>
              </tr>
              <tr> 
                <td width="136"><font face="courier new" size="+1"><strong>ID</strong></font></td>
                <td width="163"><strong><font face="Cambria" size="+1" color="#993300"><%=u3%></font></strong></td>
                <td width="585"></td>
              </tr>
              <tr> 
                <td><font face="courier new" size="+1"><strong>Name</strong></font></td>
                <td> <input type="text" name="un" class="b"></td>
              </tr>
              <tr> 
                <td><font face="courier new" size="+1"><strong>User ID</strong></font></td>
                <td><input type="text" name="uid" class="b"/></td>
              </tr>
              <tr> 
                <td><font face="Cambria" size="+1"><strong>Password</strong></font></td>
                <td> <input type="password" name="pass" class="b"></td>
              </tr>
              <tr> 
                <td><font face="courier new" size="+1"><strong>Mobile</strong></font></td>
                <td><input type="text" name="mob" class="b"></td>
              </tr>
              <tr> 
                <td><font face="courier new" size="+1"><strong>Email ID</strong></font></td>
                <td> <input type="text" name="eid" class="b"></td>
              </tr>
              <tr> 
                <td><font face="courier new" size="+1"><strong>Date</strong></font></td>
                <td><input type="text" name="date" class="b" value="<%=strDateNew1%>"></td>
              </tr>
              <tr> 
                <td></td>
                <td><input type="submit" name="s" value="submit" class="b1" > 
                  
                  <input type="reset" name="r" value="clear" class="b1"></td>
              </tr>
                </center>
            </table>
          </form>
        </div>

<%
}
catch(Exception e1)
{
out.println(e1.getMessage());
}
%>
      </div>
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
