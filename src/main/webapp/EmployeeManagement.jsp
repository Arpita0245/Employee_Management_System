
<%@ page language="java"
contentType="text/html;charset=UTF-8"
import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management System</title>

<style>

body{
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #89f7fe, #66a6ff);
    margin:0;
    padding:20px;
}

.container{
    width:800px;
    margin:auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 0 15px gray;
}

h2,h3{
    text-align:center;
    color:#2c3e50;
}

.form-section{
    background:#f5f7fa;
    padding:20px;
    border-radius:10px;
    margin-bottom:25px;
}

input[type="text"],
input[type="number"]{
    padding:10px;
    margin:5px;
    border-radius:5px;
    border:1px solid #ccc;
}

input[type="submit"]{
    padding:10px 18px;
    border:none;
    border-radius:5px;
    background-color:#3498db;
    color:white;
    cursor:pointer;
}

input[type="submit"]:hover{
    background-color:#2980b9;
}

</style>

</head>
<body>

<div class="container">

<h2>Employee Management System</h2>

<div class="form-section">

<form action="EmployeeServlet"
method="post">

ID :
<input type="number"
name="id" required>

<br><br>

Name :
<input type="text"
name="name">

<br><br>

Salary :
<input type="number"
name="salary">

<br><br>

Department :
<input type="text"
name="department">

<br><br>

<input type="submit"
name="action"
value="Insert">

<input type="submit"
name="action"
value="Update">

<input type="submit"
name="action"
value="Delete">

</form>

</div>


<h3>Search Employee</h3>

<div class="form-section">

<form method="get">

Employee ID :
<input type="number"
name="searchId">

<input type="submit"
value="Search">

</form>

</div>

<%

try{

Class.forName(
"com.mysql.cj.jdbc.Driver");

Connection con =
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/employeedb",
"root",
"root123");

String search =
request.getParameter("searchId");


if(search!=null)
{
PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM employee WHERE id=?");

ps.setInt(1,
Integer.parseInt(search));

ResultSet rs =
ps.executeQuery();

while(rs.next())
{

%>

<hr>

<p><b>ID :</b>
<%= rs.getInt(1) %></p>

<p><b>Name :</b>
<%= rs.getString(2) %></p>

<p><b>Salary :</b>
<%= rs.getDouble(3) %></p>

<p><b>Department :</b>
<%= rs.getString(4) %></p>

<%

}

}

con.close();

}
catch(Exception e)
{
out.println(e);
}

%>

</div>

</body>
</html>

