<%@ page import="person.bean.SumBean" %>
<jsp:useBean id="sumBean" class="person.bean.SumBean" scope="session" />

<%
    String num1Str = request.getParameter("num1");
    String num2Str = request.getParameter("num2");
    String reset = request.getParameter("reset");

    int result = 0;
    boolean hasResult = false;
    boolean hasError = false;

    if (reset != null) {
        sumBean.reset();
    } else if (num1Str != null && num2Str != null) {
        try {
            int num1 = Integer.parseInt(num1Str);
            int num2 = Integer.parseInt(num2Str);
            result = sumBean.add(num1, num2);
            hasResult = true;
        } catch (NumberFormatException e) {
            hasError = true;
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Addition Page</title>
</head>
<body>

<h2>Add Two Numbers</h2>

<form method="post" action="addition.jsp">
    Number 1: <input type="text" name="num1" /><br><br>
    Number 2: <input type="text" name="num2" /><br><br>

    <input type="submit" value="Add" />
    <input type="submit" name="reset" value="Reset Sum" />
</form>

<hr>

<% if (hasError) { %>
    <p style="color:red;">Please enter valid numbers.</p>
<% } else if (hasResult) { %>
    <p>Result of this addition: <strong><%= result %></strong></p>
<% } %>

<p>Total sum of all additions so far: <strong><%= sumBean.getTotalSum() %></strong></p>

</body>
</html>

