<%@ include file="../db.jsp" %>

<form method="post">
Admin ID: <input type="text" name="aid"><br>
Password: <input type="password" name="pass"><br>
<input type="submit">
</form>

<%
if(request.getMethod().equals("POST")){
    String id = request.getParameter("aid");
    String pw = request.getParameter("pass");

    PreparedStatement ps = con.prepareStatement(
       "SELECT * FROM admin WHERE admin_id=? AND password=?"
    );
    ps.setString(1, id);
    ps.setString(2, pw);
    ResultSet rs = ps.executeQuery();

    if(rs.next()){
        session.setAttribute("admin", id);
        response.sendRedirect("adminHome.jsp");
       
    } else {
        out.println("Invalid Admin Login");
    }
}
%>
