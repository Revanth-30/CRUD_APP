<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>index page</title>
<style type="text/css">
#field1
{
	background-color: #555;
}
#field2
{
	background-color: rgb(186, 226, 43);
}
</style>
<style>
	table { border-collapse: collapse; border-spacing: 0; font-family: Futura, Arial, sans-serif; }
caption { font-size: larger; margin: 1em auto; }
th, td { padding: .75em; border: 1px solid #777; }
th { background: linear-gradient(#ccc,##777); color: #fff; }
tr:nth-child(odd) { background: #ccc; }
</style>
</head>
<body>
<fieldset id="field1" style="">
<h1 align="center"><marquee behavior="alternate" direction="right">STUDENT CRUD  OPERATION EXAMPLE </marquee></h1>
</fieldset>
<fieldset id="field2">
<h2 align="center">Select Option</h2>
<table align="center">
<tr><td >1.</td><td ><a href="jsp/insert.jsp">INSERT STUDENT </a></td></tr>
<tr><td >2.</td><td ><a href="jsp/displayone.jsp">DISPLAY SINGLE STUDENT</a></td></tr>
<tr><td >3.</td><td><a href="jsp/displayall.jsp">DISPLAY ALL STUDENT </a></td></tr>
<tr><td >4.</td><td ><a href="jsp/delete.jsp">DELETE STUDENT </a></td></tr>
<tr><td >5.</td><td><a href="jsp/update.jsp">UPDATE STUDENT </a></td></tr>
</table>
</fieldset>
</body>
</html>