<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>商品列表 - 校园二手交易平台</title>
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
        <a href="${pageContext.request.contextPath}/OrderServlet?action=myOrders">我的订单</a>
        <a href="${pageContext.request.contextPath}/health.jsp">健康检查</a>
        <a class="ghost" href="${pageContext.request.contextPath}/logout">注销</a>
    </div>
</header>

<div class="wrap">
    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <section class="card">
        <h2 class="section-title">按分类筛选</h2>
        <div class="filters">
            <a href="${pageContext.request.contextPath}/GoodsServlet" class="${empty param.category ? 'active' : ''}">全部</a>
            <a href="${pageContext.request.contextPath}/GoodsServlet?category=教材" class="${param.category == '教材' ? 'active' : ''}">教材</a>
            <a href="${pageContext.request.contextPath}/GoodsServlet?category=数码" class="${param.category == '数码' ? 'active' : ''}">数码</a>
            <a href="${pageContext.request.contextPath}/GoodsServlet?category=生活用品" class="${param.category == '生活用品' ? 'active' : ''}">生活用品</a>
        </div>
    </section>

    <section class="card">
        <h2 class="section-title">在售商品</h2>
        <div class="table-wrap">
        <table class="table">
            <thead>
            <tr><th>编号</th><th>名称</th><th>价格</th><th>分类</th><th>描述</th><th>状态</th><th>操作</th></tr>
            </thead>
            <tbody>
            <c:forEach var="g" items="${list}">
            <tr>
                <td>${g.id}</td>
                <td><strong>${g.name}</strong></td>
                <td class="price">¥ ${g.price}</td>
                <td>${g.category}</td>
                <td class="desc">${g.description}</td>
                <td>
                    <c:choose>
                        <c:when test="${g.status == 'SOLD'}"><span class="badge badge-off">不可购买</span></c:when>
                        <c:otherwise><span class="badge badge-on">在售</span></c:otherwise>
                    </c:choose>
                </td>
                <td>
                    <c:if test="${g.status != 'SOLD'}">
                        <form method="post" action="${pageContext.request.contextPath}/OrderServlet" style="display:inline">
                            <input type="hidden" name="goodsId" value="${g.id}">
                            <button type="submit" class="btn-buy">购买</button>
                        </form>
                    </c:if>
                </td>
            </tr>
            </c:forEach>
            </tbody>
        </table>
        </div>
        <c:if test="${empty list}">
            <p class="muted-text">暂无商品，欢迎发布第一件闲置好物。</p>
        </c:if>
    </section>

    <section class="card">
        <h2 class="section-title">发布新商品</h2>
        <form method="post" action="${pageContext.request.contextPath}/GoodsServlet">
            <div class="form-grid">
                <div class="field">
                    <label for="name">名称</label>
                    <input id="name" type="text" name="name" placeholder="例如：高等数学教材">
                </div>
                <div class="field">
                    <label for="price">价格（元）</label>
                    <input id="price" type="text" name="price" placeholder="例如：25">
                </div>
                <div class="field">
                    <label for="category">分类</label>
                    <input id="category" type="text" name="category" placeholder="教材 / 数码 / 生活用品">
                </div>
                <div class="field">
                    <label for="description">描述</label>
                    <input id="description" type="text" name="description" placeholder="商品成色、说明等">
                </div>
                <div class="field full" style="margin-bottom:0">
                    <button type="submit" class="btn btn-primary">发布商品</button>
                </div>
            </div>
        </form>
    </section>

    <div class="foot">校园二手交易平台 · JavaEE 8 + Tomcat 9</div>
</div>
</body>
</html>
