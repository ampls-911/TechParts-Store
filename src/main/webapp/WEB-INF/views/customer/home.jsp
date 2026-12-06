<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="pageTitle" value="TechParts Store — Premium Computer Components" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<!-- ── Hero Banner ──────────────────────────────────��────────────────────── -->
<section class="hero-banner bg-dark text-white py-5">
    <div class="container">
        <div class="row align-items-center g-5">
            <div class="col-lg-6">
                <span class="badge bg-primary mb-3 px-3 py-2">New Arrivals 2024</span>
                <h1 class="display-4 fw-bold lh-1 mb-3">
                    Build Your<br><span class="text-primary">Dream PC</span>
                </h1>
                <p class="lead text-secondary mb-4">
                    Explore 30+ premium components from Intel, AMD, NVIDIA, Corsair, Samsung, and more.
                    Every part, every price point — all in one place.
                </p>
                <div class="d-flex gap-3 flex-wrap">
                    <a href="${pageContext.request.contextPath}/shop"
                       class="btn btn-primary btn-lg px-4 fw-semibold">
                        <i class="bi bi-grid me-2"></i>Shop Now
                    </a>
                    <a href="${pageContext.request.contextPath}/shop?categoryId=2"
                       class="btn btn-outline-light btn-lg px-4">
                        <i class="bi bi-gpu-card me-2"></i>Explore GPUs
                    </a>
                </div>
            </div>
            <div class="col-lg-6 text-center d-none d-lg-block">
                <img src="https://placehold.co/560x360/1a1a2e/4d9fff?text=TechParts+Store"
                     alt="Hero" class="img-fluid rounded-3 shadow-lg"
                     style="max-height:340px; object-fit:cover;">
            </div>
        </div>
    </div>
</section>

<!-- ── Stats bar ─────────���───────────────────────────────────────────────── -->
<div class="bg-primary text-white py-3">
    <div class="container">
        <div class="row text-center g-2">
            <div class="col-6 col-md-3">
                <i class="bi bi-box-seam fs-5 me-2"></i><strong>30+ Products</strong>
            </div>
            <div class="col-6 col-md-3">
                <i class="bi bi-tags fs-5 me-2"></i><strong>8 Categories</strong>
            </div>
            <div class="col-6 col-md-3">
                <i class="bi bi-truck fs-5 me-2"></i><strong>Livraison gratuite dès 150 DT</strong>
            </div>
            <div class="col-6 col-md-3">
                <i class="bi bi-shield-check fs-5 me-2"></i><strong>Secure Checkout</strong>
            </div>
        </div>
    </div>
</div>

<!-- ── Categories ─────────────────────────────────────────────────��──────── -->
<section class="py-5">
    <div class="container">
        <h2 class="fw-bold mb-4">Shop by Category</h2>
        <div class="row g-3">
            <c:forEach var="cat" items="${allCategories}">
                <div class="col-6 col-md-3">
                    <a href="${pageContext.request.contextPath}/shop?categoryId=${cat.id}"
                       class="text-decoration-none">
                        <div class="card h-100 border-0 shadow-sm category-card text-center p-3">
                            <img src="${fn:escapeXml(cat.imageUrl)}" alt="${fn:escapeXml(cat.name)}"
                                 class="card-img-top rounded mb-2"
                                 style="height:120px; object-fit:cover;">
                            <h6 class="fw-semibold mb-0 text-dark">${fn:escapeXml(cat.name)}</h6>
                            <small class="text-muted">Browse <i class="bi bi-arrow-right"></i></small>
                        </div>
                    </a>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<!-- ── Featured Products ──────────────────────────���──────────────────────── -->
<section class="py-5 bg-light">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold mb-0">Featured Products</h2>
            <a href="${pageContext.request.contextPath}/shop" class="btn btn-outline-primary btn-sm">
                View All <i class="bi bi-arrow-right ms-1"></i>
            </a>
        </div>

        <div class="row g-4">
            <c:forEach var="product" items="${featuredProducts}">
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm product-card">
                        <div class="position-relative">
                            <img src="${fn:escapeXml(product.imageUrl)}" class="card-img-top"
                                 alt="${fn:escapeXml(product.name)}"
                                 style="height:200px; object-fit:cover;">
                            <span class="badge bg-warning text-dark position-absolute top-0 end-0 m-2">
                                Featured
                            </span>
                        </div>
                        <div class="card-body d-flex flex-column">
                            <small class="text-muted text-uppercase fw-semibold mb-1" style="font-size:.7rem">
                                ${fn:escapeXml(product.brand)}
                            </small>
                            <h6 class="card-title fw-bold">${fn:escapeXml(product.name)}</h6>
                            <p class="card-text text-muted small flex-grow-1">
                                <c:out value="${product.description.length() > 80
                                    ? product.description.substring(0,80).concat('…')
                                    : product.description}"/>
                            </p>
                            <div class="d-flex justify-content-between align-items-center mt-auto pt-2">
                                <span class="fs-5 fw-bold text-primary">
                                    <fmt:formatNumber value="${product.price}" pattern="#,##0.000"/> DT
                                </span>
                                <div class="d-flex gap-2">
                                    <a href="${pageContext.request.contextPath}/product/${product.id}"
                                       class="btn btn-outline-secondary btn-sm">
                                        <i class="bi bi-eye"></i>
                                    </a>
                                    <form action="${pageContext.request.contextPath}/cart/add" method="post">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        <input type="hidden" name="productId" value="${product.id}"/>
                                        <input type="hidden" name="quantity" value="1"/>
                                        <button type="submit" class="btn btn-primary btn-sm"
                                                ${product.stockQuantity == 0 ? 'disabled' : ''}>
                                            <i class="bi bi-cart-plus"></i>
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<!-- ── Trust badges ──────────────────────────��───────────────────��───────── -->
<section class="py-5">
    <div class="container">
        <div class="row g-4 text-center">
            <div class="col-md-3">
                <i class="bi bi-shield-lock fs-1 text-primary mb-2"></i>
                <h6 class="fw-bold">Secure Payments</h6>
                <p class="text-muted small mb-0">256-bit SSL encrypted checkout</p>
            </div>
            <div class="col-md-3">
                <i class="bi bi-truck fs-1 text-primary mb-2"></i>
                <h6 class="fw-bold">Fast Shipping</h6>
                <p class="text-muted small mb-0">Gratuite pour les commandes dès 150 DT</p>
            </div>
            <div class="col-md-3">
                <i class="bi bi-arrow-return-left fs-1 text-primary mb-2"></i>
                <h6 class="fw-bold">Easy Returns</h6>
                <p class="text-muted small mb-0">30-day hassle-free returns</p>
            </div>
            <div class="col-md-3">
                <i class="bi bi-headset fs-1 text-primary mb-2"></i>
                <h6 class="fw-bold">24/7 Support</h6>
                <p class="text-muted small mb-0">Technical help when you need it</p>
            </div>
        </div>
    </div>
</section>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
