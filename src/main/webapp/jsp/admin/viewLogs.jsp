<%@ include file="../db.jsp" %>

<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<h2>Borrow / Return Log</h2>

<%
Statement st = con.createStatement();
ResultSet rs = st.executeQuery(
    "SELECT issue_id, book_id, student_id, issued_on, returned_on FROM issue_log ORDER BY issue_id DESC"
);
%>

<table border="1" cellpadding="5">
<tr>
    <th>Issue ID</th>
    <th>Book ID</th>
    <th>Student ID</th>
    <th>Issued On</th>
    <th>Returned On</th>
</tr>

<%
while(rs.next()){
%>
<tr>
    <td><%= rs.getInt(1) %></td>
    <td><%= rs.getInt(2) %></td>
    <td><%= rs.getInt(3) %></td>
    <td><%= rs.getDate(4) %></td>
    <td><%= rs.getDate(5) != null ? rs.getDate(5).toString() : "Not Returned" %></td>
</tr>
<%
}
%>
</table>
