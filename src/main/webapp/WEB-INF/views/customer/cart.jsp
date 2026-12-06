<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="pageTitle" value="My Cart — TechParts Store" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="container py-4">

    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Home</a></li>
            <li class="breadcrumb-item active">Shopping Cart</li>
        </ol>
    </nav>

    <h2 class="fw-bold mb-4"><i class="bi bi-cart3 me-2 text-primary"></i>Shopping Cart</h2>

    <c:choose>
        <c:when test="${empty cart.items}">
            <div class="text-center py-5">
                <i class="bi bi-cart-x display-1 text-muted"></i>
                <h3 class="mt-3 text-muted">Your cart is empty</h3>
                <p class="text-muted">Add some components to get started!</p>
                <a href="${pageContext.request.contextPath}/shop" class="btn btn-primary mt-2">
                    <i class="bi bi-grid me-2"></i>Browse Products
                </a>
            </div>
        </c:when>

        <c:otherwise>
            <div class="row g-4">
                <!-- Items table -->
                <div class="col-lg-8">
                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th class="ps-3">Product</th>
                                            <th>Unit Price</th>
                                            <th>Quantity</th>
                                            <th>Subtotal</th>
                                            <th></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="item" items="${cart.items}">
                                            <tr>
                                                <!-- Thumbnail + name -->
                                                <td class="ps-3">
                                                    <div class="d-flex align-items-center gap-3">
                                                        <img src="${fn:escapeXml(item.productImageUrl)}"
                                                             alt="${fn:escapeXml(item.productName)}"
                                                             style="width:60px;height:60px;object-fit:cover;"
                                                             class="rounded">
                                                        <div>
                                                            <a href="${pageContext.request.contextPath}/product/${item.productId}"
                                                               class="text-decoration-none text-dark fw-semibold small">
                                                                ${fn:escapeXml(item.productName)}
                                                            </a>
                                                            <br>
                                                            <small class="text-muted">${fn:escapeXml(item.productBrand)}</small>
                                                        </div>
                                                    </div>
                                                </td>

                                                <!-- Unit price -->
                                                <td class="fw-semibold">
                                                    <fmt:formatNumber value="${item.productPrice}" pattern="#,##0.000"/> DT
                                                </td>

                                                <!-- Quantity stepper -->
                                                <td>
                                                    <div class="d-flex align-items-center gap-1" style="width:110px">
                                                        <form action="${pageContext.request.contextPath}/cart/update"
                                                              method="post">
                                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                            <input type="hidden" name="itemId" value="${item.id}"/>
                                                            <input type="hidden" name="quantity" value="${item.quantity - 1}"/>
                                                            <button class="btn btn-outline-secondary btn-sm px-2"
                                                                    type="submit">−</button>
                                                        </form>
                                                        <span class="px-2 fw-semibold">${item.quantity}</span>
                                                        <form action="${pageContext.request.contextPath}/cart/update"
                                                              method="post">
                                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                            <input type="hidden" name="itemId" value="${item.id}"/>
                                                            <input type="hidden" name="quantity" value="${item.quantity + 1}"/>
                                                            <button class="btn btn-outline-secondary btn-sm px-2"
                                                                    type="submit">+</button>
                                                        </form>
                                                    </div>
                                                </td>

                                                <!-- Subtotal -->
                                                <td class="fw-bold text-primary">
                                                    <fmt:formatNumber value="${item.subtotal}" pattern="#,##0.000"/> DT
                                                </td>

                                                <!-- Remove -->
                                                <td>
                                                    <form action="${pageContext.request.contextPath}/cart/remove/${item.id}"
                                                          method="post">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                        <button type="submit" class="btn btn-sm text-danger border-0"
                                                                title="Remove">
                                                            <i class="bi bi-trash3"></i>
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        <div class="card-footer bg-white d-flex justify-content-between align-items-center">
                            <a href="${pageContext.request.contextPath}/shop"
                               class="btn btn-outline-secondary btn-sm">
                                <i class="bi bi-arrow-left me-1"></i>Continue Shopping
                            </a>
                            <form action="${pageContext.request.contextPath}/cart/clear" method="post">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <button type="submit" class="btn btn-outline-danger btn-sm"
                                        onclick="return confirm('Clear the entire cart?')">
                                    <i class="bi bi-trash me-1"></i>Clear Cart
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- Order summary -->
                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm">
                        <div class="card-header bg-white fw-bold border-bottom">
                            <i class="bi bi-receipt me-2 text-primary"></i>Order Summary
                        </div>
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">Sous-total</span>
                                <span class="fw-semibold">
                                    <fmt:formatNumber value="${cart.totalPrice}" pattern="#,##0.000"/> DT
                                </span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">Livraison</span>
                                <c:choose>
                                    <c:when test="${cart.totalPrice >= 150}">
                                        <span class="text-success fw-semibold">Gratuite</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="fw-semibold">7.000 DT</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between mb-3">
                                <span class="fw-bold">Total</span>
                                <span class="fw-bold fs-5 text-primary">
                                    <c:choose>
                                        <c:when test="${cart.totalPrice >= 150}">
                                            <fmt:formatNumber value="${cart.totalPrice}" pattern="#,##0.000"/> DT
                                        </c:when>
                                        <c:otherwise>
                                            <fmt:formatNumber value="${cart.totalPrice + 7}" pattern="#,##0.000"/> DT
                                        </c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                            <c:if test="${cart.totalPrice < 150}">
                                <div class="alert alert-info py-2 small">
                                    <i class="bi bi-truck me-1"></i>
                                    Ajoutez encore
                                    <fmt:formatNumber value="${150 - cart.totalPrice}" pattern="#,##0.000"/> DT
                                    pour la <strong>livraison gratuite</strong> !
                                </div>
                            </c:if>
                            <a href="${pageContext.request.contextPath}/checkout"
                               class="btn btn-primary w-100 fw-semibold">
                                <i class="bi bi-lock me-2"></i>Proceed to Checkout
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
