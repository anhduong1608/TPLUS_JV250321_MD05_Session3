<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
    <title>List</title>
    <link href="/view/listCss.css" rel="stylesheet" type="text/css" />
</head>
<body>
<h1>List : </h1>
<table border="1">
    <thead>
    <tr>
        <th>No</th>
        <th>ID</th>
        <th>Name</th>
        <th>Age</th>
        <th>Address</th>
        <th>
            thao tác
        </th>
    </tr>
    </thead>

        <c:forEach items="${students}" var="student" varStatus="loop">
    <tr>
        <td>${loop.index + 1}</td>
        <td>${student.id}</td>
        <td>${student.name}</td>
        <td>${student.age}</td>
        <td>${student.address}</td>
        <td>
            <a href="<%=request.getContextPath()%>/StudentController?action=updateintity&studentId=${student.id}">update</a>
            <a href="<%=request.getContextPath()%>/StudentController?action=delete&studentId=${student.id}">delete</a>
        </td>
        </c:forEach>
    </tr>

</table>
<a href="view/add_student.jsp">Thêm mới</a>
</body>
</html>
