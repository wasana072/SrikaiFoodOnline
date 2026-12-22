<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>เพิ่มเมนูอาหารใหม่ - SrikaiFoodOnline</title>
    <style>
        body { font-family: sans-serif; max-width: 520px; margin: 2rem auto; padding: 0 1rem; }
        .form-group { margin-bottom: 1rem; }
        label { display: block; font-weight: bold; margin-bottom: 0.35rem; }
        input[type="text"], input[type="number"], select {
            width: 100%; padding: 0.55rem; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px;
        }
        .checkbox-group { display: flex; align-items: center; gap: 0.5rem; }
        .checkbox-group label { margin: 0; font-weight: normal; }
        .error { background: #fdecea; color: #b71c1c; padding: 0.75rem; border-radius: 4px; margin-bottom: 1rem; }
        .actions { display: flex; gap: 0.75rem; margin-top: 1.5rem; }
        .btn-save { background: #16a34a; color: #fff; border: none; padding: 0.6rem 1.2rem; border-radius: 4px; cursor: pointer; }
        .btn-cancel { text-decoration: none; color: #333; padding: 0.6rem 1.2rem; border: 1px solid #ccc; border-radius: 4px; }
    </style>
</head>
<body>
    <h2>เพิ่มเมนูอาหารใหม่</h2>

    <c:if test="${not empty errorMessage}">
        <div class="error">${errorMessage}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/menus" method="post">
        <div class="form-group">
            <label for="name">ชื่อเมนูอาหาร</label>
            <input type="text" id="name" name="name" maxlength="120" required
                   value="${menuForm.name}" placeholder="เช่น ข้าวผัดต้มยำทะเล">
        </div>

        <div class="form-group">
            <label for="category">หมวดหมู่</label>
            <select id="category" name="category" required>
                <option value="">-- เลือกหมวดหมู่ --</option>
                <option value="อาหารจานเดียว" ${menuForm.category == 'อาหารจานเดียว' ? 'selected' : ''}>อาหารจานเดียว</option>
                <option value="กับข้าว" ${menuForm.category == 'กับข้าว' ? 'selected' : ''}>กับข้าว</option>
                <option value="ของทานเล่น" ${menuForm.category == 'ของทานเล่น' ? 'selected' : ''}>ของทานเล่น</option>
                <option value="เครื่องดื่ม" ${menuForm.category == 'เครื่องดื่ม' ? 'selected' : ''}>เครื่องดื่ม</option>
                <option value="ของหวาน" ${menuForm.category == 'ของหวาน' ? 'selected' : ''}>ของหวาน</option>
            </select>
        </div>

        <div class="form-group">
            <label for="price">ราคา (บาท)</label>
            <input type="number" id="price" name="price" step="0.01" min="1" required
                   value="${menuForm.price}" placeholder="เช่น 65.00">
        </div>

        <div class="form-group checkbox-group">
            <input type="checkbox" id="available" name="available" value="true"
                   ${menuForm.available ? 'checked' : ''}>
            <label for="available">เปิดขายทันที (พร้อมสั่ง)</label>
        </div>

        <div class="actions">
            <button type="submit" class="btn-save">บันทึกเมนู</button>
            <a href="${pageContext.request.contextPath}/menus" class="btn-cancel">ยกเลิก</a>
        </div>
    </form>
</body>
</html>