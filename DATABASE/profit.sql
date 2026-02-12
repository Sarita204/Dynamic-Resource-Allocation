# HeidiSQL Dump 
#
# --------------------------------------------------------
# Host:                 127.0.0.1
# Database:             profit
# Server version:       5.0.24a-community-nt
# Server OS:            Win32
# Target-Compatibility: Standard ANSI SQL
# HeidiSQL version:     3.2 Revision: 1129
# --------------------------------------------------------

/*!40100 SET CHARACTER SET latin1;*/
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ANSI';*/
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;*/


#
# Database structure for database 'profit'
#

CREATE DATABASE /*!32312 IF NOT EXISTS*/ "profit" /*!40100 DEFAULT CHARACTER SET latin1 */;

USE "profit";


#
# Table structure for table 'domain'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "domain" (
  "domain_name" varchar(50) default NULL,
  "customer_mail" varchar(50) default NULL,
  "rent" varchar(225) default NULL,
  "sla_plan" varchar(50) default NULL,
  "memory" varchar(50) default NULL,
  "company_name" varchar(50) default NULL,
  "address" varchar(50) default NULL,
  "city" varchar(50) default NULL,
  "country" varchar(50) default NULL,
  "phone" varchar(50) default NULL,
  "web_hosting_plan" varchar(50) default NULL,
  "payment_type" varchar(50) default NULL,
  "card_no" varchar(50) default NULL,
  "card_exp" varchar(50) default NULL,
  "cvv" varchar(50) default NULL,
  "Status" varchar(50) default NULL,
  "reg_date" varchar(50) default NULL,
  "used" varchar(50) default NULL,
  "CONTROL" varchar(50) default NULL
) /*!40100 DEFAULT CHARSET=latin1*/;



#
# Dumping data for table 'domain'
#

LOCK TABLES "domain" WRITE;
/*!40000 ALTER TABLE "domain" DISABLE KEYS;*/
REPLACE INTO "domain" ("domain_name", "customer_mail", "rent", "sla_plan", "memory", "company_name", "address", "city", "country", "phone", "web_hosting_plan", "payment_type", "card_no", "card_exp", "cvv", "Status", "reg_date", "used", "CONTROL") VALUES
	('www.aa.com','aa@gmail.com','Short Term','1 year','100','aa','Pondy','Chennai','India','9443511725','9000$','CREDIT CARD','90876','10/08/2018','Master','ServerA','28/08/2015','2.8408203125','SITE ACTIVATED');
REPLACE INTO "domain" ("domain_name", "customer_mail", "rent", "sla_plan", "memory", "company_name", "address", "city", "country", "phone", "web_hosting_plan", "payment_type", "card_no", "card_exp", "cvv", "Status", "reg_date", "used", "CONTROL") VALUES
	('www.sugu.com','sugu@gmail.com','Short Term','3 months','100','suganthi','Vanur','TamilNadu','India','9443511725','12000$','CREDIT CARD','90876','10/08/2018','Master','ServerB','28/08/2015','4.107421875','SITE ACTIVATED');
REPLACE INTO "domain" ("domain_name", "customer_mail", "rent", "sla_plan", "memory", "company_name", "address", "city", "country", "phone", "web_hosting_plan", "payment_type", "card_no", "card_exp", "cvv", "Status", "reg_date", "used", "CONTROL") VALUES
	('www.anju.com','anju@gmail.com','Short Term','6 months','500','ANJU','Pondy','Chennai','India','9443511725','15000$','DEBIT CARD','90876','10/08/2018','Master','ServerA','31/08/2015','4.107421875','SITE ACTIVATED');
REPLACE INTO "domain" ("domain_name", "customer_mail", "rent", "sla_plan", "memory", "company_name", "address", "city", "country", "phone", "web_hosting_plan", "payment_type", "card_no", "card_exp", "cvv", "Status", "reg_date", "used", "CONTROL") VALUES
	('www.girija.com','giri@gmail.com','Short Term','1 year','300','Girija','Cuddalore','TamilNadu','India','9443511725','9000$','CREDIT CARD','90876','25/08/2019','VISA','ServerB','07/09/2015','4.9677734375','SITE ACTIVATED');
REPLACE INTO "domain" ("domain_name", "customer_mail", "rent", "sla_plan", "memory", "company_name", "address", "city", "country", "phone", "web_hosting_plan", "payment_type", "card_no", "card_exp", "cvv", "Status", "reg_date", "used", "CONTROL") VALUES
	('www.micansinfotech.com','micansinfotech@gmail.com','Short Term','1 year','100','MicansInfotech','Pondy','Chennai','India','9003628940','9000$','CREDIT CARD','90876','25/08/2019','VISA','ServerB','07/09/2015','3.7138671875','SITE ACTIVATED');
/*!40000 ALTER TABLE "domain" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'server'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "server" (
  "server_name" varchar(50) default NULL,
  "total_memory" int(50) default NULL,
  "used" int(10) default NULL
) /*!40100 DEFAULT CHARSET=latin1*/;



#
# Dumping data for table 'server'
#

LOCK TABLES "server" WRITE;
/*!40000 ALTER TABLE "server" DISABLE KEYS;*/
REPLACE INTO "server" ("server_name", "total_memory", "used") VALUES
	('ServerA',500,900);
REPLACE INTO "server" ("server_name", "total_memory", "used") VALUES
	('ServerB',500,800);
REPLACE INTO "server" ("server_name", "total_memory", "used") VALUES
	('ServerC',500,300);
/*!40000 ALTER TABLE "server" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'site'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "site" (
  "sitename" varchar(50) default NULL,
  "file" varchar(50) default NULL,
  "email" varchar(50) default NULL,
  "username" varchar(50) default NULL,
  "status" varchar(50) default NULL,
  "id" varchar(50) default NULL,
  "DOMAINKEY" varchar(50) default NULL
) /*!40100 DEFAULT CHARSET=latin1*/;



#
# Dumping data for table 'site'
#

LOCK TABLES "site" WRITE;
/*!40000 ALTER TABLE "site" DISABLE KEYS;*/
REPLACE INTO "site" ("sitename", "file", "email", "username", "status", "id", "DOMAINKEY") VALUES
	('www.aa.com','sample.html','aa@gmail.com','micans','ServerA','1','DK58446');
REPLACE INTO "site" ("sitename", "file", "email", "username", "status", "id", "DOMAINKEY") VALUES
	('www.sugu.com','sample.html','sugu@gmail.com','sugu','ServerB','2','DK56889');
REPLACE INTO "site" ("sitename", "file", "email", "username", "status", "id", "DOMAINKEY") VALUES
	('www.anju.com','sample12.html','anju@gmail.com','anju','ServerA','3','DK54543');
REPLACE INTO "site" ("sitename", "file", "email", "username", "status", "id", "DOMAINKEY") VALUES
	('www.girija.com','index.html','giri@gmail.com','girija','ServerB','4','DK93811');
REPLACE INTO "site" ("sitename", "file", "email", "username", "status", "id", "DOMAINKEY") VALUES
	('www.micansinfotech.com','index.html','micansinfotech@gmail.com','micans','ServerB','5','DK77932');
/*!40000 ALTER TABLE "site" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'user'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "user" (
  "uid" varchar(225) NOT NULL,
  "name" varchar(255) NOT NULL,
  "userid" varchar(255) NOT NULL,
  "pass" varchar(255) NOT NULL,
  "mobile" varchar(255) NOT NULL,
  "email" varchar(255) NOT NULL,
  "date" varchar(255) NOT NULL
) /*!40100 DEFAULT CHARSET=latin1*/;



#
# Dumping data for table 'user'
#

LOCK TABLES "user" WRITE;
/*!40000 ALTER TABLE "user" DISABLE KEYS;*/
REPLACE INTO "user" ("uid", "name", "userid", "pass", "mobile", "email", "date") VALUES
	('1','aaa','111','111','9003628940','aa@gmail.com','28/08/2015');
REPLACE INTO "user" ("uid", "name", "userid", "pass", "mobile", "email", "date") VALUES
	('2','sugu','111','111','9003628940','sugu@gmail.com','28/08/2015');
REPLACE INTO "user" ("uid", "name", "userid", "pass", "mobile", "email", "date") VALUES
	('3','anju','anju','anju','9003628940','anju@gmail.com','31/08/2015');
REPLACE INTO "user" ("uid", "name", "userid", "pass", "mobile", "email", "date") VALUES
	('4','girija','girija','girija','9686074311','giri@gmail.com','07/09/2015');
REPLACE INTO "user" ("uid", "name", "userid", "pass", "mobile", "email", "date") VALUES
	('5','micans','111','111','9003628940','micansinfotech@gmail.com','07/09/2015');
/*!40000 ALTER TABLE "user" ENABLE KEYS;*/
UNLOCK TABLES;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE;*/
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;*/
