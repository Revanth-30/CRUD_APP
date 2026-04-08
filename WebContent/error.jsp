<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ page isErrorPage="true" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Display One Student</title>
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
<!--  <h1 align="right"><a href="index.jsp">Home</a></h1> -->


<fieldset id="field1" >
<a href="/CRUD_APP" class="btn btn-info btn-lg">
          <span class="glyphicon glyphicon-log-out"></span> Home
<h1 align="center"><marquee behavior="scroll" direction="right">STUDENT OPERATION </marquee></h1>
</fieldset>
<fieldset id="field2">



<table border="1" align="center" width="50%">
<tr><h2 align="center">ERROR PAGE</h2></tr>
<tr><td bgcolor="yellow" align="center"><h3>Opps Some Error Occured!!!!!</h3> </td></tr>
</table>
<input type="hidden" name="option" value="4">

</fieldset>
<a></a>
</body>
</html>