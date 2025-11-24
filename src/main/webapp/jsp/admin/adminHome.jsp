<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>
</head>
<body>

<h2>Welcome Admin: <%= session.getAttribute("admin") %></h2>

<ul>
    <li><a href="addStudent.jsp">Add Student</a></li>
    <li><a href="editStudent.jsp">Edit Student</a></li>
    <li><a href="addBook.jsp">Add Book</a></li>
    <li><a href="removeBook.jsp">Remove Book</a></li>
    <li><a href="viewLogs.jsp">View Borrow Logs</a></li>
    <li><a href="adminLogout.jsp">Logout</a></li>
</ul>

</body>
</html>
