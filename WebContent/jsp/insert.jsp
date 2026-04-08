<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ page errorPage="error.jsp" %>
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
function validate()
{
	alert("Inside validate--");
	var x=document.getElementById("rollno1").value;
	var y=document.getElementById("name1").value;
	var z=document.getElementById("marks1").value;
	alert("x=="+x)
	alert("y=="+y)
	alert("z=="+z)
	if(x.length==0 || isNaN(x)) 
	{
		alert("Enter Rollno");
		 return false;
	}
	if(y.length==0||y==null)
	{
		alert("Enter Name");
		 return false;
	}
	if(z.length==0 || z==null || isNaN(z))
	{
		alert("Enter Marks");
		 return false;
	}
	alert("All Data Validated");
	return true;
}
</script>
</head>
<body>

<fieldset id="field1" >
<a href="/CRUD_APP" class="btn btn-info btn-lg">
          <span class="glyphicon glyphicon-log-out"></span> Home
</a>
<h1 align="center"><marquee behavior="scroll" direction="right">STUDENT OPERATION</marquee></h1>
</fieldset>
<fieldset id="field2">
<h5 align="center">Enter Student Details</h5>
<form name="f1" action="/CRUD_APP/student" onsubmit="return validate()"  method="post">
<table border="1" align="center" height="5">
<tr>
	<td bgcolor="yellow">ROLLNO</td><td><input type="text" id="rollno1" name="rollno"></td>
</tr>
<tr>
	<td bgcolor="yellow">NAME</td><td><input type="text" id="name1" name="name"></td>
</tr>
<tr>
	<td bgcolor="yellow">MARKS</td><td><input type="text" id="marks1" name="marks"></td>
</tr>
<tr>
	<td align="yellow"><input type="submit" value="INSERT"></td>
	<td><a href="/CRUD_APP">BACK </a></td>
</tr>
	
</table>
<input type="hidden" name="option" value="1">
</form>
</fieldset>
</body>
</html>