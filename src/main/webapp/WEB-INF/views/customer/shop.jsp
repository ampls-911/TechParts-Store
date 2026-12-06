<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<c:set var="pageTitle" value="Shop — TechParts Store" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="container py-4">

    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-3">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/">Home</a></li>
            <li class="breadcrumb-item active">Shop</li>
        </ol>
    </nav>

    <div class="row g-4">

        <!-- ── Left Sidebar ──────────────────────────────────────────────── -->
        <div class="col-lg-3">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white fw-bold border-bottom">
                    <i class="bi bi-funnel me-2 text-primary"></i>Filter Products
                </div>
                <div class="card-body">

                    <!-- Category filter -->
                    <h6 class="fw-semibold mb-2 small text-uppercase text-muted">Categories</h6>
                    <div class="d-flex flex-column gap-1 mb-3">
                        <a href="${pageContext.request.contextPath}/shop${fn:escapeXml(not empty search ? '?search='.concat(search) : '')}"
                           class="text-decoration-none small ${selectedCategoryId == null ? 'fw-bold text-primary' : 'text-secondary'}">
                            All Categories
                        </a>
                        <c:forEach var="cat" items="${allCategories}">
                            <a href="${pageContext.request.contextPath}/shop?categoryId=${cat.id}${fn:escapeXml(not empty search ? '&search='.concat(search) : '')}"
                               class="text-decoration-none small ${selectedCategoryId == cat.id ? 'fw-bold text-primary' : 'text-secondary'}">
                                <i class="bi bi-chevron-right me-1" style="font-size:.7rem"></i>${fn:escapeXml(cat.name)}
                            </a>
                        </c:forEach>
                    </div>

                    <hr>

                    <!-- Search within results -->
                    <h6 class="fw-semibold mb-2 small text-uppercase text-muted">Search</h6>
                    <form action="${pageContext.request.contextPath}/shop" method="get">
                        <c:if test="${selectedCategoryId != null}">
                            <input type="hidden" name="categoryId" value="${fn:escapeXml(selectedCategoryId)}"/>
                        </c:if>
                        <div class="input-group input-group-sm">
                            <input type="text" class="form-control" name="search"
                                   placeholder="Keyword..." value="${fn:escapeXml(search)}">
                            <button class="btn btn-primary btn-sm" type="submit">
                                <i class="bi bi-search"></i>
                            </button>
                        </div>
                    </form>

                    <!-- Clear filters -->
                    <c:if test="${not empty search or selectedCategoryId != null}">
                        <a href="${pageContext.request.contextPath}/shop"
                           class="btn btn-outline-secondary btn-sm w-100 mt-3">
                            <i class="bi bi-x-circle me-1"></i>Clear Filters
                        </a>
                    </c:if>
                </div>
            </div>
        </div>

        <!-- ── Main Content ──────────────────────────────────────────────── -->
        <div class="col-lg-9">

            <!-- Header row: results count + active filters -->
            <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
                <div>
                    <span class="text-muted small">${totalItems} product(s) found</span>
                    <c:if test="${not empty search}">
                        <span class="badge bg-info text-dark ms-2">
                            Search: "${fn:escapeXml(search)}"
                            <a href="${pageContext.request.contextPath}/shop${fn:escapeXml(selectedCategoryId != null ? '?categoryId='.concat(selectedCategoryId) : '')}"
                               class="text-dark ms-1 text-decoration-none">&times;</a>
                        </span>
                    </c:if>
                    <c:if test="${selectedCategoryId != null}">
                        <c:forEach var="cat" items="${allCategories}">
                            <c:if test="${cat.id == selectedCategoryId}">
                                <span class="badge bg-secondary ms-2">
                                    ${fn:escapeXml(cat.name)}
                                    <a href="${pageContext.request.contextPath}/shop${fn:escapeXml(not empty search ? '?search='.concat(search) : '')}"
                                       class="text-white ms-1 text-decoration-none">&times;</a>
                                </span>
                            </c:if>
                        </c:forEach>
                    </c:if>
                </div>
            </div>

            <!-- Product grid -->
            <c:choose>
                <c:when test="${empty products}">
                    <div class="text-center py-5">
                        <i class="bi bi-search display-3 text-muted"></i>
                        <h4 class="mt-3 text-muted">No products found</h4>
                        <p class="text-muted">Try different search terms or clear your filters.</p>
                        <a href="${pageContext.request.contextPath}/shop" class="btn btn-primary mt-2">Browse All</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="row g-3">
                        <c:forEach var="product" items="${products}">
                            <div class="col-sm-6 col-xl-4">
                                <div class="card h-100 border-0 shadow-sm product-card">
                                    <a href="${pageContext.request.contextPath}/product/${product.id}">
                                        <img src="${fn:escapeXml(product.imageUrl)}" class="card-img-top"
                                             alt="${fn:escapeXml(product.name)}"
                                             style="height:170px; object-fit:cover;">
                                    </a>
                                    <div class="card-body d-flex flex-column">
                                        <small class="text-muted text-uppercase fw-semibold mb-1" style="font-size:.65rem">
                                            ${fn:escapeXml(product.brand)} &bull; ${fn:escapeXml(product.category.name)}
                                        </small>
                                        <h6 class="card-title fw-bold small">
                                            <a href="${pageContext.request.contextPath}/product/${product.id}"
                                               class="text-decoration-none text-dark">${fn:escapeXml(product.name)}</a>
                                        </h6>
                                        <div class="mt-auto">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <span class="fw-bold text-primary">
                                                    <fmt:formatNumber value="${product.price}" pattern="#,##0.000"/> DT
                                                </span>
                                                <c:choose>
                                                    <c:when test="${product.stockQuantity == 0}">
                                                        <span class="badge bg-danger">Out of Stock</span>
                                                    </c:when>
                                                    <c:when test="${product.stockQuantity < 10}">
                                                        <span class="badge bg-warning text-dark">Low Stock</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-success">In Stock</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="d-flex gap-2 mt-2">
                                                <a href="${pageContext.request.contextPath}/product/${product.id}"
                                                   class="btn btn-outline-secondary btn-sm flex-fill">
                                                    <i class="bi bi-eye me-1"></i>Details
                                                </a>
                                                <form action="${pageContext.request.contextPath}/cart/add"
                                                      method="post" class="flex-fill">
                                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                    <input type="hidden" name="productId" value="${product.id}"/>
                                                    <input type="hidden" name="quantity" value="1"/>
                                                    <button type="submit" class="btn btn-primary btn-sm w-100"
                                                            ${product.stockQuantity == 0 ? 'disabled' : ''}>
                                                        <i class="bi bi-cart-plus me-1"></i>Add
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <nav class="mt-4" aria-label="Product pages">
                            <ul class="pagination justify-content-center">
                                <li class="page-item ${!hasPrevious ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="${pageContext.request.contextPath}/shop?page=${currentPage - 1}${fn:escapeXml(not empty search ? '&search='.concat(search) : '')}${fn:escapeXml(selectedCategoryId != null ? '&categoryId='.concat(selectedCategoryId) : '')}">
                                        <i class="bi bi-chevron-left"></i>
                                    </a>
                                </li>
                                <c:forEach begin="0" end="${totalPages - 1}" var="i">
                                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                                        <a class="page-link"
                                           href="${pageContext.request.contextPath}/shop?page=${i}${fn:escapeXml(not empty search ? '&search='.concat(search) : '')}${fn:escapeXml(selectedCategoryId != null ? '&categoryId='.concat(selectedCategoryId) : '')}">
                                            ${i + 1}
                                        </a>
                                    </li>
                                </c:forEach>
                                <li class="page-item ${!hasNext ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="${pageContext.request.contextPath}/shop?page=${currentPage + 1}${fn:escapeXml(not empty search ? '&search='.concat(search) : '')}${fn:escapeXml(selectedCategoryId != null ? '&categoryId='.concat(selectedCategoryId) : '')}">
                                        <i class="bi bi-chevron-right"></i>
                                    </a>
                                </li>
                            </ul>
                        </nav>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
