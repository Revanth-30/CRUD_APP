
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.util.ArrayList,com.bean.Student"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Display Student</title>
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
</head>
<body>
<fieldset id="field1" >
<h1 align="center"><marquee behavior="scroll" direction="right">STUDENT OPERATION</marquee></h1>
</fieldset>
<fieldset id="field2">

<%
	
	response.setContentType("text/html");	
	Student sb =(Student)request.getAttribute("list");
%>

<br>

<table border="1" width="20%" align="center">
<tr bgcolor="white"><center><h2>Student Details</h2></center></tr>
	<tr  align="center">
		<td bgcolor="yellow" >Roll No</td>
		<td bgcolor="white"><%= sb.getRollno()%></td>
	</tr>
	<tr align="center">
		<td bgcolor="yellow" >NAME</td>
		<td bgcolor="white" ><%= sb.getName()%></td>
	</tr>
	<tr align="center">
		<td bgcolor="yellow" >Marks</td>
		<td bgcolor="white"><%= sb.getMarks()%></td>
	</tr>
	
</table>
</fieldset>
<% 
request.removeAttribute("list");
%>