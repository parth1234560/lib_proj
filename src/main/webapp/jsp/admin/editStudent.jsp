<%@ page import="java.sql.*" %>
<%@ include file="../db.jsp" %>

<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<h2>Edit Student</h2>

<form method="post">
Enter Library ID: <input type="number" name="library_id"><br>
<input type="submit" value="Fetch Details">
</form>

<%
/* -------- FETCH STUDENT DETAILS -------- */
if(request.getMethod().equals("POST") && request.getParameter("first_name") == null){

    int lid = Integer.parseInt(request.getParameter("library_id"));

    PreparedStatement ps = con.prepareStatement(
        "SELECT library_id, first_name, last_name, email, phone_no, password, address " +
        "FROM kiet_student WHERE library_id=?"
    );

    ps.setInt(1, lid);
    ResultSet rs = ps.executeQuery();

    if(rs.next()){
%>

<form method="post">
<input type="hidden" name="library_id" value="<%= lid %>">

First Name: <input type="text" name="first_name" value="<%= rs.getString("first_name") %>"><br>
Last Name: <input type="text" name="last_name" value="<%= rs.getString("last_name") %>"><br>
Email: <input type="text" name="email" value="<%= rs.getString("email") %>"><br>
Phone Number: <input type="text" name="phone_no" value="<%= rs.getString("phone_no") %>"><br>
Password: <input type="text" name="password" value="<%= rs.getString("password") %>"><br>
Address: <input type="text" name="address" value="<%= rs.getString("address") %>"><br><br>

<input type="submit" value="Update Student">
</form>

<%
    } else {
        out.println("<p style='color:red;'>Student not found!</p>");
    }
}
%>

<%
/* -------- UPDATE SECTION -------- */
if(request.getMethod().equals("POST") && request.getParameter("first_name") != null){

    PreparedStatement ps2 = con.prepareStatement(
        "UPDATE kiet_student SET " +
        "first_name=?, last_name=?, email=?, phone_no=?, password=?, address=? " +
        "WHERE library_id=?"
    );

    ps2.setString(1, request.getParameter("first_name"));
    ps2.setString(2, request.getParameter("last_name"));
    ps2.setString(3, request.getParameter("email"));
    ps2.setString(4, request.getParameter("phone_no"));
    ps2.setString(5, request.getParameter("password"));
    ps2.setString(6, request.getParameter("address"));
    ps2.setInt(7, Integer.parseInt(request.getParameter("library_id")));

    ps2.executeUpdate();
    out.println("<p style='color:green;'>Student Updated Successfully</p>");
}
%>
