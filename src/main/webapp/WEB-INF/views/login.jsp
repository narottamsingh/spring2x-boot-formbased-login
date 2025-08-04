<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login JSP</title>
</head>
<body>
    <h2>Login Jsp</h2>
    <form action="<c:url value='/login' />" method="post">
      <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
        <label>Username:</label><br>
        <input type="text" name="username" required /><br>
        <label>Password:</label><br>
        <input type="password" name="password" required /><br><br>
        <button type="submit">Login</button>
    </form>
    <c:if test="${param.error}">
        <p style="color:red;">Invalid username or password!</p>
    </c:if>
    <c:if test="${param.logout}">
        <p style="color:green;">You have been logged out successfully.</p>
    </c:if>
</body>
</html>