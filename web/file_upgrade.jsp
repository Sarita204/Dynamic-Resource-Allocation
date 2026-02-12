<%@ page  import="java.sql.*" import="databaseconnection.*"%>
<%@ page import="java.io.*,java.util.*, javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="org.apache.commons.fileupload.*" %>
<%@ page import="org.apache.commons.fileupload.disk.*" %>
<%@ page import="org.apache.commons.fileupload.servlet.*" %>
<%@ page import="org.apache.commons.io.output.*" %>
<%
String memory=null,used=null,free=null,upload_kbs=null,status1=null;
double kilobytes=0, size=0, rem=0;
int free1=0,oo2=0;
double kb=0;
boolean isMultipart = ServletFileUpload.isMultipartContent(request); 
Connection conn = databasecon.getconnection();
Statement stt = conn.createStatement();
String email=(String)session.getAttribute("email");
String domain_key=request.getParameter("domain_key");
String site=(String)session.getAttribute("site_upg");


Connection con2 = databasecon.getconnection();
Statement st2 = con2.createStatement();


String sss2 = "update domain set used='0 kb' where customer_mail='"+email+"' and domain_name='"+site+"'";
int rs2=st2.executeUpdate(sss2);
if(rs2>0)
     System.out.println("ready to update domain"); 



String ssss = "select Status from domain where customer_mail='"+email+"' ";
ResultSet rss=stt.executeQuery(ssss);
if(rss.next())
{
	status1=rss.getString(1);
}


if (!status1.equals("Proccessing"))
	{ 
	// Create a factory for disk-based file items
	FileItemFactory factory = new DiskFileItemFactory();
	// Create a new file upload handler 
	ServletFileUpload upload = new ServletFileUpload(factory); 
		try { 
			// Parse the request
			List items = upload.parseRequest(request);
			Iterator iterator = items.iterator();
			while (iterator.hasNext()) 
				{ 
				FileItem item = (FileItem) iterator.next(); 
				if (!item.isFormField())
					{ 
					String fileName = item.getName();	
					String root = getServletContext().getRealPath("/"); 
					 //File path = new File("D://PROJECTS-2015-2016//profit_netbeans//source_code//profit_net//web//uploads");
                                        File path = new File("D://PROJECTS-2015-2016//profit_netbeans//source_code//profit_net//web//uploads");
					                    				//File path=new File(D://LAVANYA_PRO//profit_netbeans//source_code//profit_net//web//uploads)
                                        if (!path.exists()) 
						{
						boolean status = path.mkdirs();
						} 
						File uploadedFile = new File(path + "/" + fileName); 
                                                System.out.println("root:"+root);
						System.out.println("fileName:"+fileName);
                                                 item.write(uploadedFile);
                                                 //File file =new File("D:\\ssss.html");

              
			double bytes = uploadedFile.length();
			size = (bytes / 1024);
			double megabytes = (kilobytes / 1024);
			 
			System.out.println("bytes : " + bytes);
			System.out.println("kilobytes : " + size);
			
		//}else{
		//	 System.out.println("File does not exists!");
		//}

//Calculating length of the file
//double bytes=uploadedFile.length();
//		 kb=bytes/1024;
//		  upload_kbs=Double.toString(kb);
                                                
                                              
try
{
Connection con = databasecon.getconnection();
Statement st = con.createStatement();
String sss = "select memory,used,Status from domain where customer_mail='"+email+"' ";
ResultSet rs=st.executeQuery(sss);
if(rs.next())
{
	memory=rs.getString(1);
	used=rs.getString(2);
}
free1=Integer.parseInt(memory);
/*
Vector v1=new Vector();
StringTokenizer str= new StringTokenizer(memory);
while(str.hasMoreElements()) 
	{

			v1.add(str.nextElement());
			
		}
String o1=v1.get(0).toString();
int oo1=Integer.parseInt(o1);

Vector v2=new Vector();
StringTokenizer st2= new StringTokenizer(used);
while(st2.hasMoreElements()) 
	{

			v2.add(st2.nextElement());
			
		}
String o2=v2.get(0).toString();
oo2=Integer.parseInt(o2);


free1=oo1-oo2;
free=Integer.toString(free1);





*/

}
catch(Exception e)
	{
System.out.println("eeeeeeeeee"+e);
}
///end of the calculating length


double d = (double) free1; 
System.out.println("memory  "+d);
System.out.println("size  "+size);

						if(d>size)
						{

						System.out.println(uploadedFile.getAbsolutePath());
						item.write(uploadedFile);
                                                rem=d-size;
                                                System.out.println("rem  "+rem);

						}
						else
						{

response.sendRedirect("user_upgrade_site.jsp?msg=There is no free memory!");

						}

///////////////////////////////////////////////////////////////////////////

String name=(String)session.getAttribute("name");
String site_name=(String)session.getAttribute("site_nm");
String status=null,uid=null;
try
{
Connection con = databasecon.getconnection();
Statement st = con.createStatement();
String sss = "select d.Status,u.uid from domain d,user u where d.customer_mail= u.email && d.customer_mail='"+email+"' ";
ResultSet rs=st.executeQuery(sss);
if(rs.next())
{
	status=rs.getString(1);
    uid=rs.getString(2);
	
}

String sss1 = "update site set file='"+fileName+"' where sitename='"+site+"' and email='"+email+"'";
int rs1=st.executeUpdate(sss1);
if(rs1<=0)
     System.out.println("update site");  

Double kk=oo2+kb;
 String kkk=Double.toString(kk);
String sss11 = "update domain set used='"+size+"',CONTROL='SITE ACTIVATED' where customer_mail='"+email+"'"; 
int rs11=st.executeUpdate(sss11);
if(rs11<=0)
     System.out.println("update domain"); 
}

catch(Exception e)
	{
	System.out.println("upd  :"+e);
	}

////////////////////////////////////////////////////////
						response.sendRedirect("user_upgrade_site.jsp?msg=Domain Successfully Uploaded");
						}
						} 
						} 
						catch (FileUploadException e)
							{ 
							System.out.println("ERR 1 "+e);
							}
							catch (Exception e) 
								{    
								System.out.println("ERR 2 "+e);
								}
	}
								else{

									response.sendRedirect("user_upgrade_site.jsp?msg=Admin_not_allocated_the _memory");
								
}

%>