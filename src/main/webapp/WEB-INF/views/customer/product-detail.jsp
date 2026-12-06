<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="pageTitle" value="${product.name} — TechParts Store" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="container py-4">

    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Home</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/shop">Shop</a></li>
            <li class="breadcrumb-item">
                <a href="${pageContext.request.contextPath}/shop?categoryId=${product.category.id}">
                    ${fn:escapeXml(product.category.name)}
                </a>
            </li>
            <li class="breadcrumb-item active">${fn:escapeXml(product.name)}</li>
        </ol>
    </nav>

    <!-- ── Product main section ─────────────────────────────────────────── -->
    <div class="row g-5 mb-5">

        <!-- Product image -->
        <div class="col-md-5">
            <div class="card border-0 shadow-sm overflow-hidden">
                <img src="${fn:escapeXml(product.imageUrl)}" alt="${fn:escapeXml(product.name)}"
                     class="img-fluid" style="height:380px; object-fit:cover;">
            </div>
        </div>

        <!-- Product details -->
        <div class="col-md-7">
            <small class="text-muted text-uppercase fw-semibold" style="font-size:.75rem">
                ${fn:escapeXml(product.brand)} &bull;
                <a href="${pageContext.request.contextPath}/shop?categoryId=${product.category.id}"
                   class="text-muted text-decoration-none">${fn:escapeXml(product.category.name)}</a>
            </small>
            <h1 class="h2 fw-bold mt-1 mb-2">${fn:escapeXml(product.name)}</h1>
            <p class="text-muted small mb-3">Model: <strong>${fn:escapeXml(product.model)}</strong></p>

            <!-- Stock badge -->
            <c:choose>
                <c:when test="${product.stockQuantity == 0}">
                    <span class="badge bg-danger fs-6 mb-3">Out of Stock</span>
                </c:when>
                <c:when test="${product.stockQuantity < 10}">
                    <span class="badge bg-warning text-dark fs-6 mb-3">
                        Low Stock — only ${product.stockQuantity} left
                    </span>
                </c:when>
                <c:otherwise>
                    <span class="badge bg-success fs-6 mb-3">
                        <i class="bi bi-check-circle me-1"></i>In Stock (${product.stockQuantity} available)
                    </span>
                </c:otherwise>
            </c:choose>

            <!-- Price -->
            <div class="display-6 fw-bold text-primary mb-3">
                <fmt:formatNumber value="${product.price}" pattern="#,##0.000"/> DT
            </div>

            <!-- Description -->
            <p class="text-muted">${fn:escapeXml(product.description)}</p>

            <!-- Add to cart form -->
            <c:if test="${product.stockQuantity > 0}">
                <form action="${pageContext.request.contextPath}/cart/add" method="post"
                      class="d-flex align-items-center gap-3 mt-4">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <input type="hidden" name="productId" value="${product.id}"/>

                    <div class="input-group" style="width:130px;">
                        <button type="button" class="btn btn-outline-secondary"
                                onclick="adjustQty(-1)">−</button>
                        <input type="number" id="quantityInput" name="quantity"
                               value="1" min="1" max="${product.stockQuantity}"
                               class="form-control text-center">
                        <button type="button" class="btn btn-outline-secondary"
                                onclick="adjustQty(1)">+</button>
                    </div>

                    <button type="submit" class="btn btn-primary btn-lg px-4 fw-semibold">
                        <i class="bi bi-cart-plus me-2"></i>Add to Cart
                    </button>
                </form>
            </c:if>

            <div class="mt-4 d-flex gap-2">
                <a href="${pageContext.request.contextPath}/shop"
                   class="btn btn-outline-secondary btn-sm">
                    <i class="bi bi-arrow-left me-1"></i>Continue Shopping
                </a>
            </div>

            <!-- Specs mini-table -->
            <div class="card border-0 bg-light mt-4">
                <div class="card-body">
                    <h6 class="fw-bold mb-3">Quick Specs</h6>
                    <table class="table table-sm table-borderless mb-0">
                        <tr><td class="text-muted fw-semibold small" style="width:40%">Brand</td><td class="small">${fn:escapeXml(product.brand)}</td></tr>
                        <tr><td class="text-muted fw-semibold small">Model</td><td class="small">${fn:escapeXml(product.model)}</td></tr>
                        <tr><td class="text-muted fw-semibold small">Category</td><td class="small">${fn:escapeXml(product.category.name)}</td></tr>
                        <tr><td class="text-muted fw-semibold small">Price</td>
                            <td class="small fw-bold text-primary">
                                <fmt:formatNumber value="${product.price}" pattern="#,##0.000"/> DT
                            </td></tr>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- ── Related Products ──────────────────────────────────────────────── -->
    <c:if test="${not empty relatedProducts}">
        <hr>
        <h3 class="fw-bold mb-4 mt-4">Related Products</h3>
        <div class="row g-3">
            <c:forEach var="rp" items="${relatedProducts}">
                <div class="col-sm-6 col-lg-3">
                    <div class="card h-100 border-0 shadow-sm product-card">
                        <a href="${pageContext.request.contextPath}/product/${rp.id}">
                            <img src="${fn:escapeXml(rp.imageUrl)}" alt="${fn:escapeXml(rp.name)}" class="card-img-top"
                                 style="height:150px; object-fit:cover;">
                        </a>
                        <div class="card-body">
                            <small class="text-muted text-uppercase fw-semibold" style="font-size:.65rem">${fn:escapeXml(rp.brand)}</small>
                            <h6 class="card-title small fw-bold mt-1">
                                <a href="${pageContext.request.contextPath}/product/${rp.id}"
                                   class="text-decoration-none text-dark">${fn:escapeXml(rp.name)}</a>
                            </h6>
                            <div class="d-flex justify-content-between align-items-center mt-2">
                                <span class="fw-bold text-primary small">
                                    <fmt:formatNumber value="${rp.price}" pattern="#,##0.000"/> DT
                                </span>
                                <a href="${pageContext.request.contextPath}/product/${rp.id}"
                                   class="btn btn-outline-primary btn-sm">View</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>

</div>

<script>
function adjustQty(delta) {
    const input = document.getElementById('quantityInput');
    const max = parseInt(input.max);
    const newVal = parseInt(input.value) + delta;
    if (newVal >= 1 && newVal <= max) {
        input.value = newVal;
    }
}
</script>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
