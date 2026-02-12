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
    <body>
        <%
    //String domain_name=request.getParameter("Site");
            String domain_name = (String) session.getAttribute("site_nm");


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
                        <li>1</li>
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
       <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Create Site</font></em></strong> <br>
                               <br>
                                <strong><em><font color="#990000" size="+1" face="Verdana, Arial, Helvetica, sans-serif">Browse the File to Upload</font></em></strong> <br>
                                                    <br>

         <%
            String message = request.getParameter("msg");
           if (message != null) {
             out.println("<script>alert(" + message + ")</script>");
                                                                                                                               
     %>

              <font color='red' size='+1'><blink>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <%=message%> !</blink></font>
               <%
                                     }
                             %>    
                                                                                  <br>
                                                                        <form method="post" action="file_upload.jsp" enctype="multipart/form-data">

                                                                 <table>
                                                               <tr>
                                                         <td>Site Name</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
                                                             <td><input type="text" name="Site" value=<%=domain_name%> readonly></td>

                                                           </tr>

                                                <tr>
                                                         <td></td>
                                           </tr>
                                      <tr>
                                            <td>Browse File</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
                                       <td><input type="file" name="file">Browse HTML files only.!</td>

                                                           </tr>
                                                     <tr>
                                                         <td></td>
                                                          </tr>

                                             <tr>
                                         <td>&nbsp;</td><td>&nbsp&nbsp&nbsp&nbsp&nbsp</td>
                                          <td><input type="submit" value="  Submit   " />                                            <input type="reset" value="  Clear  "></td>

                   </tr>

                    </table>

               </form>


                       </div>

            </div>
                                                             </div>
                                                                 
                                                             </div>

      <div id="copyright" class="container">
   <div class="copyright">
          <p>Copyright © 2015 - <a href="http://www.micansinfotech.com" target="_blank">MICANS INFOTECH</a> </p>
    </center>   
    </div>
         </body>
     </html>
