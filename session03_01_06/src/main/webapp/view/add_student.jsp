<%--
  Created by IntelliJ IDEA.
  User: SONY
  Date: 01/08/2025
  Time: 11:36 SA
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>add</title>
    <link href="/view/addCss.css" rel="stylesheet" type="text/css" />
</head>
<body>
<h1>Add Student</h1>
<form method="POST" action="<%=request.getContextPath()%>/StudentController?action=add">
    <label for="student_name">Student Name:</label>
    <input type="text" name="student_name" id="student_name" required><br>
    <label for="student_age">Student Age:</label>
    <input type="text" name="student_age" id="student_age" required><br>
    <label for="student_address">Student address:</label>
    <input type="text" name="student_address" id="student_address" required><br>
    <button>Thêm mới</button>
</form>
</body>
</html>
