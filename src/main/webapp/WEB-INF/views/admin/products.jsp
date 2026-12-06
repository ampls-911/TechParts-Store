<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Products — Admin | TechParts Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/custom.css" rel="stylesheet">
</head>
<body>
<div class="d-flex" style="min-height:100vh">
    <c:set var="activePage" value="products" scope="request"/>
    <jsp:include page="/WEB-INF/views/common/admin-sidebar.jsp"/>

    <main class="flex-grow-1 p-4 bg-light">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold mb-0">Products</h2>
            <a href="${pageContext.request.contextPath}/admin/products/new"
               class="btn btn-primary">
                <i class="bi bi-plus-circle me-2"></i>Add New Product
            </a>
        </div>

        <!-- Flash messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle me-2"></i>${fn:escapeXml(successMessage)}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <div class="card border-0 shadow-sm">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-3" style="width:50px">ID</th>
                                <th style="width:60px">Image</th>
                                <th>Name</th>
                                <th>Brand</th>
                                <th>Category</th>
                                <th>Price</th>
                                <th>Stock</th>
                                <th>Featured</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="product" items="${products}">
                                <tr>
                                    <td class="ps-3 text-muted small">${product.id}</td>
                                    <td>
                                        <img src="${fn:escapeXml(product.imageUrl)}" alt="${fn:escapeXml(product.name)}"
                                             style="width:45px;height:45px;object-fit:cover;" class="rounded">
                                    </td>
                                    <td>
                                        <div class="fw-semibold small">${fn:escapeXml(product.name)}</div>
                                        <small class="text-muted">${fn:escapeXml(product.model)}</small>
                                    </td>
                                    <td class="small">${fn:escapeXml(product.brand)}</td>
                                    <td>
                                        <span class="badge bg-secondary">${fn:escapeXml(product.category.name)}</span>
                                    </td>
                                    <td class="fw-semibold small">
                                        <fmt:formatNumber value="${product.price}" pattern="#,##0.000"/> DT
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${product.stockQuantity == 0}">
                                                <span class="badge bg-danger">${product.stockQuantity}</span>
                                            </c:when>
                                            <c:when test="${product.stockQuantity < 10}">
                                                <span class="badge bg-warning text-dark">${product.stockQuantity}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-success">${product.stockQuantity}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${product.featured}">
                                            <i class="bi bi-star-fill text-warning"></i>
                                        </c:if>
                                    </td>
                                    <td>
                                        <div class="d-flex gap-1">
                                            <a href="${pageContext.request.contextPath}/admin/products/edit/${product.id}"
                                               class="btn btn-sm btn-outline-primary">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <form action="${pageContext.request.contextPath}/admin/products/delete/${product.id}"
                                                  method="post" class="d-inline"
                                                  onsubmit="return confirm('Delete this product?')">
                                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                <button type="submit" class="btn btn-sm btn-outline-danger">
                                                    <i class="bi bi-trash3"></i>
                                                </button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Pagination -->
            <c:if test="${totalPages > 1}">
                <div class="card-footer bg-white">
                    <nav>
                        <ul class="pagination pagination-sm justify-content-center mb-0">
                            <li class="page-item ${!hasPrevious ? 'disabled' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/admin/products?page=${currentPage - 1}">
                                    <i class="bi bi-chevron-left"></i>
                                </a>
                            </li>
                            <c:forEach begin="0" end="${totalPages - 1}" var="i">
                                <li class="page-item ${i == currentPage ? 'active' : ''}">
                                    <a class="page-link" href="${pageContext.request.contextPath}/admin/products?page=${i}">${i + 1}</a>
                                </li>
                            </c:forEach>
                            <li class="page-item ${!hasNext ? 'disabled' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/admin/products?page=${currentPage + 1}">
                                    <i class="bi bi-chevron-right"></i>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </div>
            </c:if>
        </div>
    </main>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
