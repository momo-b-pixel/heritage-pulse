

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Heritage Pulse SA | Login</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>

    <div class="remedy-card" >
        <h2>Portal Login</h2>
        <p>Access the Cultural Guardian Archive</p>

        <c:if test="${not empty error}">
            <p>${error}</p>
        </c:if>

        <form action="LoginServlet" method="POST">
            <label>Email Address</label>
            <input type="email" name="email" required >

            <label>Password</label>
            <input type="password" name="password" required >

            <button type="submit" class="btn-search" >Login</button>
        </form>
    </div>

</body>
</html>