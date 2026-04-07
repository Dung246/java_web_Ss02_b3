<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 4/7/2026
  Time: 10:24 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html>
<head><meta charset="UTF-8"><title>Danh sách đơn hàng</title></head>
<body>
<h2>Xin chào, ${sessionScope.loggedUser}! Vai trò: ${sessionScope.role}</h2>
<a href="${pageContext.request.contextPath}/logout">Đăng xuất</a>

<table border="1" cellpadding="5">
    <tr>
        <th>Mã đơn</th>
        <th>Sản phẩm</th>
        <th>Tổng tiền</th>
        <th>Ngày đặt</th>
    </tr>
    <c:forEach var="order" items="${orders}">
        <tr>
            <td>${order.id}</td>
            <td>${order.productName}</td>
            <td><fmt:formatNumber value="${order.total}" type="currency" currencySymbol="₫"/></td>
            <td><fmt:formatDate value="${order.date}" pattern="dd/MM/yyyy"/></td>
        </tr>
    </c:forEach>
</table>

<p>Tổng lượt xem đơn hàng toàn hệ thống: ${applicationScope.totalViewCount}</p>
</body>
</html>
