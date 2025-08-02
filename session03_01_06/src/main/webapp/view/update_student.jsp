<%--
  Created by IntelliJ IDEA.
  User: SONY
  Date: 01/08/2025
  Time: 11:37 SA
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>update</title>
    <link href="/view/addCss.css" rel="stylesheet" type="text/css"/>
</head>
<body>
<form method="POST" action="<%=request.getContextPath()%>/StudentController?action=update">
    <label for="ID">ID</label>
    <input type="number" name="ID" id="ID" readonly value="${id}"><br>
    <label for="student_name">Student Name:</label>
    <input type="text" id="student_name" name="student_name" required value="${name}"><br>
    <label for="student_age">Student Age:</label>
    <input type="text" id="student_age" name="student_age" required value="${age}"><br>
    <label for="student_address">Student address:</label>
    <input type="text" id="student_address" name="student_address" required value="${address}"><br>
    <button>Cập Nhật</button>
</form>
</body>
</html>
