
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
	ArrayList<Student> al =(ArrayList<Student>)request.getAttribute("list");
%>

<br>

<table border="1" width="50%" align="center">
<tr><center><h2>Student Details</h2></center></tr>
	<tr bgcolor="yellow">
		<th>S NO</th>
		<th>Roll No</th>
		<th>Names</th>
		<th>Marks</th>
	</tr>
	<%
	
	for(int i = 0; i < al.size(); i++)
	{
		Student sb=(Student)al.get(i);
	%>
		<tr bgcolor="white" align="center">
			<td><%= (i+1) %></td>
			<td><%= sb.getRollno()%></td>
			<td><%= sb.getName()%></td>
			<td><%= sb.getMarks()%></td>
		</tr>
	<%
		}
	%>
</table>
</fieldset>
<% 
request.removeAttribute("list");
%>