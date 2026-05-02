<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Book - Bookstore</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; padding: 20px 40px; background: #f0f2f5; color: #333; }
        h1 { color: #1a1a2e; margin-bottom: 20px; font-size: 28px; }
        .nav { margin-bottom: 20px; }
        .nav a { text-decoration: none; color: #2196F3; margin-right: 20px; font-weight: 500; }
        .card { background: white; padding: 30px; border-radius: 8px; max-width: 500px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        label { display: block; margin-top: 14px; font-weight: 600; color: #555; font-size: 14px; }
        input[type="text"], input[type="number"], select {
            width: 100%; padding: 10px 12px; margin-top: 6px; border: 1px solid #ddd;
            border-radius: 6px; font-size: 14px; transition: border-color 0.2s;
        }
        input:focus, select:focus { outline: none; border-color: #3F51B5; }
        button { margin-top: 20px; padding: 12px 24px; background: #3F51B5; color: white; border: none; border-radius: 6px; font-size: 15px; cursor: pointer; font-weight: 600; }
        button:hover { background: #3949AB; }
        .back-link { display: inline-block; margin-top: 16px; color: #2196F3; text-decoration: none; }
        .alert-error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; padding: 12px; border-radius: 6px; margin-bottom: 16px; }
    </style>
</head>
<body>
    <div class="nav">
        <a href="/authors">Authors</a>
        <a href="/books">Books</a>
    </div>

    <h1>Add Book</h1>

    <c:if test="${not empty error}">
        <div class="alert-error">${error}</div>
    </c:if>

    <div class="card">
        <form:form modelAttribute="book" action="/books/add" method="post">
            <label>Title:</label>
            <form:input path="title" required="true" placeholder="Enter book title"/>

            <label>Genre:</label>
            <form:input path="genre" placeholder="e.g. Fiction, Dystopian"/>

            <label>Published Year:</label>
            <form:input path="publishedYear" type="number" placeholder="e.g. 2020"/>

            <label>ISBN:</label>
            <form:input path="isbn" placeholder="e.g. 978-0-00-000000-0"/>

            <label>Price:</label>
            <form:input path="price" type="number" placeholder="e.g. 499"/>

            <label>Author:</label>
            <select name="authorId" required="required">
                <option value="">-- Select Author --</option>
                <c:forEach var="a" items="${authors}">
                    <option value="${a.id}">${a.name}</option>
                </c:forEach>
            </select>

            <button type="submit">Save Book</button>
        </form:form>
        <a href="/books" class="back-link">&#8592; Back to Books</a>
    </div>
</body>
</html>
