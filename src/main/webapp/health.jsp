<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.campus.market.util.DBUtil" %>
<%
String dbState;
try (java.sql.Connection c = DBUtil.getConnection()) {
    dbState = c.isValid(2) ? "UP" : "DOWN";
} catch (Exception e) {
    dbState = "DOWN";
}
pageContext.setAttribute("dbState", dbState);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Health - 校园二手交易平台</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="health-page">
    <div class="health-card">
        <div class="login-logo" style="margin-bottom:14px">♻</div>
        <h1 class="health-title">服务健康检查</h1>
        <p class="health-sub">Campus Secondhand Market · Health Status</p>
        <div class="health-row">
            <span>Application</span>
            <span class="badge badge-ok">UP</span>
        </div>
        <div class="health-row">
            <span>Database</span>
            <span class="badge ${dbState == 'UP' ? 'badge-ok' : 'badge-down'}">${dbState}</span>
        </div>
        <p style="text-align:center;margin:24px 0 0">
            <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-primary" style="padding:8px 20px;font-size:13px">前往登录</a>
        </p>
    </div>
</div>
</body>
</html>
