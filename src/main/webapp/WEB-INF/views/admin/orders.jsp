<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Orders — Admin | TechParts Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/custom.css" rel="stylesheet">
</head>
<body>
<div class="d-flex" style="min-height:100vh">
    <c:set var="activePage" value="orders" scope="request"/>
    <jsp:include page="/WEB-INF/views/common/admin-sidebar.jsp"/>

    <main class="flex-grow-1 p-4 bg-light">
        <h2 class="fw-bold mb-4">Orders</h2>

        <!-- Flash messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show">
                <i class="bi bi-check-circle me-2"></i>${fn:escapeXml(successMessage)}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show">
                <i class="bi bi-exclamation-triangle me-2"></i>${fn:escapeXml(errorMessage)}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <!-- Status filter buttons -->
        <div class="d-flex gap-2 flex-wrap mb-4">
            <a href="${pageContext.request.contextPath}/admin/orders"
               class="btn btn-sm ${selectedStatus == null ? 'btn-dark' : 'btn-outline-dark'}">All</a>
            <c:forEach var="s" items="${allStatuses}">
                <a href="${pageContext.request.contextPath}/admin/orders?status=${s}"
                   class="btn btn-sm ${selectedStatus == s ? 'btn-primary' : 'btn-outline-secondary'}">
                    ${s}
                </a>
            </c:forEach>
        </div>

        <div class="card border-0 shadow-sm">
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-3">Order #</th>
                                <th>Customer</th>
                                <th>Date</th>
                                <th>Items</th>
                                <th>Total</th>
                                <th>Status</th>
                                <th style="min-width:200px">Update Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty orders}">
                                    <tr>
                                        <td colspan="7" class="text-center text-muted py-4">No orders found.</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="order" items="${orders}">
                                        <tr>
                                            <td class="ps-3 fw-bold">#${order.id}</td>
                                            <td>
                                                <div class="fw-semibold small">${fn:escapeXml(order.customerFirstName)} ${fn:escapeXml(order.customerLastName)}</div>
                                                <small class="text-muted">${fn:escapeXml(order.customerEmail)}</small>
                                            </td>
                                            <td class="small">
                                                ${order.orderDate}
                                            </td>
                                            <td class="small">${order.items.size()} item(s)</td>
                                            <td class="fw-semibold">
                                                <fmt:formatNumber value="${order.totalPrice}" pattern="#,##0.000"/> DT
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${order.status == 'DELIVERED'}">
                                                        <span class="badge bg-success">${order.status}</span>
                                                    </c:when>
                                                    <c:when test="${order.status == 'SHIPPED'}">
                                                        <span class="badge bg-info text-dark">${order.status}</span>
                                                    </c:when>
                                                    <c:when test="${order.status == 'PROCESSING'}">
                                                        <span class="badge bg-primary">${order.status}</span>
                                                    </c:when>
                                                    <c:when test="${order.status == 'CANCELLED'}">
                                                        <span class="badge bg-danger">${order.status}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-warning text-dark">${order.status}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <!-- Inline status update form -->
                                                <form action="${pageContext.request.contextPath}/admin/orders/${order.id}/status"
                                                      method="post" class="d-flex gap-2 align-items-center">
                                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                    <select name="status" class="form-select form-select-sm" style="max-width:140px">
                                                        <c:forEach var="s" items="${allStatuses}">
                                                            <option value="${s}" ${order.status == s ? 'selected' : ''}>${s}</option>
                                                        </c:forEach>
                                                    </select>
                                                    <button type="submit" class="btn btn-sm btn-primary">
                                                        Update
                                                    </button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
