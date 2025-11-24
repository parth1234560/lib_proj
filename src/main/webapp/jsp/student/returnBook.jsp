<%@ include file="../db.jsp" %>
<%
int sid = (Integer) session.getAttribute("student");
%>

<form method="post">
Issue ID: <input type="number" name="iid"><br>
<input type="submit" value="Return Book">
</form>

<%
if(request.getMethod().equals("POST")){
    int iid = Integer.parseInt(request.getParameter("iid"));

    // Find book to update quantity
    PreparedStatement ps1 = con.prepareStatement(
      "SELECT book_id FROM issue_log WHERE issue_id=? AND student_id=? AND returned_on IS NULL"
    );
    ps1.setInt(1, iid);
    ps1.setInt(2, sid);
    ResultSet rs = ps1.executeQuery();

    if(rs.next()){
        int bookid = rs.getInt(1);

        PreparedStatement ps2 = con.prepareStatement(
            "UPDATE issue_log SET returned_on=SYSDATE WHERE issue_id=?"
        );
        ps2.setInt(1, iid);
        ps2.executeUpdate();

        PreparedStatement ps3 = con.prepareStatement(
            "UPDATE books SET quantity = quantity + 1 WHERE book_id=?"
        );
        ps3.setInt(1, bookid);
        ps3.executeUpdate();

        out.println("<p>✔ Book Returned</p>");
    }
    else {
        out.println("<p>❌ Invalid issue ID</p>");
    }
}
%>
