<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>我的订单 - 校园二手交易平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<header class="topbar">
    <div class="brand">
        <span class="logo">♻</span>
        <span>校园二手交易平台<small>CAMPUS SECONDHAND MARKET</small></span>
    </div>
    <div class="nav-right">
        <span class="user">👤 ${sessionScope.loginUser.username}</span>
        <a href="${pageContext.request.contextPath}/GoodsServlet">商品列表</a>
        <a href="${pageContext.request.contextPath}/health.jsp">健康检查</a>
        <a class="ghost" href="${pageContext.request.contextPath}/logout">注销</a>
    </div>
</header>

<div class="wrap">
    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <section class="card">
        <h2 class="section-title">我的订单</h2>
        <p style="margin:-6px 0 18px"><a href="${pageContext.request.contextPath}/GoodsServlet" class="btn btn-primary" style="padding:7px 16px;font-size:13px">← 返回商品列表</a></p>
        <div class="table-wrap">
        <table class="table">
            <thead>
            <tr><th>订单号</th><th>商品</th><th>成交价</th><th>下单时间</th></tr>
            </thead>
            <tbody>
            <c:forEach var="o" items="${orders}">
            <tr>
                <td>${o.id}</td>
                <td><strong>${o.goodsName}</strong></td>
                <td class="price">¥ ${o.price}</td>
                <td class="desc">${o.createTime}</td>
            </tr>
            </c:forEach>
            </tbody>
        </table>
        </div>
        <c:if test="${empty orders}">
            <p class="muted-text">还没有订单记录，去商品列表逛逛吧。</p>
        </c:if>
    </section>

    <div class="foot">校园二手交易平台 · JavaEE 8 + Tomcat 9</div>
</div>
</body>
</html>
