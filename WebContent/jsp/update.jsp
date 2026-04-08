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
function validate()
{
	var x=document.getElementsByName("rollno").value;
	if(x.length==0||x==null||!isNaN(x))
	{
		alert("Enter Rollno");
		 return false;
	}
	x=document.getElementsByName("name").value;
	if(x.length==0||x==null)
	{
		alert("Enter Name");
		 return false;
	}
	x=document.getElementsByName("marks").value;
	if(x.length==0||x==null||!isNaN(x))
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
<!--  <h1 align="right"><a href="index.jsp">Home</a></h1> -->

<fieldset id="field1" >
<h1 align="center"><marquee behavior="scroll" direction="right">STUDENT OPERATION</marquee></h1>
</fieldset>
<fieldset id="field2">
<h5 align="center">Enter Update Details</h5>
<form name="f1" action="/CRUD_APP/student" onsubmit="return validate()"  method="post">
<table border="1" align="center" height="5">
<tr>
	<td bgcolor="yellow">ROLLNO</td><td><input type="text" name="rollno"></td>
</tr>
<tr>
	<td bgcolor="yellow">NAME</td><td><input type="text" name="name"></td>
</tr>
<tr>
	<td bgcolor="yellow">MARKS</td><td><input type="text" name="marks"></td>
</tr>
<tr>
	<td align="yellow"><input type="submit" value="INSERT"></td>
	<td><a href="/CRUD_APP">BACK </a></td>
</tr>
	
</table>


<input type="hidden" name="option" value="5">
</form>
</fieldset>
</body>
</html>