<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="pageTitle" value="Checkout — TechParts Store" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="container py-4">

    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Home</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/cart">Cart</a></li>
            <li class="breadcrumb-item active">Checkout</li>
        </ol>
    </nav>

    <h2 class="fw-bold mb-4"><i class="bi bi-bag-check me-2 text-primary"></i>Checkout</h2>

    <!-- Stock error -->
    <c:if test="${not empty stockError}">
        <div class="alert alert-danger">
            <i class="bi bi-exclamation-triangle me-2"></i><strong>Order failed:</strong> ${fn:escapeXml(stockError)}
        </div>
    </c:if>

    <div class="row g-4">

        <!-- Shipping address form -->
        <div class="col-lg-7">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white fw-bold border-bottom">
                    <i class="bi bi-geo-alt me-2 text-primary"></i>Shipping Address
                </div>
                <div class="card-body">
                    <form:form action="${pageContext.request.contextPath}/checkout/confirm"
                               method="post" modelAttribute="checkoutDTO">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

                        <div class="row g-3">
                            <div class="col-sm-6">
                                <label class="form-label fw-semibold small">Prénom *</label>
                                <form:input path="firstName" cssClass="form-control"
                                           placeholder="Mohamed" cssErrorClass="form-control is-invalid"/>
                                <form:errors path="firstName" cssClass="invalid-feedback"/>
                            </div>
                            <div class="col-sm-6">
                                <label class="form-label fw-semibold small">Nom *</label>
                                <form:input path="lastName" cssClass="form-control"
                                           placeholder="Ben Ali" cssErrorClass="form-control is-invalid"/>
                                <form:errors path="lastName" cssClass="invalid-feedback"/>
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-semibold small">Adresse *</label>
                                <form:input path="address" cssClass="form-control"
                                           placeholder="12 Rue Habib Bourguiba" cssErrorClass="form-control is-invalid"/>
                                <form:errors path="address" cssClass="invalid-feedback"/>
                            </div>
                            <div class="col-sm-5">
                                <label class="form-label fw-semibold small">Ville *</label>
                                <form:input path="city" cssClass="form-control"
                                           placeholder="Tunis" cssErrorClass="form-control is-invalid"/>
                                <form:errors path="city" cssClass="invalid-feedback"/>
                            </div>
                            <div class="col-sm-3">
                                <label class="form-label fw-semibold small">Code Postal *</label>
                                <form:input path="zip" cssClass="form-control"
                                           placeholder="1001" cssErrorClass="form-control is-invalid"/>
                                <form:errors path="zip" cssClass="invalid-feedback"/>
                            </div>
                            <div class="col-sm-4">
                                <label class="form-label fw-semibold small">Pays *</label>
                                <form:input path="country" cssClass="form-control"
                                           placeholder="Tunisie" cssErrorClass="form-control is-invalid"/>
                                <form:errors path="country" cssClass="invalid-feedback"/>
                            </div>
                        </div>

                        <hr class="my-4">
                        <button type="submit" class="btn btn-primary btn-lg w-100 fw-semibold">
                            <i class="bi bi-bag-check me-2"></i>Place Order
                        </button>
                    </form:form>
                </div>
            </div>
        </div>

        <!-- Order summary -->
        <div class="col-lg-5">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white fw-bold border-bottom">
                    <i class="bi bi-receipt me-2 text-primary"></i>Your Order
                </div>
                <div class="card-body p-0">
                    <ul class="list-group list-group-flush">
                        <c:forEach var="item" items="${cart.items}">
                            <li class="list-group-item">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div class="d-flex align-items-center gap-2">
                                        <img src="${fn:escapeXml(item.productImageUrl)}" alt="${fn:escapeXml(item.productName)}"
                                             style="width:40px;height:40px;object-fit:cover;" class="rounded">
                                        <div>
                                            <div class="small fw-semibold">${fn:escapeXml(item.productName)}</div>
                                            <small class="text-muted">Qté: ${item.quantity}</small>
                                        </div>
                                    </div>
                                    <span class="fw-semibold small">
                                        <fmt:formatNumber value="${item.subtotal}" pattern="#,##0.000"/> DT
                                    </span>
                                </div>
                            </li>
                        </c:forEach>
                    </ul>
                </div>
                <div class="card-footer bg-white">
                    <div class="d-flex justify-content-between mb-1">
                        <span class="text-muted small">Sous-total</span>
                        <span class="small fw-semibold">
                            <fmt:formatNumber value="${cart.totalPrice}" pattern="#,##0.000"/> DT
                        </span>
                    </div>
                    <div class="d-flex justify-content-between mb-2">
                        <span class="text-muted small">Livraison</span>
                        <c:choose>
                            <c:when test="${cart.totalPrice >= 150}">
                                <span class="text-success small fw-semibold">Gratuite</span>
                            </c:when>
                            <c:otherwise>
                                <span class="small fw-semibold">7.000 DT</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <hr class="my-2">
                    <div class="d-flex justify-content-between">
                        <span class="fw-bold">Total</span>
                        <span class="fw-bold text-primary">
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
                </div>
            </div>
        </div>

    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
