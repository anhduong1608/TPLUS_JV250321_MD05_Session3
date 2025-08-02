<%--
  Created by IntelliJ IDEA.
  User: SONY
  Date: 01/08/2025
  Time: 2:46 CH
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>login</title>
    <link href="/view/loginCss.css" rel="stylesheet" type="text/css" />
</head>
<body>
<h1>login</h1>
<p style="color: #f15151">${msg}</p>
<form action="<%=request.getContextPath()%>/StudentController?action=login" method="post">
    <label>Username:</label>
    <input type="text" name="username">
    <label>Password:</label>
    <input type="password" name="password">
    <button>Login</button>
</form>
</body>
</html>
