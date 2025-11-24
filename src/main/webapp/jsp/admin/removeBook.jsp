<%@ include file="../db.jsp" %>

<%
if(session.getAttribute("admin") == null){
    response.sendRedirect("adminLogin.jsp");
}
%>

<h2>Remove Book</h2>

<form method="post">
Book ID: <input type="number" name="bid"><br>
<input type="submit" value="Remove Book">
</form>

<%
if(request.getMethod().equals("POST")){
    int bid = Integer.parseInt(request.getParameter("bid"));

    PreparedStatement ps = con.prepareStatement(
        "DELETE FROM books WHERE book_id=?"
    );
    ps.setInt(1, bid);
    int deleted = ps.executeUpdate();

    if(deleted == 1){
        out.println("<p> Book Removed</p>");
    } else {
        out.println("<p> Book Not Found</p>");
    }
}
%>
