<%-- 
    Document   : admin
    Created on : May 11, 2026, 10:06:23 PM
    Author     : lucas
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Heritage Pulse | Admin Dashboard</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <nav class="navbar">
        <div class="logo">Admin Portal: Heritage Pulse SA</div>
    </nav>

    <main class="results-section">
        <h2>Moderation Queue</h2>
        <p>Verify cultural submissions before they are added to the Living Archive.</p>

        <table>
            <tr>
                <th>Title</th>
                <th>Category</th>
                <th>File Path</th>
                <th>Actions</th>
            </tr>
            <c:forEach var="item" items="${pendingItems}">
                <tr style="border-bottom: 1px solid #ddd;">
                    <td>${item.title}</td>
                    <td >${item.category}</td>
                    <td ><small>${item.filePath}</small></td>
                    <td>
                        <form action="AdminServlet.do" method="POST" >
                            <input type="hidden" name="itemId" value="${item.itemId}">
                            <input type="submit" name="action" value="Approve" class="btn-search" >
                            <input type="submit" name="action" value="Reject" class="btn-search">
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </main>
</body>
</html>
