<%@ include file="../db.jsp" %>

<form method="post">
Student ID: <input type="number" name="sid"><br>
Phone: <input type="text" name="phone"><br>
<input type="submit">
</form>

<%
if(request.getMethod().equals("POST")){
    int sid = Integer.parseInt(request.getParameter("sid"));
    String ph = request.getParameter("phone");

    PreparedStatement ps = con.prepareStatement(
       "SELECT * FROM kiet_student WHERE library_id=? AND phone_no=?"
    );
    ps.setInt(1, sid);
    ps.setString(2, ph);
    ResultSet rs = ps.executeQuery();

    if(rs.next()){
        session.setAttribute("student", sid);
        response.sendRedirect("studentHome.jsp");
    } else {
        out.println("Invalid Login");
    }
}
%>
