<%
if(session.getAttribute("student") == null){
    response.sendRedirect("studentLogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Student Dashboard</title>
</head>
<body>

<h2>Welcome Student ID: <%= session.getAttribute("student") %></h2>

<ul>
    <li><a href="borrowBook.jsp">Borrow Book</a></li>
    <li><a href="returnBook.jsp">Return Book</a></li>
    <li><a href="viewMyBooks.jsp">View My Borrowed Books</a></li>
    <li><a href="studentLogout.jsp">Logout</a></li>
</ul>

</body>
</html>
