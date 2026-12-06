<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Dashboard — TechParts Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/static/css/custom.css" rel="stylesheet">
</head>
<body>

<div class="d-flex" style="min-height:100vh">
    <c:set var="activePage" value="dashboard" scope="request"/>
    <jsp:include page="/WEB-INF/views/common/admin-sidebar.jsp"/>

    <main class="flex-grow-1 p-4 bg-light">
        <!-- Page header -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold mb-0">Dashboard</h2>
            <span class="text-muted small">
                <i class="bi bi-calendar me-1"></i>Admin Panel
            </span>
        </div>

        <!-- ── Stats cards ──────────────────────────────────────────────── -->
        <div class="row g-3 mb-4">
            <div class="col-sm-6 col-xl-3">
                <div class="card border-0 shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="rounded-circle bg-primary bg-opacity-10 p-3">
                            <i class="bi bi-box-seam fs-3 text-primary"></i>
                        </div>
                        <div>
                            <div class="text-muted small">Total Products</div>
                            <div class="fs-3 fw-bold">${totalProducts}</div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="card border-0 shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="rounded-circle bg-success bg-opacity-10 p-3">
                            <i class="bi bi-receipt fs-3 text-success"></i>
                        </div>
                        <div>
                            <div class="text-muted small">Total Orders</div>
                            <div class="fs-3 fw-bold">${totalOrders}</div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="card border-0 shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="rounded-circle bg-info bg-opacity-10 p-3">
                            <i class="bi bi-people fs-3 text-info"></i>
                        </div>
                        <div>
                            <div class="text-muted small">Total Customers</div>
                            <div class="fs-3 fw-bold">${totalCustomers}</div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-xl-3">
                <div class="card border-0 shadow-sm">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div class="rounded-circle bg-warning bg-opacity-10 p-3">
                            <i class="bi bi-currency-dollar fs-3 text-warning"></i>
                        </div>
                        <div>
                            <div class="text-muted small">Total Revenue</div>
                            <div class="fs-3 fw-bold">
                                <fmt:formatNumber value="${totalRevenue}" pattern="#,##0.000"/> DT
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ── Recent Orders ─────────────────────────────────────────── -->
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white d-flex justify-content-between align-items-center">
                <h5 class="fw-bold mb-0">Recent Orders</h5>
                <a href="${pageContext.request.contextPath}/admin/orders"
                   class="btn btn-sm btn-outline-primary">View All</a>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-3">Order #</th>
                                <th>Customer</th>
                                <th>Date</th>
                                <th>Total</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty recentOrders}">
                                    <tr>
                                        <td colspan="6" class="text-center text-muted py-4">No orders yet.</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="order" items="${recentOrders}">
                                        <tr>
                                            <td class="ps-3 fw-semibold">#${order.id}</td>
                                            <td>${fn:escapeXml(order.customerFirstName)} ${fn:escapeXml(order.customerLastName)}</td>
                                            <td>
                                                ${order.orderDate}
                                            </td>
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
                                                <a href="${pageContext.request.contextPath}/admin/orders"
                                                   class="btn btn-sm btn-outline-secondary">View</a>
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
