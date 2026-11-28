<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Video List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-ENjdO4Dr2bkBIFxQpeoYz1W3K62NktZ2T9K+8nN3iV9K4EN0rYjK6fE5fSRO8dIw" crossorigin="anonymous">
</head>
<body class="bg-light">
<div class="container py-4">
    <h2 class="mb-4">Danh sách video của kênh</h2>
    <c:if test="${empty videos}">
        <div class="alert alert-info">Không có video nào.</div>
    </c:if>
    <c:if test="${not empty videos}">
        <table class="table table-hover table-bordered">
            <thead class="table-primary">
                <tr>
                    <th>#</th>
                    <th>Tiêu đề</th>
                    <th>Mô tả</th>
                    <th>Lượt xem</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="video" items="${videos}" varStatus="st">
                    <tr>
                        <td>${st.index + 1}</td>
                        <td>${video.title}</td>
                        <td>${fn:substring(video.description, 0, 80)}...</td>
                        <td>${video.views}</td>
                        <td><a href="${pageContext.request.contextPath}/video/detail?id=${video.id}" class="btn btn-sm btn-primary">Xem</a></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:if>
    <a href="${pageContext.request.contextPath}/video/form" class="btn btn-success mt-3">Thêm video mới</a>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+0iF6L5V9g5K0G8T+E5jM8q9IY5vK" crossorigin="anonymous"></script>
</body>
</html>
