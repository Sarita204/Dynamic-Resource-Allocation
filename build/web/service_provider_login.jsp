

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
<script type="text/javascript">

function valid()
{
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



}

</script>
<!--[if IE 6]>
<link href="default_ie6.css" rel="stylesheet" type="text/css" />
<![endif]-->
</head>
<body>
<div id="header" class="container">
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
      <!--<li><a href="index.jsp" >Back</a></li>-->
           <li><a href="index.jsp" >Back</a></li>
          </ul>
  </div>
<div id="page" class="container">
	<div id="primarycontainer"> 
      <div id="primarycontent"> 

<div id="main-wrap">
    <div id="sidebar"><img src="images/cloud_lock2.jpg" width="150" height="200"></p> </div>


 <div id="content-wrap">
        <!-- Primary content area start -->
		<p> <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif" style="text-decoration:underline">Business service provider
      Login</font></em></strong> <br/>
      <br/>
    </p>
        <div class="box"> 
          <form name="s" action="csp_log.jsp" method="get" onsubmit="return valid()">
            <table align="center" cellpadding="20" cellspacing="20" width="500">
              <tr> 
                <td><font face="Courier New" size="+1"><strong><img src="images/login1.png">&nbsp;&nbsp;Login ID</strong></font></td>
                <td>&nbsp;&nbsp;&nbsp;&nbsp; <input type="text" name="uid" class="b"></td>
              </tr>
              <tr> 
                <td><font face="Courier New" size="+1"><strong><img src="images/login.png">&nbsp;&nbsp;Password</strong></font></td>
                <td>&nbsp;&nbsp;&nbsp;&nbsp; <input type="password" name="pass" class="b"></td>
              </tr>
              <tr> 
                <td></td>
                <td><input type="submit" name="s" value="submit" class="b1" > 
                  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                  <input type="reset" name="r" value="clear" class="b1"></td>
              </tr>



<tr> 
                <td></td>
                <td>&nbsp;&nbsp;&nbsp;&nbsp; </td>
              </tr>



              <tr> 
                <td colspan="2" align="center"><font size="2"><b> 
                  <%
                                                       String message=request.getParameter("message");
                                                       if(message!=null && message.equalsIgnoreCase("fail"))
                                                       {
                                                               out.println("<font color='red'><blink>Your username and password is incorrect !</blink></font>");
                                                       }
                                               %>
                  </b></font></td>
              </tr>
            </table>
          </form>
        </div>
        <!-- Primary content area end -->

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
