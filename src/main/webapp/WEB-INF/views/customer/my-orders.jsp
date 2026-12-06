<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="pageTitle" value="My Orders — TechParts Store" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="container py-4">

    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Home</a></li>
            <li class="breadcrumb-item active">My Orders</li>
        </ol>
    </nav>

    <h2 class="fw-bold mb-4"><i class="bi bi-bag me-2 text-primary"></i>My Orders</h2>

    <c:choose>
        <c:when test="${empty orders}">
            <div class="text-center py-5">
                <i class="bi bi-bag-x display-1 text-muted"></i>
                <h3 class="mt-3 text-muted">No orders yet</h3>
                <p class="text-muted">Start building your dream PC today!</p>
                <a href="${pageContext.request.contextPath}/shop" class="btn btn-primary mt-2">
                    <i class="bi bi-grid me-2"></i>Shop Now
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="d-flex flex-column gap-3">
                <c:forEach var="order" items="${orders}">
                    <div class="card border-0 shadow-sm">
                        <!-- Order header -->
                        <div class="card-header bg-light d-flex justify-content-between align-items-center flex-wrap gap-2">
                            <div>
                                <span class="fw-bold me-3">Order #${order.id}</span>
                                <small class="text-muted">
                                    ${order.orderDate}
                                </small>
                            </div>
                            <div class="d-flex align-items-center gap-2">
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
                                <span class="fw-bold text-primary">
                                    <fmt:formatNumber value="${order.totalPrice}" pattern="#,##0.000"/> DT
                                </span>
                            </div>
                        </div>
                        <!-- Order items preview -->
                        <div class="card-body">
                            <div class="row g-2">
                                <c:forEach var="item" items="${order.items}">
                                    <div class="col-auto">
                                        <div class="d-flex align-items-center gap-2">
                                            <img src="${fn:escapeXml(item.productImageUrl)}" alt="${fn:escapeXml(item.productName)}"
                                                 style="width:45px;height:45px;object-fit:cover;" class="rounded border">
                                            <div>
                                                <div class="small fw-semibold">${fn:escapeXml(item.productName)}</div>
                                                <small class="text-muted">
                                                    Qty: ${item.quantity} ·
                                                    <fmt:formatNumber value="${item.priceAtPurchase}" pattern="#,##0.000"/> DT / unité
                                                </small>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <div class="mt-3 d-flex justify-content-between align-items-center">
                                <small class="text-muted">
                                    <i class="bi bi-geo-alt me-1"></i>${fn:escapeXml(order.shippingAddress)}
                                </small>
                                <a href="${pageContext.request.contextPath}/orders/${order.id}/pdf"
                                   class="btn btn-sm btn-outline-success">
                                    <i class="bi bi-file-earmark-pdf me-1"></i>PDF
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
