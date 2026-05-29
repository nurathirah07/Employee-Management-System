<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="person.bean.Staff"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Staff Bean Demo</title>
    </head>
    <body>

        <jsp:useBean id="staff" class="person.bean.Staff" scope="request" />
        <jsp:setProperty name="staff" property="*" />

        <h2>Staff Information</h2>
        First Name: <jsp:getProperty name="staff" property="firstname"/><br>
        Last Name: <jsp:getProperty name="staff" property="lastname"/><br>
        Age: <jsp:getProperty name="staff" property="age"/><br>
        Full Name: <%= staff.getFullName() %>

        <hr>
        <form method="post" action="bean.jsp">
            First Name: <input type="text" name="firstname" /><br>
            Last Name: <input type="text" name="lastname" /><br>
            Age: <input type="text" name="age" /><br>
            <input type="submit" value="Submit" />
        </form>

    </body>
</html>

