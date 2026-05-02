<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Books - Bookstore</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; padding: 20px 40px; background: #f0f2f5; color: #333; }
        h1, h2 { color: #1a1a2e; margin-bottom: 20px; }
        h1 { font-size: 28px; }
        h2 { font-size: 22px; margin-top: 40px; }
        .nav { margin-bottom: 20px; }
        .nav a { text-decoration: none; color: #2196F3; margin-right: 20px; font-weight: 500; }
        .nav a:hover { text-decoration: underline; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.1); margin-bottom: 30px; }
        th, td { padding: 12px 16px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #3F51B5; color: white; font-weight: 600; }
        .join-table th { background: #7B1FA2; }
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

    <h1>Books</h1>

    <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <a href="/books/add" class="btn btn-green" style="margin-bottom: 16px;">+ Add Book</a>
    <br/><br/>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Genre</th>
                <th>Year</th>
                <th>ISBN</th>
                <th>Price</th>
                <th>Author</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="b" items="${books}">
                <tr>
                    <td>${b.id}</td>
                    <td>${b.title}</td>
                    <td>${b.genre}</td>
                    <td>${b.publishedYear}</td>
                    <td>${b.isbn}</td>
                    <td>${b.price}</td>
                    <td>${b.author.name}</td>
                    <td><a href="/books/edit/${b.id}" class="btn btn-blue">Edit</a></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

    <h2>Inner Join Result: Books with Author Details</h2>
    <table class="join-table">
        <thead>
            <tr>
                <th>Title</th>
                <th>Genre</th>
                <th>Published Year</th>
                <th>Author Name</th>
                <th>Nationality</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="row" items="${booksWithAuthors}">
                <tr>
                    <td>${row[0]}</td>
                    <td>${row[1]}</td>
                    <td>${row[2]}</td>
                    <td>${row[3]}</td>
                    <td>${row[4]}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
