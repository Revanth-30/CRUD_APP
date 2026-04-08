<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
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
<script type="text/javascript">
function validateform()
{
	var x=document.getElementsByName("rollno").value;
	if(x.length==0||x==null||!isNaN(x))
	{
		alert("Enter Rollno");
		 return false;
	}
	return true;
	
}
</script>
</head>
<body>
<!--  <h1 align="right"><a href="index.jsp">Home</a></h1> -->


<fieldset id="field1" >
<h1 align="center"><marquee behavior="scroll" direction="right">STUDENT OPERATION </marquee></h1>
</fieldset>
<fieldset id="field2">


<form name="f1" action="/CRUD_APP/student" onsubmit="return validateform()" method="post">
<table border="1" align="center" height="5">
<tr><h3 align="center">DELETE STUDENT</h3></tr>
<tr>
	<td bgcolor="yellow">ENTER ROLL NO OF STUDENT </td>
	<td> <input type="text" name="rollno"></td>
	<td><input type="submit" value="DELETE"></td>
	<td><a href="/CRUD_APP">BACK </a></td>
</tr>
</table>
<input type="hidden" name="option" value="4">
</form>
</fieldset>
<a></a>
</body>
</html>