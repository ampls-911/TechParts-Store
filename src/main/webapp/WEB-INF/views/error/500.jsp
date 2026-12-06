<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>500 - Server Error | TechParts Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="min-height:100vh">
<div class="text-center">
    <h1 class="display-1 fw-bold text-danger">500</h1>
    <h2 class="mb-3">Something Went Wrong</h2>
    <p class="text-muted mb-4">${fn:escapeXml(errorMessage)}</p>
    <a href="${pageContext.request.contextPath}/" class="btn btn-primary">Back to Home</a>
</div>
</body>
</html>
