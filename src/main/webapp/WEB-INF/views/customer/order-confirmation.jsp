<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="pageTitle" value="Order Confirmed — TechParts Store" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-7">

            <!-- Success header -->
            <div class="text-center mb-5">
                <div class="display-1 text-success mb-3">
                    <i class="bi bi-check-circle-fill"></i>
                </div>
                <h1 class="fw-bold">Order Confirmed!</h1>
                <p class="text-muted fs-5">
                    Thank you for your purchase. Your order has been placed successfully.
                </p>
            </div>

            <!-- Order summary card -->
            <div class="card border-0 shadow">
                <div class="card-header bg-primary text-white">
                    <div class="d-flex justify-content-between align-items-center">
                        <h5 class="mb-0 fw-bold">
                            <i class="bi bi-receipt me-2"></i>Order #${order.id}
                        </h5>
                        <span class="badge bg-light text-primary fw-semibold">
                            ${order.status}
                        </span>
                    </div>
                </div>
                <div class="card-body">

                    <!-- Shipping info -->
                    <div class="row mb-4">
                        <div class="col-sm-6">
                            <h6 class="text-muted fw-semibold small text-uppercase mb-1">Order Date</h6>
                            <p class="mb-0 fw-semibold">
                                ${order.orderDate}
                            </p>
                        </div>
                        <div class="col-sm-6">
                            <h6 class="text-muted fw-semibold small text-uppercase mb-1">Shipping To</h6>
                            <p class="mb-0 fw-semibold">${fn:escapeXml(order.shippingAddress)}</p>
                        </div>
                    </div>

                    <!-- Order items -->
                    <h6 class="text-muted fw-semibold small text-uppercase mb-2">Items Ordered</h6>
                    <ul class="list-group list-group-flush mb-3">
                        <c:forEach var="item" items="${order.items}">
                            <li class="list-group-item px-0">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div class="d-flex align-items-center gap-3">
                                        <img src="${fn:escapeXml(item.productImageUrl)}" alt="${fn:escapeXml(item.productName)}"
                                             style="width:50px;height:50px;object-fit:cover;" class="rounded">
                                        <div>
                                            <div class="fw-semibold">${fn:escapeXml(item.productName)}</div>
                                            <small class="text-muted">
                                                ${item.quantity} ×
                                                <fmt:formatNumber value="${item.priceAtPurchase}" pattern="#,##0.000"/> DT
                                            </small>
                                        </div>
                                    </div>
                                    <span class="fw-bold">
                                        <fmt:formatNumber value="${item.lineTotal}" pattern="#,##0.000"/> DT
                                    </span>
                                </div>
                            </li>
                        </c:forEach>
                    </ul>

                    <!-- Total -->
                    <div class="d-flex justify-content-between border-top pt-3">
                        <span class="fw-bold fs-5">Order Total</span>
                        <span class="fw-bold fs-5 text-primary">
                            <fmt:formatNumber value="${order.totalPrice}" pattern="#,##0.000"/> DT
                        </span>
                    </div>
                </div>
            </div>

            <!-- CTA buttons -->
            <div class="d-flex gap-3 justify-content-center mt-4 flex-wrap">
                <a href="${pageContext.request.contextPath}/orders/${order.id}/pdf"
                   class="btn btn-success">
                    <i class="bi bi-file-earmark-pdf me-2"></i>Download PDF
                </a>
                <a href="${pageContext.request.contextPath}/orders/my-orders"
                   class="btn btn-outline-primary">
                    <i class="bi bi-bag me-2"></i>View My Orders
                </a>
                <a href="${pageContext.request.contextPath}/shop"
                   class="btn btn-primary">
                    <i class="bi bi-grid me-2"></i>Continue Shopping
                </a>
            </div>

        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
