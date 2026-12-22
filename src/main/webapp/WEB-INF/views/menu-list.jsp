<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <title>รายการอาหาร - SrikaiFoodOnline</title>
    <style>
        body { font-family: sans-serif; max-width: 720px; margin: 2rem auto; padding: 0 1rem; }
        table { width: 100%; border-collapse: collapse; margin-top: 1rem; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #f4f4f4; }
    </style>
</head>
<body>
    <h1>เมนูอาหาร SrikaiFoodOnline</h1>

    <table>
        <thead>
            <tr>
                <th>รหัส</th>
                <th>ชื่อเมนู</th>
                <th>หมวดหมู่</th>
                <th>ราคา (บาท)</th>
            </tr>
        </thead>
        <tbody>
            <c:if test="${not empty successMessage}">
                <div style="background:#e8f5e9; color:#1b5e20; padding:0.75rem; border-radius:4px; margin-bottom:1rem;">
                    ${successMessage}
                </div>
            </c:if>

            <div style="margin-bottom: 1rem;">
                <a href="${pageContext.request.contextPath}/menus/new"
                style="background:#2563eb; color:#fff; padding:0.5rem 1rem; text-decoration:none; border-radius:4px;">
                    + เพิ่มเมนูใหม่
                </a>
            </div>
            <c:forEach var="item" items="${menus}">
                <tr>
                    <td>${item.id()}</td>
                    <td>${item.name()}</td>
                    <td>${item.category()}</td>
                    <td>${item.price()}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>