<%@ page import="java.sql.*" %>
<%@ include file="../db.jsp" %>

<form method="post">
Library ID: <input type="number" name="library_id"><br>
First Name: <input type="text" name="first_name"><br>
Last Name: <input type="text" name="last_name"><br>
Email: <input type="email" name="email"><br>
Phone Number: <input type="text" name="phone_no"><br>
Password: <input type="password" name="password"><br>
Address: <input type="text" name="address"><br>

<input type="submit" value="Add Student">
</form>

<%
if ("POST".equalsIgnoreCase(request.getMethod())) {

    try {
        String sql = "INSERT INTO kiet_student (" +
                        "library_id, first_name, last_name, email, password, " +
                        "role, phone_no, address" +
                     ") VALUES (?, ?, ?, ?, ?, 'USER', ?, ?)";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, Integer.parseInt(request.getParameter("library_id")));
        ps.setString(2, request.getParameter("first_name"));
        ps.setString(3, request.getParameter("last_name"));
        ps.setString(4, request.getParameter("email"));
        ps.setString(5, request.getParameter("password"));
        ps.setString(6, request.getParameter("phone_no"));
        ps.setString(7, request.getParameter("address"));

        int rows = ps.executeUpdate();

        if (rows > 0) {
            out.println("<p style='color:green;'>Student Added Successfully</p>");
        } else {
            out.println("<p style='color:red;'>Insert Failed</p>");
        }

    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
        e.printStackTrace();
    }
}
%>

