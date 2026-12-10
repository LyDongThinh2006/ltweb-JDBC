<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>The SQL Gateway</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 2em; }
        table { border-collapse: collapse; margin-top: 1em; }
        th, td { border: 1px solid #333; padding: 6px 10px; text-align: left; }
        th { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <c:if test="${empty sqlStatement}">
        <c:set var="sqlStatement" value="SELECT * FROM users" />
    </c:if>

    <h1>The SQL Gateway</h1>
    <p>Enter an SQL statement and click the Execute button.</p>

    <p><b>SQL statement:</b></p>
    <form action="sqlGateway" method="post">
        <textarea name="sqlStatement" cols="60" rows="8"><c:out value="${sqlStatement}" /></textarea><br><br>
        <input type="submit" value="Execute">
    </form>

    <p><b>SQL result:</b></p>
    ${sqlResult}
</body>
</html>
