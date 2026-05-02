<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Author - Bookstore</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; padding: 20px 40px; background: #f0f2f5; color: #333; }
        h1 { color: #1a1a2e; margin-bottom: 20px; font-size: 28px; }
        .nav { margin-bottom: 20px; }
        .nav a { text-decoration: none; color: #2196F3; margin-right: 20px; font-weight: 500; }
        .card { background: white; padding: 30px; border-radius: 8px; max-width: 500px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        label { display: block; margin-top: 14px; font-weight: 600; color: #555; font-size: 14px; }
        input[type="text"], input[type="number"], input[type="email"] {
            width: 100%; padding: 10px 12px; margin-top: 6px; border: 1px solid #ddd;
            border-radius: 6px; font-size: 14px; transition: border-color 0.2s;
        }
        input:focus { outline: none; border-color: #4CAF50; }
        button { margin-top: 20px; padding: 12px 24px; background: #4CAF50; color: white; border: none; border-radius: 6px; font-size: 15px; cursor: pointer; font-weight: 600; }
        button:hover { background: #43a047; }
        .back-link { display: inline-block; margin-top: 16px; color: #2196F3; text-decoration: none; }
        .alert-error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; padding: 12px; border-radius: 6px; margin-bottom: 16px; }
    </style>
</head>
<body>
    <div class="nav">
        <a href="/authors">Authors</a>
        <a href="/books">Books</a>
    </div>

    <h1>Add Author</h1>

    <c:if test="${not empty error}">
        <div class="alert-error">${error}</div>
    </c:if>

    <div class="card">
        <form:form modelAttribute="author" action="/authors/add" method="post">
            <label>Name:</label>
            <form:input path="name" required="true" placeholder="Enter author name"/>

            <label>Nationality:</label>
            <form:input path="nationality" placeholder="e.g. British, Indian"/>

            <label>Birth Year:</label>
            <form:input path="birthYear" type="number" placeholder="e.g. 1990"/>

            <label>Email:</label>
            <form:input path="email" type="email" placeholder="author@example.com"/>

            <button type="submit">Save Author</button>
        </form:form>
        <a href="/authors" class="back-link">&#8592; Back to Authors</a>
    </div>
</body>
</html>
