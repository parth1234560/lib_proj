<%@ page import="java.sql.*" %>
<%@ include file="../db.jsp" %>

<form method="post">
    Title: <input type="text" name="title"><br>
    Author: <input type="text" name="author"><br>
    Quantity: <input type="number" name="qty"><br>
    <input type="submit" value="Add Book">
</form>

<%
if ("POST".equalsIgnoreCase(request.getMethod())) {

try {
    // INSERT with column names
    String sql = "INSERT INTO books (book_id, title, author, quantity) VALUES (book_seq.NEXTVAL, ?, ?, ?)";

    PreparedStatement ps = con.prepareStatement(sql);
    ps.setString(1, request.getParameter("title"));
    ps.setString(2, request.getParameter("author"));
    ps.setInt(3, Integer.parseInt(request.getParameter("qty")));
    
    ps.executeUpdate();
    ps.close();

    out.println("<p style='color:green;'>Book Added Successfully!</p>");
}
catch (Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
}


}
%>

