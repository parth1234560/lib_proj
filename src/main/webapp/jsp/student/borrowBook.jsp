<%@ include file="../db.jsp" %>

<form method="post">
Book ID to Borrow: <input type="number" name="bid"><br>
<input type="submit" value="Borrow Book">
</form>

<%
if(request.getMethod().equals("POST")){
    int bid = Integer.parseInt(request.getParameter("bid"));
    int sid = (Integer) session.getAttribute("student");

    // Reduce quantity
    PreparedStatement ps1 = con.prepareStatement(
        "UPDATE books SET quantity = quantity - 1 WHERE book_id=? AND quantity > 0"
    );
    ps1.setInt(1, bid);
    int updated = ps1.executeUpdate();

    if(updated ==1){
        PreparedStatement ps2 = con.prepareStatement(
           "INSERT INTO issue_log VALUES(issue_seq.nextval,?, ?, SYSDATE, NULL)"
        );
        ps2.setInt(1, bid);
        ps2.setInt(2, sid);
        ps2.executeUpdate();

        out.println("<p> Book Borrowed Successfully</p>");
    } else {
        out.println("<p> Book Not Available</p>");
    }
}
%>
