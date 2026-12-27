<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>登录 - 校园二手交易平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="login-page">
    <div class="login-card">
        <div class="login-logo">♻</div>
        <h1 class="login-title">校园二手交易平台</h1>
        <p class="login-sub">让闲置流转起来 · 学生专属二手集市</p>

        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/LoginServlet">
            <div class="field">
                <label for="username">用户名</label>
                <input id="username" type="text" name="username" value="buyer" placeholder="请输入用户名" autocomplete="username">
            </div>
            <div class="field">
                <label for="password">密码</label>
                <input id="password" type="password" name="password" value="123456" placeholder="请输入密码" autocomplete="current-password">
            </div>
            <button type="submit" class="btn btn-primary btn-block">登 录</button>
        </form>

        <div class="login-hint">
            测试账号：<b>seller</b> / <b>buyer</b>，密码 <b>123456</b>
        </div>
        <div class="login-foot">Campus Secondhand Market · JavaEE 8</div>
    </div>
</div>
</body>
</html>
