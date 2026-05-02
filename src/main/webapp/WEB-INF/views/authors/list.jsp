<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Authors - Bookstore</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; padding: 20px 40px; background: #f0f2f5; color: #333; }
        h1 { color: #1a1a2e; margin-bottom: 20px; font-size: 28px; }
        .nav { margin-bottom: 20px; }
        .nav a { text-decoration: none; color: #2196F3; margin-right: 20px; font-weight: 500; }
        .nav a:hover { text-decoration: underline; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        th, td { padding: 12px 16px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #4CAF50; color: white; font-weight: 600; }
        tr:hover { background: #f8f9fa; }
        .btn { display: inline-block; padding: 8px 16px; border-radius: 6px; text-decoration: none; color: white; font-size: 14px; font-weight: 500; transition: opacity 0.2s; }
        .btn:hover { opacity: 0.85; }
        .btn-green { background: #4CAF50; }
        .btn-blue { background: #2196F3; }
        .alert { padding: 12px 16px; margin-bottom: 16px; border-radius: 6px; font-size: 14px; }
        .alert-success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .alert-error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
    </style>
</head>
<body>
    <div class="nav">
        <a href="/authors">Authors</a>
        <a href="/books">Books</a>
    </div>

    <h1>Authors</h1>

    <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <a href="/authors/add" class="btn btn-green" style="margin-bottom: 16px;">+ Add Author</a>
    <br/><br/>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Nationality</th>
                <th>Birth Year</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="a" items="${authors}">
                <tr>
                    <td>${a.id}</td>
                    <td>${a.name}</td>
                    <td>${a.nationality}</td>
                    <td>${a.birthYear}</td>
                    <td>${a.email}</td>
                    <td><a href="/authors/edit/${a.id}" class="btn btn-blue">Edit</a></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
