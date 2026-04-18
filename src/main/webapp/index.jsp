<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP - Hello World</title>
</head>
<body>
<nav>
    <a th:href="@{/(lang='vi')}">Tiếng Việt</a> |
    <a th:href="@{/(lang='en')}">English</a>
</nav>

<h1 th:text="#{app.welcome}">Chào mừng</h1>
<button class="btn btn-primary">
    <i class="fa fa-shopping-cart"></i> [[#{app.cart}]]
</button>
<p th:text="#{app.promo}">Thông tin khuyến mãi</p>
</body>
</html>